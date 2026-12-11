function postCreate() {
    for (note in notes) {
        if (note.noteType == "PibbySing") {
            note.noAnim = true;
            note.noMissAnim = true;

            if (!note.mustPress) {
                note.alpha = 0;
            }
        }
    }
}