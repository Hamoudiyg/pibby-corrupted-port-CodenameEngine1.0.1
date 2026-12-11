import flixel.text.FlxText;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

var bullets:Int = 10;
var cooldown:Bool = false;
var textRed:Bool = true;
var bulletCounter:FlxText;
var hideTween:FlxTween;
var disabled:Bool = false;

function create() {
    var song = PlayState.SONG.meta.name;
    var bfName = boyfriend != null ? boyfriend.curCharacter : "";

    if (song == "Black Mark" || song == "treasure island" || bfName == "PLAYABLE/yodi-bf") {
        disabled = true;
        return;
    }

    FlxG.sound.cache(Paths.sound("shoot"));
    FlxG.sound.cache(Paths.sound("gunclick"));
}

function postCreate() {
    if (disabled) return;

    bulletCounter = new FlxText(healthBar.x + 650, healthBar.y - 25, 0, bullets + " bullets\n remaining");
    bulletCounter.setFormat(Paths.font("bullet counter.ttf"), 30, FlxColor.WHITE, "left");
    bulletCounter.alpha = 0;
    bulletCounter.cameras = [camHUD];
    add(bulletCounter);
}

function postUpdate(elapsed:Float) {
    if (disabled) return;

    var dadName = dad != null ? dad.curCharacter : "";

    if (FlxG.keys.justPressed.SPACE && !cooldown
        && camGame.alpha == 1 && camHUD.alpha == 1 && healthBar.alpha == 1
        && camGame.visible && camHUD.visible && healthBar.visible) {

        new FlxTimer().start(3, function(_) {
            if (hideTween != null) hideTween.cancel();
            hideTween = FlxTween.tween(bulletCounter, {alpha: 0}, 1);
        });

        if (bullets > 0) {
            if (dadName != "SU/shield-steven") {
                health += 0.2;
            } else {
                var stevenBlock = PlayState.instance.stage.getSprite("Steven_block");
                if (stevenBlock != null) {
                    stevenBlock.animation.play("Block", true);
                    stevenBlock.visible = true;
                }
                dad.visible = false;
                new FlxTimer().start(0.95, function(_) {
                    if (stevenBlock != null) stevenBlock.visible = false;
                    dad.visible = true;
                });
            }

            cooldown = true;
            if (hideTween != null) hideTween.cancel();
            bulletCounter.alpha = 1;

            if (dadName != "FNF/corrupted-gf") {
                boyfriend.playAnim("attack", true);
                FlxG.sound.play(Paths.sound("shoot"), 1);

                bullets--;
                bulletCounter.text = bullets + " bullets\n remaining";
                camGame.shake(0.05, 0.05);
                camHUD.shake(0.05, 0.05);
            } else {
                bulletCounter.text = "i can't...";
            }

            new FlxTimer().start(1, function(_) cooldown = false);
        } else {
            if (dadName != "FNF/corrupted-gf") {
                boyfriend.playAnim("singRIGHTmiss", true);
                FlxG.sound.play(Paths.sound("gunclick"), 1);
                cooldown = true;
                if (hideTween != null) hideTween.cancel();
                bulletCounter.alpha = 1;
                bulletCounter.text = bullets + " bullets\n remaining";

                new FlxTimer().start(0.1, function(_) {
                    bulletCounter.borderStyle = FlxTextBorderStyle.OUTLINE;
                    bulletCounter.borderSize = 1;
                    bulletCounter.borderColor = textRed ? 0xFFFF0A0A : 0xFF000000;
                    textRed = !textRed;
                }, 6);
            } else {
                bulletCounter.text = "i can't...";
            }

            new FlxTimer().start(1, function(_) cooldown = false);
        }
    }
}