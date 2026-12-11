import flixel.math.FlxMath;

var shader1:CustomShader;
var shader2:CustomShader;
var glit:Float = 0;
var removeTimer:Float = 0;
var isGlitching:Bool = false;

function postCreate() {
    shader1 = new CustomShader("Glitchy");
    shader2 = new CustomShader("shift glitch");

    shader1.AMT = 0;
    shader1.SPEED = 0;

    shader2.offsetIntensity = 0;
    shader2.noiseQuality = 100;

    camGame.addShader(shader1);
    camGame.addShader(shader2);
    camHUD.addShader(shader1);
    camHUD.addShader(shader2);

    // مشاركة الشيدر مع السكربتات الأخرى (مثل gameover_fix.hx)
    PlayState.instance.variables.set("Shader1", shader1);
    PlayState.instance.variables.set("Shader2", shader2);
}

function update(elapsed:Float) {
    glit = FlxMath.lerp(glit, 0, FlxMath.bound(elapsed * 10, 0, 1));

    if (isGlitching) {
        removeTimer -= elapsed;
        if (removeTimer <= 0) {
            isGlitching = false;
            shader1.AMT = 0;
            shader1.SPEED = 0;
        }
    }
}

function postUpdate(elapsed:Float) {
    var time = Conductor.songPosition / 1000.0;
    shader1.iTime = time;
    shader2.iTime = time;

    shader2.noiseIntensity = glit;
    shader2.colorR = glit * FlxG.random.int(-40, 40);
    shader2.colorB = glit * FlxG.random.int(-40, 40);
    shader2.colorG = glit * FlxG.random.int(-40, 40);
}

function onDadHit(event) {
    var noteType = event.noteType;
    var song = PlayState.SONG.meta.name.toLowerCase();

    if (noteType == "glitch_note" || noteType == "Bothchr" || (song == "wish-come-true" && noteType == "No Animation")) {
        shader1.AMT = 0.03;
        shader1.SPEED = 1;
        if (health > 0.1) {
            health -= 0.04;
        }
        glit += 0.01;
        removeTimer = 0.1;
        isGlitching = true;
    }
}