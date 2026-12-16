uniform int CellSize <
    ui_label = "Cell Size";
    ui_type = "slider";
    ui_min = 4;
    ui_max = 32;
    ui_step = 1;
> = 8;

uniform bool UseColor <
    ui_label = "Color";
> = true;

uniform float Contrast <
    ui_label = "Contrast";
    ui_type = "slider";
    ui_min = 0.2;
    ui_max = 1.5;
    ui_step = 0.01;
> = 0.6;

uniform int MaxGlyph <
    ui_label = "Max Glyph";
    ui_type = "slider";
    ui_min = 1;
    ui_max = 9;
    ui_step = 1;
> = 8;

uniform bool Invert <
    ui_label = "Invert";
> = false;

uniform float Brightness <
    ui_label = "Brightness";
    ui_type = "slider";
    ui_min = 0.0;
    ui_max = 3.0;
    ui_step = 0.01;
> = 1.0;

uniform float BackgroundOpacity <
    ui_label = "Background Opacity";
    ui_type = "slider";
    ui_min = 0.0;
    ui_max = 1.0;
    ui_step = 0.01;
> = 1.0;

texture2D ASCIIScene : COLOR;
sampler2D SceneSampler
{
    Texture = ASCIIScene;
    AddressU = CLAMP;
    AddressV = CLAMP;
    MinFilter = LINEAR;
    MagFilter = LINEAR;
};

texture2D ASCIIAtlas < source = "ascii_atlas.png"; >
{
    Width = 80;
    Height = 8;
    Format = RGBA8;
    MipLevels = 1;
};

sampler2D AtlasSampler
{
    Texture = ASCIIAtlas;
    AddressU = CLAMP;
    AddressV = CLAMP;
    MinFilter = POINT;
    MagFilter = POINT;
    MipFilter = POINT;
};

void ASCII_VS(uint id : SV_VertexID, out float4 pos : SV_Position, out float2 uv : TEXCOORD0)
{
    uv = float2(id == 2 ? 2.0 : 0.0, id == 1 ? 2.0 : 0.0);
    pos = float4(2.0 * uv.x - 1.0, 1.0 - 2.0 * uv.y, 0.0, 1.0);
}

static const float3 LumaWeights = float3(0.299, 0.587, 0.114);

float4 ASCII_PS(float4 pos : SV_Position, float2 uv : TEXCOORD0) : SV_Target
{
    float2 screenSize = float2(BUFFER_WIDTH, BUFFER_HEIGHT);
    float size = float(CellSize);

    // Keep the OpenGL grid anchored at the bottom left.
    float2 pixel = floor(float2(uv.x, 1.0 - uv.y) * screenSize) + 0.5;
    float2 cell = floor(pixel / size);
    float2 center = (cell + 0.5) * size / screenSize;
    float3 cellColor = tex2D(SceneSampler, float2(center.x, 1.0 - center.y)).rgb;

    if (Invert)
        cellColor = 1.0 - saturate(cellColor);
    float luminance = dot(cellColor, LumaWeights);
    float level = pow(saturate(luminance), Contrast);
    float glyph = min(floor(level * float(MaxGlyph + 1)), float(MaxGlyph));

    // The unmodified PNG stores the top row first.
    float2 glyphPixel = floor((pixel - cell * size) * 8.0 / size);
    float2 atlasPixel = float2(glyph * 8.0 + glyphPixel.x, 7.0 - glyphPixel.y);
    float mask = tex2D(AtlasSampler, (atlasPixel + 0.5) / float2(80.0, 8.0)).r;
    float3 tint = UseColor ? cellColor : float3(1.0, 1.0, 1.0);

    float3 result = mask * tint * Brightness;
    if (BackgroundOpacity < 1.0)
        result += (1.0 - mask) * (1.0 - BackgroundOpacity) * tex2D(SceneSampler, uv).rgb;
    return float4(result, 1.0);
}

technique ASCII
{
    pass DrawASCII
    {
        VertexShader = ASCII_VS;
        PixelShader = ASCII_PS;
    }
}
