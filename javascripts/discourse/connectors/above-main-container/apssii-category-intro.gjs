import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { action } from "@ember/object";
import didInsert from "@ember/render-modifiers/modifiers/did-insert";
import didUpdate from "@ember/render-modifiers/modifiers/did-update";
import { service } from "@ember/service";
import { htmlSafe } from "@ember/template";

import { categoryLinkHTML } from "discourse/helpers/category-link";
import { ajax } from "discourse/lib/ajax";
import Category from "discourse/models/category";

export default class ApssiiCategoryIntro extends Component {
  @service router;

  @tracked fullDescription = null;
  @tracked loadedTopicUrl = null;

  get category() {
    const slugPath =
      this.router.currentRoute?.params?.category_slug_path_with_id;

    if (!slugPath) {
      return null;
    }

    return Category.findBySlugPathWithID(slugPath);
  }

  get categoryBadge() {
    if (!this.category) {
      return null;
    }

    return categoryLinkHTML(this.category, {
      allowUncategorized: true,
      link: false,
    });
  }

  get displayedDescription() {
    if (
      this.loadedTopicUrl === this.category?.topic_url &&
      this.fullDescription
    ) {
      return this.fullDescription;
    }

    return this.category?.description;
  }

  @action
  async loadFullDescription() {
    const topicUrl = this.category?.topic_url;

    if (!topicUrl || topicUrl === this.loadedTopicUrl) {
      return;
    }

    try {
      const topic = await ajax(`${topicUrl}.json`);

      // Évite d’afficher l’ancienne description si l’utilisateur
      // change rapidement de catégorie.
      if (this.category?.topic_url !== topicUrl) {
        return;
      }

      this.fullDescription =
        topic.post_stream?.posts?.[0]?.cooked ?? null;

      this.loadedTopicUrl = topicUrl;
    } catch {
      // En cas d’erreur, on conserve la description courte.
      this.fullDescription = null;
      this.loadedTopicUrl = topicUrl;
    }
  }

  <template>
    {{#if this.category}}
      <section
        class="apssii-category-intro"
        {{didInsert this.loadFullDescription}}
        {{didUpdate this.loadFullDescription this.category.topic_url}}
      >
        <p class="apssii-category-intro__label">
          Espace de discussion
        </p>

        <h1 class="apssii-category-intro__title">
          {{this.categoryBadge}}
        </h1>

        {{#if this.displayedDescription}}
          <div class="apssii-category-intro__description cooked">
            {{htmlSafe this.displayedDescription}}
          </div>
        {{/if}}
      </section>
    {{/if}}
  </template>
}