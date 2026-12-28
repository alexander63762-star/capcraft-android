struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
var out = c.rgb;
    for (var k: i32 = 0; k < 6; k++) {
        let n = f32(k);
        let cx = (n + 0.5) / 6.0 * aspect;
        let sway = sin(t * 1.6 + n * 1.3) * 0.012;
        let d = p - vec2<f32>(cx + sway, 0.09);
        let flag = step(abs(d.x), aspect / 13.0) * step(abs(d.y), 0.07);
        let holes = step(0.35, fract(d.x * 26.0)) * step(0.3, fract(d.y * 18.0));
        let tint = 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + n * 1.7);
        out = mix(out, tint, flag * holes * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
