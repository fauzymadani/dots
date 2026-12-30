-- Generic solution patterns for "read input -> compute -> print":
-- validated input, accumulators, value splitting, range classification, menus.
-- Prefix "cp" groups them in completion: cp + read | real | count | avg |
-- divmod | denom | ladder | top2 | flags | freq | menu | money | fix | check |
-- str.  The python mirror in lua/snippets/python/patterns.lua uses prefix "pp"
-- with the same stems (cpread <-> ppread).
-- Bodies assume: <iostream> <iomanip> <limits> <string> <vector> <cctype>
return {
	s('cpread', {
		t({
			'int value = 0;',
			'while (true) {',
			'  std::cout << "Enter a value: ";',
			'  if (std::cin >> value && value >= ',
		}),
		i(1, '0'),
		t(' && value <= '),
		i(2, '100'),
		t({
			') {',
			'    break;',
			'  }',
			'  std::cin.clear();',
			"  std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\\n');",
			'  std::cout << "Invalid input, try again." << std::endl;',
			'}',
		}),
		i(0),
	}),

	s('cpreal', {
		t({
			'double value = 0.0;',
			'while (true) {',
			'  std::cout << "Enter a value: ";',
			'  if (std::cin >> value && value > ',
		}),
		i(1, '0.0'),
		t({
			') {',
			'    break;',
			'  }',
			'  std::cin.clear();',
			"  std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\\n');",
			'  std::cout << "Invalid input, try again." << std::endl;',
			'}',
		}),
		i(0),
	}),

	s('cpcount', {
		t({
			'int n = 0;',
			'std::cout << "How many values? ";',
			'std::cin >> n;',
			'',
			'for (int i = 1; i <= n; ++i) {',
			'  int x = 0;',
			'  std::cout << "Value " << i << ": ";',
			'  std::cin >> x;',
			'  ',
		}),
		i(1, '// use x'),
		t({ '', '}' }),
		i(0),
	}),

	s('cpavg', {
		t({
			'int total = 0;',
			'int count = 0;',
			'for (int x : values) {',
			'  total += x;',
			'  ++count;',
			'}',
			'double average = count > 0 ? static_cast<double>(total) / count : 0.0;',
			'std::cout << "Average: " << std::fixed << std::setprecision(2) << average << std::endl;',
		}),
		i(0),
	}),

	s('cpdivmod', {
		t({
			'int hours = totalSeconds / 3600;',
			'int minutes = (totalSeconds % 3600) / 60;',
			'int seconds = totalSeconds % 60;',
			'std::cout << hours << "h " << minutes << "m " << seconds << "s" << std::endl;',
		}),
		i(0),
	}),

	s('cpdenom', {
		t('const std::vector<int> units = {'),
		i(1, '50000, 20000, 10000, 5000, 1000, 500, 200, 100'),
		t({ '};', 'int rest = ' }),
		i(2, 'amount'),
		t({
			';',
			'for (int unit : units) {',
			'  int count = rest / unit;',
			'  rest %= unit;',
			'  std::cout << unit << ": " << count << std::endl;',
			'}',
			'if (rest != 0) {',
			'  std::cout << "left over: " << rest << std::endl;',
			'}',
		}),
		i(0),
	}),

	s('cpladder', {
		t('if (value < '),
		i(1, '18.5'),
		t({
			') {',
			'  category = "low";',
			'} else if (value < ',
		}),
		i(2, '25.0'),
		t({
			') {',
			'  category = "normal";',
			'} else {',
			'  category = "high";',
			'}',
		}),
		i(0),
	}),

	s('cptop2', {
		t({
			'int best = numbers[0];',
			'int second = 0;',
			'bool hasSecond = false;',
			'for (std::size_t i = 1; i < numbers.size(); ++i) {',
			'  if (numbers[i] > best) {',
			'    second = best;',
			'    best = numbers[i];',
			'    hasSecond = true;',
			'  } else if (numbers[i] < best && (!hasSecond || numbers[i] > second)) {',
			'    second = numbers[i];',
			'    hasSecond = true;',
			'  }',
			'}',
			'if (!hasSecond) {',
			'  std::cout << "No second largest" << std::endl;',
			'}',
		}),
		i(0),
	}),

	s('cpflags', {
		t({
			'bool allPass = true;',
			'bool anyFail = false;',
			'for (int x : values) {',
			'  if (x < ',
		}),
		i(1, '60'),
		t({
			') {',
			'    allPass = false;',
			'    anyFail = true;',
			'  }',
			'}',
		}),
		i(0),
	}),

	s('cpfreq', {
		t({
			'for (std::size_t i = 0; i < text.size(); ++i) {',
			'  bool seen = false;',
			'  for (std::size_t j = 0; j < i; ++j) {',
			'    if (text[j] == text[i]) {',
			'      seen = true;',
			'      break;',
			'    }',
			'  }',
			'  if (seen) {',
			'    continue;',
			'  }',
			'  int count = 0;',
			'  for (char c : text) {',
			'    if (c == text[i]) {',
			'      ++count;',
			'    }',
			'  }',
			'  std::cout << text[i] << ": " << count << std::endl;',
			'}',
		}),
		i(0),
	}),

	s('cpmenu', {
		t({
			'int choice = 0;',
			'while (choice != 3) {',
			'  std::cout << "1. Option one" << std::endl;',
			'  std::cout << "2. Option two" << std::endl;',
			'  std::cout << "3. Exit" << std::endl;',
			'  std::cout << "Choose: ";',
			'  if (!(std::cin >> choice)) {',
			'    std::cin.clear();',
			"    std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\\n');",
			'    choice = 0;',
			'  }',
			'  switch (choice) {',
			'    case 1:',
			'      ',
		}),
		i(1, '// option one'),
		t({
			'',
			'      break;',
			'    case 2:',
			'      ',
		}),
		i(2, '// option two'),
		t({
			'',
			'      break;',
			'    case 3:',
			'      std::cout << "Goodbye" << std::endl;',
			'      break;',
			'    default:',
			'      std::cout << "Invalid choice" << std::endl;',
			'      break;',
			'  }',
			'}',
		}),
		i(0),
	}),

	s('cpmoney', {
		t({
			'std::string withThousands(long long value) {',
			'  std::string digits = std::to_string(value < 0 ? -value : value);',
			'  std::string out;',
			'  for (std::size_t i = 0; i < digits.size(); ++i) {',
			'    out += digits[i];',
			'    std::size_t left = digits.size() - i - 1;',
			'    if (left > 0 && left % 3 == 0) {',
			"      out += '.';",
			'    }',
			'  }',
			'  return (value < 0 ? "-" : "") + out;',
			'}',
		}),
		i(0),
	}),

	s('cpfix', {
		t('std::cout << std::fixed << std::setprecision(2) << '),
		i(1, 'value'),
		t(' << std::endl;'),
		i(0),
	}),

	s('cpcheck', {
		t('if ('),
		i(1, 'height <= 0'),
		t({ ') {', '  std::cout << "' }),
		i(2, 'height must be positive'),
		t({
			'" << std::endl;',
			'  return 1;',
			'}',
		}),
		i(0),
	}),

	s('cpstr', {
		t({
			'std::string text;',
			'std::getline(std::cin >> std::ws, text);',
			'for (char& c : text) {',
			'  c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));',
			'}',
		}),
		i(0),
	}),
}
