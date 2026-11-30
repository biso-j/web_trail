import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class DonatePage extends StatelessComponent {
  const DonatePage({super.key});

  Component _donateBtn(String text, String href) =>
      a(classes: 'donate-link', href: href, [Component.text(text)]);

  Component _item(String name, String price) => li([
        span(classes: 'give-name', [Component.text(name)]),
        span(classes: 'give-price', [Component.text(' – $price')]),
      ]);

  @override
  Component build(BuildContext context) {
    return div(classes: 'donate-page', [
      // Top banner: photo with text, no blur
      section(classes: 'donate-banner', [
        h1([
          Component.text('"For you know the grace of our Lord Jesus Christ, that though he was rich, '
              'yet for your sake he became poor, so that you by his poverty might become rich."'),
          br(),
          span(classes: 'verse-ref', [Component.text('2 Corinthians 8:9')]),
        ]),
      ]),

      section(classes: 'give', [
        ul([
          _item('Transport a Traveling Teacher', '\$100/month'),
          _item('Support One Church Planter', '\$150/month'),
          _item('Support a Planting Family', '\$250/month'),
          _item('Fully Train a Resident', '\$600/month'),
          li([
            span(classes: 'give-name', [
              Component.text('Give to the General Fund to help ensure that our operations continue running'),
            ]),
          ]),
        ]),
        div(classes: 'give-buttons', [
          _donateBtn('DONATE FROM THE USA', '#'),
          _donateBtn('DONATE FROM CANADA', '#'),
          _donateBtn('DONATE FROM EUROPE', '#'),
          _donateBtn('DONATE FROM THE UK', '#'),
        ]),
      ]),

      div(classes: 'wave-line', []),

      // To donate from Egypt
      section(classes: 'egypt', [
        h2([Component.text('To donate from Egypt')]),
        div(classes: 'egypt-text', [
          p([
            Component.text('1- Al Ahli Bank – Kuwait Finance House'),
            br(),
            Component.text('Shubra Branch'),
            br(),
            Component.text('Account Name:'),
          ]),
          p(classes: 'arabic', [Component.text('ينابيع الماء')]),
          p([
            Component.text('Account Number:'),
            br(),
            Component.text('0004162389007'),
          ]),
          p([
            Component.text('2- Or via Orange Cash or the e-wallet on InstaPay'),
            br(),
            Component.text('01200711714'),
          ]),
          p([
            Component.text('Important Note:'),
            br(),
            Component.text(
              'Kindly send a photo of the deposit receipt so that we can issue an official receipt '
              'confirming the amount received. Please send it to the following number:',
            ),
          ]),
          p([Component.text('+201288257622')]),
        ]),
      ]),

      div(classes: 'wave-line wave-to-blue', []),

      // Other Ways To Help
      section(classes: 'help', [
        h2([Component.text('Other Ways To Help')]),
        div(classes: 'help-card', [
          img(src: './images/donate-help.jpg', alt: 'Other ways to help'),
          h3([Component.text('Sign Up For Our Newsletters')]),
          p([
            Component.text(
              'If you are interested in receiving our e-newsletter and/or printed newsletters, '
              'please send your contact information to our US Administrator, Pat Ritacco.',
            ),
          ]),
        ]),
      ]),

      div(classes: 'wave-line wave-from-blue', []),

      // Contact us
      section(classes: 'donate-contact', [
        div(classes: 'donate-contact-info', [
          h2([Component.text('Contact us.')]),
          p([Component.text('401.556.9348')]),
          p([Component.text('info@streamsinternational.org')]),
          p([Component.text('P. O. Box 131, Scandia, MN 55073')]),
        ]),
        div(classes: 'donate-contact-action', [
          h3([Component.text('For Questions and Inquiries')]),
          a(classes: 'donate-link', href: 'contactus', [Component.text('Contact Form')]),
        ]),
      ]),
    ]);
  }

  static const _wave =
      "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 100' preserveAspectRatio='none'%3E%3Cpath d='M0,55 C300,0 600,100 1000,50 C1200,25 1350,40 1440,45' fill='none' stroke='%23a59a3b' stroke-width='4' vector-effect='non-scaling-stroke'/%3E%3C/svg%3E\")";

  static const _waveToBlue =
      "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 100' preserveAspectRatio='none'%3E%3Cpath d='M0,55 C300,0 600,100 1000,50 C1200,25 1350,40 1440,45 L1440,100 L0,100 Z' fill='%23bfe0e8'/%3E%3Cpath d='M0,55 C300,0 600,100 1000,50 C1200,25 1350,40 1440,45' fill='none' stroke='%23a59a3b' stroke-width='4' vector-effect='non-scaling-stroke'/%3E%3C/svg%3E\")";

  static const _waveFromBlue =
      "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 100' preserveAspectRatio='none'%3E%3Cpath d='M0,55 C300,0 600,100 1000,50 C1200,25 1350,40 1440,45 L1440,0 L0,0 Z' fill='%23bfe0e8'/%3E%3Cpath d='M0,55 C300,0 600,100 1000,50 C1200,25 1350,40 1440,45' fill='none' stroke='%23a59a3b' stroke-width='4' vector-effect='non-scaling-stroke'/%3E%3C/svg%3E\")";

  @css
  static List<StyleRule> get styles => [
    css('.donate-page').styles(raw: {'background': '#f7fdfd'}),

    // Banner
    css('.donate-banner').styles(raw: {
      'min-height': '300px',
      'display': 'flex',
      'align-items': 'center',
      'justify-content': 'center',
      'padding': '60px 20px',
      'background': "linear-gradient(rgba(0,0,0,0.35), rgba(0,0,0,0.35)), url('./images/top-banner.jpg') center / cover no-repeat",
    }),
    css('.donate-banner h1').styles(raw: {
      'max-width': '900px',
      'margin': '0',
      'font-size': '30px',
      'line-height': '1.4',
      'font-weight': '600',
      'text-align': 'center',
      'color': '#f7fdfd',
    }),
    css('.verse-ref').styles(raw: {
      'display': 'inline-block',
      'margin-top': '14px',
      'font-size': '22px',
      'font-weight': '400',
    }),

    // Giving list
    css('.give').styles(raw: {
      'max-width': '760px',
      'margin': '0 auto',
      'padding': '60px 24px 20px',
      'background': '#f7fdfd',
    }),
    css('.give ul').styles(raw: {'margin': '0 0 30px', 'padding-left': '22px', 'list-style': 'none'}),
    css('.give li').styles(raw: {
      'position': 'relative',
      'margin-bottom': '12px',
      'font-size': '22px',
      'font-weight': '700',
      'line-height': '1.4',
    }),
    css('.give li::before').styles(raw: {
      'content': '"◆"',
      'position': 'absolute',
      'left': '-22px',
      'top': '4px',
      'font-size': '12px',
      'color': '#a59a3b',
    }),
    css('.give-name').styles(raw: {'color': '#2a8c78'}),
    css('.give-price').styles(raw: {'color': '#a59a3b'}),
    css('.give-buttons').styles(raw: {
      'display': 'grid',
      'grid-template-columns': 'repeat(2, max-content)',
      'gap': '16px 40px',
    }),
    css('.donate-link').styles(raw: {
      'display': 'inline-block',
      'padding': '12px 22px',
      'font-size': '15px',
      'font-weight': '700',
      'text-align': 'center',
      'text-decoration': 'none',
      'color': 'white',
      'background': '#a59a3b',
      'border-radius': '8px',
    }),

    // Waves
    css('.wave-line').styles(raw: {
      'height': '70px',
      'background': '$_wave center / 100% 100% no-repeat, #f7fdfd',
    }),
    css('.wave-to-blue').styles(raw: {
      'background': '$_waveToBlue center / 100% 100% no-repeat, #f7fdfd',
    }),
    css('.wave-from-blue').styles(raw: {
      'background': '$_waveFromBlue center / 100% 100% no-repeat, #f7fdfd',
    }),

    // Egypt
    css('.egypt').styles(raw: {'padding': '30px 24px 40px', 'text-align': 'center', 'background': '#f7fdfd'}),
    css('.egypt h2').styles(raw: {'margin': '0 0 30px', 'font-size': '44px', 'color': '#2a8c78'}),
    css('.egypt-text').styles(raw: {'max-width': '420px', 'margin': '0 auto'}),
    css('.egypt-text p').styles(raw: {
      'margin': '0 0 26px',
      'font-size': '18px',
      'font-weight': '700',
      'line-height': '1.4',
      'color': '#111',
    }),
    css('.egypt-text .arabic').styles(raw: {'font-weight': '400'}),

    // Other ways to help
    css('.help').styles(raw: {'padding': '60px 24px 70px', 'text-align': 'center', 'background': '#bfe0e8'}),
    css('.help h2').styles(raw: {'margin': '0 0 36px', 'font-size': '40px', 'color': '#a59a3b'}),
    css('.help-card').styles(raw: {
      'max-width': '820px',
      'margin': '0 auto',
      'padding': '30px 30px 40px',
      'background': '#f7fdfd',
    }),
    css('.help-card img').styles(raw: {
      'display': 'block',
      'width': '100%',
      'max-width': '360px',
      'height': 'auto',
      'margin': '0 auto 30px',
    }),
    css('.help-card h3').styles(raw: {'margin': '0 0 14px', 'font-size': '30px', 'color': '#a59a3b'}),
    css('.help-card p').styles(raw: {
      'max-width': '640px',
      'margin': '0 auto',
      'font-size': '15px',
      'line-height': '1.6',
      'color': '#1d4d4f',
    }),
    css('.help-card a').styles(raw: {'color': '#a59a3b'}),

    // Contact us
    css('.donate-contact').styles(raw: {
      'display': 'grid',
      'grid-template-columns': '1fr 1fr',
      'gap': '30px',
      'align-items': 'start',
      'max-width': '1100px',
      'margin': '0 auto',
      'padding': '40px 40px 90px',
      'background': '#f7fdfd',
    }),
    css('.donate-contact h2').styles(raw: {'margin': '0 0 16px', 'font-size': '44px', 'color': '#1d4d4f'}),
    css('.donate-contact-info p').styles(raw: {
      'margin': '0 0 12px',
      'font-size': '15px',
      'font-weight': '700',
      'color': '#1d4d4f',
    }),
    css('.donate-contact-action').styles(raw: {'text-align': 'center', 'padding-top': '14px'}),
    css('.donate-contact-action h3').styles(raw: {'margin': '0 0 20px', 'font-size': '26px', 'color': '#1d4d4f'}),

    // Responsive
    css.media(MediaQuery.screen(maxWidth: 900.px), [
      css('.donate-banner h1').styles(raw: {'font-size': '26px'}),
      css('.donate-contact').styles(raw: {'grid-template-columns': '1fr', 'padding': '30px 24px 70px'}),
      css('.donate-contact-action').styles(raw: {'text-align': 'left'}),
    ]),
    css.media(MediaQuery.screen(maxWidth: 600.px), [
      css('.donate-banner').styles(raw: {'min-height': '220px'}),
      css('.donate-banner h1').styles(raw: {'font-size': '20px'}),
      css('.verse-ref').styles(raw: {'font-size': '16px'}),
      css('.give li').styles(raw: {'font-size': '18px'}),
      css('.give-buttons').styles(raw: {'grid-template-columns': '1fr'}),
      css('.egypt h2').styles(raw: {'font-size': '32px'}),
      css('.help h2').styles(raw: {'font-size': '30px'}),
      css('.help-card').styles(raw: {'padding': '20px 18px 30px'}),
    ]),
  ];
}