struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let amp = 0.014 * a;
    var disp = vec2<f32>(
        sin(uv.y * 17.0 + t * 1.4) + 0.6 * sin((uv.x + uv.y) * 29.0 - t * 1.9),
        cos(uv.x * 15.0 - t * 1.2) + 0.6 * sin(uv.y * 23.0 + t * 1.6));
    disp *= amp * 0.62;
    let lo = vec2<f32>(0.0);
    let hi = vec2<f32>(1.0);
    let r = sample(clamp(uv + disp * 1.25, lo, hi)).r;
    let g = sample(clamp(uv + disp, lo, hi)).g;
    let b = sample(clamp(uv + disp * 0.75, lo, hi)).b;
    return vec4<f32>(mix(c.rgb, vec3<f32>(r, g, b), clamp(a * 1.3, 0.0, 1.0)), c.a);
}
