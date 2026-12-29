struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let centre = vec2<f32>(0.78 * aspect, 0.2);
    let d = length(p - centre);
    let cut = length(p - centre - vec2<f32>(0.045, -0.02));
    let moon = (1.0 - smoothstep(0.085, 0.095, d)) * smoothstep(0.07, 0.082, cut);
    let halo = exp(-d / 0.16) * 0.35;
    let cell = floor(p * 80.0);
    let star = step(0.99, hash(cell, 441.0)) * (0.6 + 0.4 * sin(t * 2.4 + hash(cell, 443.0) * 18.0));
    let tint = params.color.rgb;
    return vec4<f32>(mix(c.rgb, tint, moon * a) + tint * halo * a + vec3<f32>(1.0) * star * a * 0.6, c.a);
}
