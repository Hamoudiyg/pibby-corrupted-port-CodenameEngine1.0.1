var disabled:Bool = false;

function postCreate() {
    var song = PlayState.SONG.meta.name;
    var dadName = dad != null ? dad.curCharacter : "";

    if (song == "wish-come-true" || dadName == "FNF/corrupted-bf") {
        disabled = true;
    }
}

function onDadHit(event) {
    if (disabled) return;

    if (health > 0.1) {
        health -= 0.012;
    }
}