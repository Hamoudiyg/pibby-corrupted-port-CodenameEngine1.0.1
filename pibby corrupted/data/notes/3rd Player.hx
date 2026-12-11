function postCreate() {
    for (note in notes) {
        if (note.noteType == "3rd Player") {
            note.noAnim = true;
            note.noMissAnim = true;
        }
    }
}