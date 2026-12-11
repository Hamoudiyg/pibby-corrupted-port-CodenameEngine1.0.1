function onDadHit(event) {
    if (event.note.noteType == "Bothchr" && gf != null) {
        var anims = ["singLEFT", "singDOWN", "singUP", "singRIGHT"];
        var idx = event.note.noteData % 4;
        gf.playAnim(anims[idx], true);
    }
}