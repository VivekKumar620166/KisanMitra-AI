import 'package:flutter_test/flutter_test.dart';
import 'package:kisanmitra_ai/core/constants/advisory_formatter.dart';
import 'package:kisanmitra_ai/core/constants/advisory_keys.dart';
import 'package:kisanmitra_ai/core/constants/agri_l10n.dart';

void main() {
  test('renders the heatwave alert in the active locale', () {
    final formatter = AdvisoryFormatter(const AgriL10n(AgriLocale.hi));

    final text = formatter.format(
      AdvisoryTopic.weather,
      AdvisoryKeys.weatherHeatwave,
      args: {'crop': 'गेहूं'},
    );

    expect(text, contains('गेहूं'));
    expect(text, isNot(contains('{crop}')));
  });

  test('falls back to the topic default when the alert key is unknown', () {
    final formatter = AdvisoryFormatter(const AgriL10n(AgriLocale.en));

    final text = formatter.format(AdvisoryTopic.pest, 'pest.not_a_real_key');

    expect(
      text,
      equals(AdvisoryCatalog.resolve(AdvisoryKeys.pestGeneric, AgriLocale.en)),
    );
  });

  test('keeps the punjabi bollworm advisory localized', () {
    final formatter = AdvisoryFormatter(const AgriL10n(AgriLocale.pa));

    final text = formatter.format(
      AdvisoryTopic.pest,
      AdvisoryKeys.pestBollworm,
      args: {'crop': 'ਨਰਮਾ'},
    );

    expect(text, contains('ਨਰਮਾ'));
    expect(formatter.locale, AgriLocale.pa);
  });
}
