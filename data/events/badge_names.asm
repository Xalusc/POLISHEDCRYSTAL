BadgeNames:
    list_start
    li "ZEPHYR"
    li "HIVE"
    li "PLAIN"
    li "FOG"
    li "MINERAL"
    li "STORM"
    li "GLACIER"
    li "RISING"
    li "BOULDER"
    li "CASCADE"
    li "THUNDER"
    li "RAINBOW"
if DEF(FAITHFUL)
    li "SOUL"
    li "MARSH"
else
    li "MARSH"
    li "SOUL"
endc
    li "VOLCANO"
    li "EARTH"
    assert_list_length NUM_BADGES
