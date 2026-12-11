import flixel.util.FlxTimer;

var splashes:Array<FlxSprite> = [];
var splashTimers:Array<FlxTimer> = [null, null, null, null];

function postCreate() {
    for (note in notes) {
        if (note.noteType == "Bullet") {
            note.noteSprite = "bullet";
            note.offset.x -= 3;
            note.splashDisabled = true;
        }
    }

    var prefixes = [
        "note splash purple ",
        "note splash blue ",
        "note splash green ",
        "note splash red "
    ];

    for (i in 0...4) {
        var spr = new FlxSprite();
        spr.frames = Paths.getSparrowAtlas("bullet_splashes");
        spr.animation.addByPrefix("play", prefixes[i], 24, false);
        spr.scale.set(0.8, 0.8);
        spr.updateHitbox();
        spr.visible = false;
        spr.cameras = [camHUD];
        add(spr);
        splashes.push(spr);
    }
}

function postUpdate(elapsed:Float) {
    if (playerStrums == null) return;

    for (i in 0...4) {
        if (i < splashes.length && i < playerStrums.members.length) {
            var strum = playerStrums.members[i];
            splashes[i].setPosition(strum.x - 120, strum.y - 100);
        }
    }
}

function onNoteHit(event) {
    if (event.note.noteType == "Bullet" && !event.note.isSustainNote && event.note.mustPress) {
        health += 0.2;

        var idx = event.note.noteData % 4;
        if (idx >= 0 && idx < splashes.length) {
            splashes[idx].visible = true;
            splashes[idx].animation.play("play", true);

            if (splashTimers[idx] != null) splashTimers[idx].cancel();
            splashTimers[idx] = new FlxTimer().start(0.6, function(_) {
                splashes[idx].visible = false;
            });
        }

        if (boyfriend != null && boyfriend.curCharacter == "PLAYABLE/bf-pirate-final") {
            boyfriend.playAnim("shoot", true);
        }
    }
}

function onPlayerMiss(event) {
    if (event.note.noteType == "Bullet" && !event.note.isSustainNote) {
        health -= 0.2;
    }
}