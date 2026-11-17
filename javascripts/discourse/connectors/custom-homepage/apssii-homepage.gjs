import Component from "@glimmer/component";

export default class ApssiiHomepage extends Component {
  <template>
    <div class="apssii-homepage">
      <section class="apssii-hero">
        <p class="apssii-hero__label">Communauté APSSII</p>

        <h1>Mieux vivre avec le syndrome de l’intestin irritable</h1>

        <p class="apssii-hero__description">
          Un espace bienveillant pour échanger, s’entraider et découvrir les
          expériences de personnes qui vivent les mêmes difficultés.
        </p>

        <div class="apssii-hero__actions">
          <a class="btn btn-primary" href="/latest">
            Découvrir les discussions
          </a>

          <a class="btn btn-default" href="/categories">
            Explorer les catégories
          </a>
        </div>
      </section>

      <section class="apssii-homepage__highlights">
        <article class="apssii-highlight-card apssii-highlight-card--success">
          <div>
            <p class="apssii-highlight-card__label">S’inspirer</p>
            <h2>Success stories</h2>
            <p>
              Découvrez les témoignages et les progrès encourageants des
              membres de la communauté.
            </p>
          </div>

          {{!--
          <a href="/tag/success-story">
            Voir les témoignages
          </a>
          --}}
          <p class="apssii-highlight-card--staytune">
            Dans l'attente de vos success stories ...
          </p>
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

        <div class="apssii-category-grid">
          <a class="apssii-category-card" href="/c/nutrition">
            <h3>Alimentation</h3>
            <p>Recettes, régimes alimentaires et expériences personnelles.</p>
          </a>

          <a class="apssii-category-card" href="/c/habitudes-de-vie">
            <h3>Habitudes de vie</h3>
            <p>Sommeil, activité physique, stress et organisation quotidienne.</p>
          </a>

          <a class="apssii-category-card" href="/c/medical">
            <h3>Traitements</h3>
            <p>Médicaments, accompagnements et retours d’expérience.</p>
          </a>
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
      </section>
    </div>
  </template>
}