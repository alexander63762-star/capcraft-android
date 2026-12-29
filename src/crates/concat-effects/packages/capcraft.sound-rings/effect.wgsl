struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let d = length(p - vec2<f32>(0.5 * aspect, 0.5));
    var light = 0.0;
    for (var k: i32 = 0; k < 4; k++) {
        let q = fract(t * 0.6 + f32(k) * 0.25);
        let off = abs(d - q * 0.8);
        light += exp(-off / 0.006) * (1.0 - q);
    }
    let tint = mix(params.color.rgb, vec3<f32>(0.35, 0.75, 1.0), uv.y);
    return vec4<f32>(c.rgb + tint * light * a, c.a);
}
