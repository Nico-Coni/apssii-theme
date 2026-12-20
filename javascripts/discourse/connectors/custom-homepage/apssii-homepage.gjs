import Component from "@glimmer/component";
import { service } from "@ember/service";
import categoryLink from "discourse/helpers/category-link";

export default class ApssiiHomepage extends Component {
  @service site;

  get categoryCards() {
  const categories = this.site.categories ?? [];

  return categories
    .filter((category) => !category.parentCategory)
    .map((category) => ({
      category,
      subcategories: categories
        .filter(
          (subcategory) => subcategory.parentCategory?.id === category.id
        )
        .slice(0, 5),
    }));
}

  <template>
    <div class="apssii-homepage">
      <section class="apssii-hero">
        <p class="apssii-hero__label">Communauté APSSII</p>

        <h1>Mieux vivre avec le syndrome de l’intestin irritable</h1>

        <p class="apssii-hero__description">
          Un espace bienveillant pour échanger, s’entraider et découvrir les
          expériences de personnes qui vivent avec la même maladie.
        </p>

        <div class="apssii-hero__actions">
          <a class="btn btn-primary" href="/latest">
            Découvrir les discussions
          </a>

          <a class="btn btn-default" href="/categories">
            Explorer les catégories
          </a>
        </div>
<p class="apssii-hero__avertissement">
Si vous souhaitez rester anonyme, nous vous encourageons à ne pas partager d’informations personnelles. Si vous souhaitez entrer en contact direct d’autres membres, vous pouvez échanger vos coordonnées en DM
</p>
      </section>

      <section class="apssii-homepage__highlights">
        <article class="apssii-highlight-card apssii-highlight-card--success">
          <div>
            <p class="apssii-highlight-card__label">S’inspirer</p>
            <h2>Petites (et grandes !) victoires</h2>
            <p>
              Découvrez les témoignages et les progrès encourageants des
              membres de la communauté.
            </p>
          </div>

          <a href="/c/vivre-avec-le-sii-habitudes-de-vie/petites-et-grandes-victoires">
            Voir les témoignages
          </a>
          
        </article>

        <article class="apssii-highlight-card apssii-highlight-card--support">
          <div>
            <p class="apssii-highlight-card__label">S’entraider</p>
            <h2>Ils attendent votre aide</h2>
            <p>
              Certains sujets n’ont pas encore reçu de réponse. Votre
              expérience peut faire la différence.
            </p>
          </div>

          <a href="/latest">
            Voir les sujets récents
          </a>
        </article>
      </section>

      <section class="apssii-homepage__categories">
        <div class="apssii-section-heading">
          <p class="apssii-section-heading__label">Échanger</p>
          <h2>Explorer les thématiques</h2>
          <p>
            Retrouvez les discussions selon les sujets qui vous intéressent.
          </p>
        </div>
        <div class="apssii-subheader">
            <p class="apssii-subheader__text">
                Pour retrouver plus facilement les témoignages qui vous concernent,
                pensez à ajouter le tag correspondant à votre situation lors de la
                création d’un sujet.
            </p>

            <p class="apssii-subheader__example">
                Par exemple :
            </p>

            <ul class="apssii-tags-guide">
                <li>
                    <a class="apssii-tag-chip" href="/tag/sii-c">
                        <strong>SII-C</strong>
                        <span>Constipation</span>
                    </a>
                </li>

                <li>
                    <a class="apssii-tag-chip" href="/tag/sii-d">
                        <strong>SII-D</strong>
                        <span>Diarrhée</span>
                    </a>
                </li>

                <li>
                    <a class="apssii-tag-chip" href="/tag/sii-m">
                        <strong>SII-M</strong>
                        <span>Mixte</span>
                    </a>
                </li>
            </ul>
        </div>  
        <div class="apssii-category-grid">
          {{#each this.categoryCards as |card|}}
            <article class="apssii-category-card">
              <h3 class="apssii-category-card__title">
                {{categoryLink
                  card.category
                  extraClasses="apssii-category-card__link"
                }}
              </h3>

              <ul class="apssii-category-card__subcategories">
                {{#each card.subcategories as |subcategory|}}
                  <li>
                    {{categoryLink
                      subcategory
                      extraClasses="apssii-subcategory-chip"
                    }}
                  </li>
                {{/each}}
              </ul>
            </article>
          {{/each}}
        </div>
      </section>
    </div>
  </template>
}