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
        let r = hash(vec2<f32>(n, 1.0), 411.0);
        let ph = fract(r + t * 0.14);
        let head = vec2<f32>((1.15 - ph * 1.3) * aspect, ph * 0.85 + r * 0.1);
        let d = p - head;
        let along = clamp((d.x * 0.83 - d.y * 0.55) / 0.34, 0.0, 1.0);
        let across = abs(d.x * 0.55 + d.y * 0.83);
        let tail = exp(-across / (0.004 + along * 0.02)) * (1.0 - along) * sin(ph * 3.14159);
        let tint = 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + n * 1.9);
        out += tint * tail * a * 0.8;
    }
    return vec4<f32>(out, c.a);
}
