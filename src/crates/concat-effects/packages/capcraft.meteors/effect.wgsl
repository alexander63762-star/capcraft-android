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
        let r = hash(vec2<f32>(n, 1.0), 972.0);
        let prog = fract(t * 0.25 + r);
        let head = vec2<f32>((r + prog * 0.7) * aspect, prog * 0.6);
        let d = p - head;
        let along = (d.x + d.y) * 0.7071;
        let across = (d.x - d.y) * 0.7071;
        let trail = exp(-across * across / 0.0002) * smoothstep(-0.25, 0.0, along) * step(along, 0.0);
        out = out + vec3<f32>(0.9, 0.95, 1.0) * trail * a * (1.0 - prog) * 1.2;
    }
    return vec4<f32>(out, c.a);
}
