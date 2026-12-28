struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let d = p - vec2<f32>(0.5 * aspect, 0.5);
    let r = length(d);
    let ang = atan2(d.y, d.x);
    let spokes = 0.5 + 0.5 * sin(ang * 42.0 + sin(ang * 13.0) * 2.0);
    let line = smoothstep(0.72, 0.98, spokes);
    let reach = smoothstep(0.18, 0.55, r);
    let rush = 0.7 + 0.3 * sin(r * 30.0 - t * 14.0);
    return vec4<f32>(c.rgb + vec3<f32>(1.0) * line * reach * rush * a * 0.55, c.a);
}
