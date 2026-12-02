class_name DiceRules
extends RefCounted

enum Mode { NORMAL, ADVANTAGE, DISADVANTAGE }


static func modifier(score: int) -> int:
    return floori((score - 10) / 2.0)


static func proficiency(level: int) -> int:
    assert(level >= 1 and level <= 20)
    return 2 + floori((level - 1) / 4.0)


static func d20(
    rng: RandomNumberGenerator,
    mode: Mode = Mode.NORMAL
) -> int:
    var first := rng.randi_range(1, 20)

    if mode == Mode.NORMAL:
        return first

    var second := rng.randi_range(1, 20)

    return maxi(first, second) \
        if mode == Mode.ADVANTAGE \
        else mini(first, second)


static func check(
    raw: int,
    bonus: int,
    difficulty: int
) -> bool:
    assert(raw >= 1 and raw <= 20)
    return raw + bonus >= difficulty


static func attack_hits(
    raw: int,
    bonus: int,
    armor_class: int
) -> bool:
    assert(raw >= 1 and raw <= 20)

    if raw == 1:
        return false

    if raw == 20:
        return true

    return raw + bonus >= armor_class


static func roll_damage(
    rng: RandomNumberGenerator,
    count: int,
    sides: int,
    bonus: int,
    critical: bool = false
) -> int:
    assert(count > 0 and sides >= 2)

    var total := bonus

    for _i in range(count * (2 if critical else 1)):
        total += rng.randi_range(1, sides)

    return maxi(0, total)
