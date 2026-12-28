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
    let ang = abs(fract(atan2(d.y, d.x) / 6.2832 * 6.0 + t * 0.05) - 0.5);
    let facet = 0.5 + 0.5 * cos(vec3<f32>(0.0, 2.1, 4.2) + ang * 12.0 + r * 9.0 - t);
    let fade = 1.0 - smoothstep(0.45, 0.8, r);
    return vec4<f32>(c.rgb + facet * fade * a * 0.4, c.a);
}
