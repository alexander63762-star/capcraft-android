struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
var out = c.rgb;
    for (var k: i32 = 0; k < 16; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 241.0);
        let s = hash(vec2<f32>(n, 2.0), 243.0);
        let x = fract(r + t * 0.03 + sin(t * 0.7 + n) * 0.04) * aspect;
        let y = fract(s + t * (0.05 + r * 0.04));
        let d = p - vec2<f32>(x, y);
        let turn = t * (0.6 + r) + n;
        let ca = cos(turn); let sa = sin(turn);
        let q = vec2<f32>(d.x * ca + d.y * sa, d.y * ca - d.x * sa);
        let e = length(q / vec2<f32>(0.02, 0.011));
        let leaf = 1.0 - smoothstep(0.7, 1.0, e);
        let tint = mix(params.color.rgb, vec3<f32>(0.75, 0.2, 0.08), s);
        out = mix(out, tint, leaf * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
