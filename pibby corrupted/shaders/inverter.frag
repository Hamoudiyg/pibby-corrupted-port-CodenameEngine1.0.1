#pragma header

uniform int invert; // 0 = عادي، 1 = معكوس

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec4 color = flixel_texture2D(bitmap, uv);

    if (invert == 0)
    {
        gl_FragColor = color;
    }
    else
    {
        gl_FragColor = vec4(color.a - color.rgb, color.a);
    }
}