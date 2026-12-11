import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;

function postCreate() {
    var song = PlayState.SONG.meta.name;
    if (song == "Black Mark" || song == "Treasure Island") return;

    var bfName = boyfriend != null ? boyfriend.curCharacter : "";
    if (bfName == "PLAYABLE/survivor-bf") {
        gameOverCharacter = "Game_Overs/bf-dead";
    } else if (bfName == "PLAYABLE/yodi-bf") {
        gameOverCharacter = "Game_Overs/bf-yodi-death";
    }
}

function onGameOver(event) {
    var song = PlayState.SONG.meta.name;
    if (song == "Black Mark" || song == "Treasure Island") return;

    var bfName = boyfriend != null ? boyfriend.curCharacter : "";
    var shader1 = PlayState.instance.variables.get("Shader1");

    // تنفيذ التعديلات بعد فتح شاشة GameOverSubstate
    new flixel.util.FlxTimer().start(0.01, function(_) {
        var sub = FlxG.state.subState;
        if (sub != null && sub.boyfriend != null) {
            sub.boyfriend.scrollFactor.set(0, 0);
            if (bfName != "PLAYABLE/yodi-bf") {
                sub.boyfriend.screenCenter();
            } else {
                sub.boyfriend.setPosition(350, 200);
            }
        }
        if (shader1 != null) {
            shader1.AMT = 0.03;
            shader1.SPEED = 1;
        }
    });
}