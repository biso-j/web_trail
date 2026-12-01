import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Partners extends StatelessComponent {
  const Partners({super.key});

  static const _logos = [
    ('columbia.webp', 'Columbia Presbyterian Church'),
    ('Impact Logo.svg', 'Impact'),
    ('Tyrannus Logo.svg', 'Tyrannus'),
    ('Ushers SLW.svg', 'The Ushers'),
    ('Weekend Training SLW.svg', 'Weekend Training'),
    ('Youth SLW.svg', 'Youth'),
  ];

  static const _next =
      "var t=document.getElementById('partners-track');"
      "if(t._busy)return;t._busy=true;"
      "var w=t.firstElementChild.offsetWidth;"
      "t.scrollBy({left:w,behavior:'smooth'});"
      "setTimeout(function(){"
      "t.appendChild(t.firstElementChild);"
      "t.scrollLeft=0;t._busy=false;},500);";

  static const _prev =
      "var t=document.getElementById('partners-track');"
      "if(t._busy)return;t._busy=true;"
      "var w=t.firstElementChild.offsetWidth;"
      "t.insertBefore(t.lastElementChild,t.firstElementChild);"
      "t.scrollLeft=w;"
      "t.scrollBy({left:-w,behavior:'smooth'});"
      "setTimeout(function(){t._busy=false;},500);";

    static const _arrowLeft =
      "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M19 12H5M12 19l-7-7 7-7'/%3E%3C/svg%3E\")";

    static const _arrowRight =
      "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M5 12h14M12 5l7 7-7 7'/%3E%3C/svg%3E\")";

  @override
  Component build(BuildContext context) {
    return section(classes: 'partners', [
      h2([Component.text('OUR PARTNERS')]),
      div(id: 'partners-track', classes: 'partners-track', [
        for (final logo in _logos)
          div(classes: 'partner-item', [
            img(src: 'images/partners/${logo.$1}', alt: logo.$2),
          ]),
      ]),
            div(classes: 'partners-arrows', [
        button(
          classes: 'partners-arrow partners-prev',
          attributes: {'type': 'button', 'aria-label': 'Previous', 'onclick': _prev},
          [],
        ),
        button(
          classes: 'partners-arrow partners-next',
          attributes: {'type': 'button', 'aria-label': 'Next', 'onclick': _next},
          [],
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.partners').styles(raw: {
      'padding': '40px 40px 60px',
      'background': '#f7fdfd',
      'text-align': 'center',
    }),
    css('.partners h2').styles(raw: {
      'margin': '0 0 40px',
      'font-size': '44px',
      'letter-spacing': '1px',
      'color': '#1d4d4f',
    }),
    css('.partners-track').styles(raw: {
      'display': 'flex',
      'overflow-x': 'auto',
      'scrollbar-width': 'none',
      'max-width': '1200px',
      'margin': '0 auto',
    }),
    css('.partners-track::-webkit-scrollbar').styles(raw: {'display': 'none'}),
    css('.partner-item').styles(raw: {
      'flex': '0 0 25%', 
      'box-sizing': 'border-box',
      'padding': '0 12px',
      'display': 'flex',
      'align-items': 'center',
      'justify-content': 'center',
      'height': '110px',
      'scroll-snap-align': 'start',
    }),
    css('.partner-item img').styles(raw: {
      'max-width': '100%',
      'max-height': '110px',
      'object-fit': 'contain',
    }),
    css('.partners-arrows').styles(raw: {
      'display': 'flex',
      'justify-content': 'center',
      'gap': '20px',
      'margin-top': '10px',
    }),
        css('.partners-arrow').styles(raw: {
      'width': '60px',
      'height': '60px',
      'padding': '0',
      'border': '0',
      'border-radius': '50%',
      'background-color': '#b9b573',
      'background-position': 'center',
      'background-repeat': 'no-repeat',
      'background-size': '50% 50%',
      'cursor': 'pointer',
    }),
    css('.partners-prev').styles(raw: {'background-image': _arrowLeft}),
    css('.partners-next').styles(raw: {'background-image': _arrowRight}),
    css.media(MediaQuery.screen(maxWidth: 900.px), [
    css('.partners h2').styles(raw: {'font-size': '36px'}),
    css('.partner-item').styles(raw: {'flex': '0 0 33.333%'}),
    ]),
    css.media(MediaQuery.screen(maxWidth: 600.px), [
    css('.partners').styles(raw: {'padding': '30px 16px 40px'}),
    css('.partners h2').styles(raw: {'font-size': '28px', 'margin-bottom': '20px'}),
    css('.partner-item').styles(raw: {'flex': '0 0 50%', 'height': '130px', 'padding': '0 12px'}),
    css('.partner-item img').styles(raw: {'max-height': '80px'}),
    css('.partners-arrow').styles(raw: {'width': '48px', 'height': '48px', 'font-size': '22px'}),
    ]),
  ];
}