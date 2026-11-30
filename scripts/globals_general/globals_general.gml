#macro DELTA_SECONDS (delta_time / 1000000)


function array_pick_random(_array) {
    if (array_length(_array) == 0) return undefined;
    return _array[irandom(array_length(_array)) - 1];
}

