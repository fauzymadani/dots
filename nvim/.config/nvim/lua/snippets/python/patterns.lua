-- Generic solution patterns for "read input -> compute -> print" exercises:
-- validated input, accumulators, value splitting, range classification.
-- Prefix "pp" groups them in completion: pp + read | real | count | avg |
-- divmod | denom | ladder | top2 | flags | freq | money | fix | check | str.
-- The cpp mirror in lua/snippets/cpp/patterns.lua uses prefix "cp" with the
-- same stems (ppread <-> cpread), so solutions port over directly.
return {
	s('ppread', {
		t({
			'while True:',
			'    try:',
			'        value = int(input("Enter a value: "))',
			'    except ValueError:',
			'        print("Not a number, try again.")',
			'        continue',
			'    if ',
		}),
		i(1, '0 <= value <= 100'),
		t({
			':',
			'        break',
			'    print("Out of range, try again.")',
		}),
		i(0),
	}),

	s('ppreal', {
		t({
			'while True:',
			'    try:',
			'        value = float(input("Enter a value: "))',
			'    except ValueError:',
			'        print("Not a number, try again.")',
			'        continue',
			'    if ',
		}),
		i(1, 'value > 0'),
		t({
			':',
			'        break',
			'    print("Invalid value, try again.")',
		}),
		i(0),
	}),

	s('ppcount', {
		t('n = int(input("How many values? "))'),
		t({ '', '', 'for i in range(1, n + 1):', '    x = int(input(f"Value {i}: "))', '    ' }),
		i(1, 'pass  # use x'),
		i(0),
	}),

	s('ppavg', {
		t({
			'total = 0',
			'count = 0',
			'for x in values:',
			'    total += x',
			'    count += 1',
			'average = total / count if count else 0.0',
			'print(f"Average: {average:.2f}")',
		}),
		i(0),
	}),

	s('ppdivmod', {
		t({
			'hours, rest = divmod(total_seconds, 3600)',
			'minutes, seconds = divmod(rest, 60)',
			'print(f"{hours}h {minutes}m {seconds}s")',
		}),
		i(0),
	}),

	s('ppdenom', {
		t('units = ['),
		i(1, '50000, 20000, 10000, 5000, 1000, 500, 200, 100'),
		t({ ']', 'rest = ' }),
		i(2, 'amount'),
		t({
			'',
			'for unit in units:',
			'    count, rest = divmod(rest, unit)',
			'    print(f"{unit}: {count}")',
			'if rest:',
			'    print(f"left over: {rest}")',
		}),
		i(0),
	}),

	s('ppladder', {
		t('if value < '),
		i(1, '18.5'),
		t({
			':',
			'    category = "low"',
			'elif value < ',
		}),
		i(2, '25.0'),
		t({
			':',
			'    category = "normal"',
			'else:',
			'    category = "high"',
		}),
		i(0),
	}),

	s('pptop2', {
		t({
			'best = numbers[0]',
			'second = None',
			'for x in numbers[1:]:',
			'    if x > best:',
			'        second, best = best, x',
			'    elif x < best and (second is None or x > second):',
			'        second = x',
			'if second is None:',
			'    print("No second largest")',
		}),
		i(0),
	}),

	s('ppflags', {
		t({
			'all_pass = True',
			'any_fail = False',
			'for x in values:',
			'    if x < ',
		}),
		i(1, '60'),
		t({
			':',
			'        all_pass = False',
			'        any_fail = True',
		}),
		i(0),
	}),

	s('ppfreq', {
		t({
			'for i in range(len(text)):',
			'    seen = False',
			'    for j in range(i):',
			'        if text[j] == text[i]:',
			'            seen = True',
			'            break',
			'    if seen:',
			'        continue',
			'    count = 0',
			'    for c in text:',
			'        if c == text[i]:',
			'            count += 1',
			'    print(f"{text[i]}: {count}")',
		}),
		i(0),
	}),

	s('ppmoney', {
		t({
			'def with_thousands(amount):',
			'    return f"{amount:,}".replace(",", ".")',
			'',
			'print(f"Total: Rp {with_thousands(total)}")',
		}),
		i(0),
	}),

	s('ppfix', {
		t('print(f"{'),
		i(1, 'value'),
		t(':.2f}")'),
		i(0),
	}),

	s('ppcheck', {
		t('if '),
		i(1, 'height <= 0'),
		t({ ':', '    print("' }),
		i(2, 'height must be positive'),
		t({
			'")',
			'    raise SystemExit(1)',
		}),
		i(0),
	}),

	s('ppstr', {
		t('text = input("Enter text: ").strip().upper()'),
		i(0),
	}),
}
