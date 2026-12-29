struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let cell = vec2<f32>(floor(uv.x * 7.0), floor(uv.y * 7.0));
    let f = vec2<f32>(fract(uv.x * 7.0), fract(uv.y * 7.0));
    let seed = hash(cell, 321.0);
    let diag = abs(f.x - f.y + (seed - 0.5) * 0.7);
    let crack = exp(-diag / 0.025);
    let glint = 0.6 + 0.4 * sin(t * 2.0 + seed * 12.0);
    let facet = (seed - 0.5) * 0.14;
    return vec4<f32>(c.rgb * (1.0 + facet * a) + params.color.rgb * crack * glint * a * 0.5, c.a);
}
