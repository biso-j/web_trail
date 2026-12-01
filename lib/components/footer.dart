import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'site-footer', [
      h3([Component.text('Streams International Foundation')]),
       p([
          Component.text('P. O. Box 131  |  Scandia, MN 55073  |  '),
          a(href: 'mailto:info@streamsinternational.org', [
          Component.text('info@streamsinternational.org'),
          ]),
        ]),

        div(classes: 'social', [
          a(
            classes: 'social-btn social-yt',
            href: 'https://www.youtube.com/channel/UC9Nif9G-wdeQu7j6qJFpOaw', 
            attributes: {'target': '_blank', 'rel': 'noopener', 'aria-label': 'YouTube'},
            [],
          ),
          a(
            classes: 'social-btn social-fb',
            href: 'https://www.facebook.com/share/18ZqtTjvBu/', 
            attributes: {'target': '_blank', 'rel': 'noopener', 'aria-label': 'Facebook'},
            [],
          ),
        ]),
    ]);
    
  }
  static const _wave =
      "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 100' preserveAspectRatio='none'%3E%3Cpath d='M0,45 C450,100 950,-20 1440,40 L1440,0 L0,0 Z' fill='%23f7fdfd'/%3E%3C/svg%3E\")";
  
  static const _youtube =
      "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath fill='%232a8c78' d='M23.5 6.2a3 3 0 0 0-2.1-2.1C19.5 3.6 12 3.6 12 3.6s-7.5 0-9.4.5A3 3 0 0 0 .5 6.2C0 8.1 0 12 0 12s0 3.9.5 5.8a3 3 0 0 0 2.1 2.1c1.9.5 9.4.5 9.4.5s7.5 0 9.4-.5a3 3 0 0 0 2.1-2.1c.5-1.9.5-5.8.5-5.8s0-3.9-.5-5.8zM9.6 15.6V8.4l6.2 3.6-6.2 3.6z'/%3E%3C/svg%3E\")";

  static const _facebook =
      "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath fill='%232a8c78' d='M13.5 21v-8h2.7l.4-3.2h-3.1V7.8c0-.9.3-1.5 1.6-1.5h1.7V3.4c-.3 0-1.3-.1-2.4-.1-2.4 0-4.1 1.5-4.1 4.2v2.3H7.5V13h2.8v8h3.2z'/%3E%3C/svg%3E\")";


  @css
  static List<StyleRule> get styles => [
    css('.site-footer').styles(raw: {
      'position': 'relative',
      'padding': '140px 20px 50px',
      'text-align': 'center',
      'color': 'white',
      'background': '#2a8c78',
    }),
    css('.site-footer::before').styles(raw: {
      'content': '""',
      'position': 'absolute',
      'top': '-1px',
      'left': '0',
      'width': '100%',
      'height': '90px',
      'background': '$_wave center / 100% 100% no-repeat',
    }),
    css('.site-footer h3').styles(raw: {'margin': '0 0 12px', 'font-size': '26px'}),
    css('.site-footer p').styles(raw: {'margin': '0', 'font-size': '13px'}),
    css('.site-footer a').styles(raw: {'color': 'white', 'text-decoration': 'none'}),

     // Address line + icons side by side
    css('.footer-row').styles(raw: {
      'display': 'flex',
      'align-items': 'center',
      'justify-content': 'center',
      'flex-wrap': 'wrap',
      'gap': '24px',
    }),

    css('.social').styles(raw: {
      'display': 'flex',
       'gap': '12px',
       'position': 'absolute',
       'right': '45px', 
       'bottom': '50px',
       }),
    css('.social-btn').styles(raw: {
      'display': 'block',
      'width': '48px',
      'height': '48px',
      'border-radius': '50%',
      'background-color': 'white',
      'background-position': 'center',
      'background-repeat': 'no-repeat',
      'background-size': '24px 24px',
    }),
    css('.social-yt').styles(raw: {'background-image': _youtube}),
    css('.social-fb').styles(raw: {'background-image': _facebook}),

    css.media(MediaQuery.screen(maxWidth: 600.px), [
    css('.site-footer').styles(raw: {'padding': '100px 16px 40px'}),
    css('.site-footer::before').styles(raw: {'height': '50px'}),
    css('.site-footer h3').styles(raw: {'font-size': '22px'}),
    ]),

    css.media(MediaQuery.screen(maxWidth: 800.px), [
      css('.social').styles(raw: {
        'position': 'static',
        'justify-content': 'center',
        'margin-top': '22px',
      }),
    ]),
    css.media(MediaQuery.screen(maxWidth: 600.px), [
      css('.social-btn').styles(raw: {
        'width': '42px',
        'height': '42px',
        'background-size': '21px 21px',
      }),
    ]),
  ];
}