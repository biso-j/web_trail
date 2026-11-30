import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  static const _close = "document.getElementById('nav-toggle').checked=false;";

  @override
  Component build(BuildContext context) {
    return nav(classes: 'navbar', [
      a(classes: 'logo', href: '', [img(src: 'images/slw_logo.svg')]),

      input(type: InputType.checkbox, id: 'nav-toggle', classes: 'nav-toggle'),
      label(classes: 'nav-burger', attributes: {'for': 'nav-toggle', 'aria-label': 'Menu'}, [
        span([]),
        span([]),
        span([]),
      ]),

      div(classes: 'nav-links', [
        a(href: '', attributes: {'onclick': _close}, [Component.text('Home')]),
        div(classes: 'dropdown', [
          span([Component.text('About ▾')]),
          div(classes: 'dropdown-menu', [
            a(href: 'history', attributes: {'onclick': _close}, [Component.text('History')]),
            a(href: 'contactus', attributes: {'onclick': _close}, [Component.text('Contact us')]),
          ]),
        ]),
        a(classes: 'donate-btn', href: 'donate', attributes: {'onclick': _close}, [Component.text('DONATE')]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.navbar').styles(raw: {
      'position': 'sticky',
      'top': '0',
      'z-index': '10',
      'display': 'grid',
      'grid-template-columns': '1fr auto 1fr',
      'align-items': 'center',
      'padding': '8px 40px',
      'background': '#f7fdfd',
      'box-shadow': '0 6px 20px rgba(0,0,0,0.08)',
    }),
    css('.navbar .logo').styles(raw: {'justify-self': 'start', 'display': 'flex'}),
    css('.navbar .logo img').styles(raw: {'height': '36px', 'max-width': '100%', 'width': 'auto', 'display': 'block'}),
    css('.nav-links').styles(raw: {'display': 'flex', 'align-items': 'center', 'gap': '24px'}),
    css('.nav-links a, .dropdown > span').styles(raw: {
      'font-weight': '600',
      'font-size': '18px',
      'cursor': 'pointer',
      'text-decoration': 'none',
      'color': '#1d4d4f',
      'font-family': 'inherit',
    }),
    css('.dropdown').styles(raw: {'position': 'relative'}),
    css('.dropdown-menu').styles(raw: {
      'display': 'none',
      'position': 'absolute',
      'top': '100%',
      'left': '0',
      'min-width': '160px',
      'padding': '8px 0',
      'background': 'white',
      'border-radius': '8px',
      'box-shadow': '0 8px 24px rgba(0,0,0,0.15)',
    }),
    css('.dropdown:hover .dropdown-menu').styles(raw: {'display': 'block'}),
    css('.dropdown-menu a').styles(raw: {'display': 'block', 'padding': '10px 18px', 'font-size': '18px'}),
    css('.donate-btn').styles(raw: {
      'background': '#a59a3b',
      'color': 'white',
      'padding': '10px 22px',
      'border-radius': '8px',
      'font-size': '16px',
    }),

    // The dashes are hidden on computers
    css('.nav-toggle').styles(raw: {'display': 'none'}),
    css('.nav-burger').styles(raw: {'display': 'none'}),

    css.media(MediaQuery.screen(maxWidth: 900.px), [
      css('.navbar').styles(raw: {'padding': '8px 20px'}),
    ]),
    css.media(MediaQuery.screen(maxWidth: 600.px), [
      css('.navbar').styles(raw: {'grid-template-columns': '1fr', 'justify-items': 'center', 'row-gap': '6px'}),
      css('.navbar .logo').styles(raw: {'justify-self': 'center'}),
      css('.nav-links').styles(raw: {'gap': '16px'}),
      css('.nav-links a, .dropdown > span').styles(raw: {'font-size': '16px'}),
      css('.donate-btn').styles(raw: {'padding': '8px 16px', 'font-size': '14px'}),
      css('.nav-links a.donate-btn').styles(raw: {'color': 'white', 'text-decoration': 'none'}),
      css('.nav-links a:not(.donate-btn):hover, .dropdown > span:hover').styles(raw: {'color': '#2a8c78'}),
      css('.dropdown-menu').styles(raw: {'left': '50%', 'transform': 'translateX(-50%)'}),
    ]),

    // ---- Mobile menu (three dashes), must come last ----
    css.media(MediaQuery.screen(maxWidth: 800.px), [
      css('.navbar').styles(raw: {
        'display': 'flex',
        'flex-wrap': 'wrap',
        'justify-content': 'space-between',
        'align-items': 'center',
        'row-gap': '0',
        'padding': '8px 20px',
      }),
      css('.nav-burger').styles(raw: {
        'display': 'flex',
        'flex-direction': 'column',
        'gap': '6px',
        'padding': '10px 4px',
        'cursor': 'pointer',
      }),
      css('.nav-burger span').styles(raw: {
        'display': 'block',
        'width': '30px',
        'height': '3px',
        'background': '#1d4d4f',
        'border-radius': '2px',
      }),

      // The links are hidden until the dashes are tapped
      css('.nav-links').styles(raw: {
        'display': 'none',
        'flex-direction': 'column',
        'align-items': 'flex-start',
        'gap': '0',
        'width': '100%',
        'padding': '8px 0 16px',
      }),
      css('.nav-toggle:checked ~ .nav-links').styles(raw: {'display': 'flex'}),

      css('.nav-links a, .dropdown > span').styles(raw: {
        'display': 'block',
        'padding': '12px 0',
        'font-size': '18px',
      }),
      css('.dropdown').styles(raw: {'width': '100%'}),
      css('.dropdown-menu').styles(raw: {
        'display': 'block',
        'position': 'static',
        'transform': 'none',
        'min-width': '0',
        'padding': '0 0 0 16px',
        'background': 'transparent',
        'box-shadow': 'none',
      }),
      css('.dropdown-menu a').styles(raw: {'padding': '10px 0', 'font-size': '17px'}),
      css('.nav-links .donate-btn').styles(raw: {
        'display': 'inline-block',
        'margin-top': '8px',
        'padding': '10px 22px',
        'font-size': '16px',
      }),
    ]),
  ];
}