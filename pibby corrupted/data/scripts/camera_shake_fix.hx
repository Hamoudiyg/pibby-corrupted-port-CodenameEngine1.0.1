import flixel.math.FlxMath;

var betterShake:Bool = false;
var betterShakeHardness:Float = 0.5;
var betterShakeFadeTime:Float = 0.15;

var shakeI:Float = 0;

function postUpdate(elapsed:Float) {
    if (!betterShake) return;

    for (cam in [camGame, camHUD]) {
        if (cam == null) continue;
        shakeI += elapsed * 10;
        // يطبق تأثير الميلان الخفيف أثناء الاهتزاز النشط للكاميرا
        if (cam._fxShakeDuration > 0) {
            var intensity = cam._fxShakeIntensity;
            cam.angle = Math.sin(shakeI * 62) * FlxMath.bound(intensity * 66, -60, 60) * (1 - betterShakeHardness);
        } else if (cam.angle != 0 && Math.abs(cam.angle) < 1) {
            cam.angle = 0;
        }
    }
}