use fmt;
use os;
use io;
use strings;
use strconv;

export fn main() void = {
	if (len(os::args) < 2) {
		fmt::println("no file given!")!;
		os::exit(0);
	};

	const file = os::open(os::args[1])!;
	defer io::close(file)!;

	const buffer = io::drain(file)!;
	defer free(buffer);

	const input = strings::fromutf8(buffer)!;
	const rotations = strings::split(input, "\n")!;

	// Remove garbage
	for (let i = 0z; i < len(rotations); i += 1) {
		if (len(rotations[i]) < 1) {
			delete(rotations[i]);
			i -= 1;
		};
	};

	let dial = 50i;
	let password = 0i;

	fmt::println("Dial:", dial)!;

	for (let rotation .. rotations) {
		const direction = strings::sub(rotation, 0, 1);
		const clicks = strconv::stoi(strings::sub(rotation, 1))!;
		fmt::println(direction, clicks)!;

		if (direction == "L") {
			dial -= clicks % 100;
			if (dial < 0) {
				dial = 100 + dial;
			};
		} else if (direction == "R") {
			dial += clicks % 100;
			if (dial > 99) {
				dial = dial - 100;
			};
		};

		fmt::println("Dial:", dial)!;

		if (dial == 0) {
			password += 1;
		};
	};
	fmt::println("Password:", password)!;
};
