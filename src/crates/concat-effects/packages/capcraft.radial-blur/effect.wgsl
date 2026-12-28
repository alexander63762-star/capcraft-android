struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let centre = vec2<f32>(0.5 * aspect, 0.5);
    let d = p - centre;
    let spin = 0.4 * a * (0.6 + 0.4 * sin(t * 0.4));
    var sum = vec3<f32>(0.0);
    for (var k: i32 = 0; k < 10; k++) {
        let s = f32(k) / 9.0 - 0.5;
        let ang = s * spin;
        let ca = cos(ang);
        let sa = sin(ang);
        let q = centre + vec2<f32>(d.x * ca - d.y * sa, d.x * sa + d.y * ca);
        let quv = clamp(vec2<f32>(q.x / aspect, q.y), vec2<f32>(0.0), vec2<f32>(1.0));
        sum += sample(quv).rgb;
    }
    let spun = sum / 10.0;
    return vec4<f32>(mix(c.rgb, spun, clamp(a * 1.2, 0.0, 1.0)), c.a);
}
