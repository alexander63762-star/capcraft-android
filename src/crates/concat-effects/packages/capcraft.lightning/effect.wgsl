struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let clock = t * 1.2;
    let cycle = floor(clock);
    let q = fract(clock);
    var light = vec3<f32>(0.0);
    if (hash(vec2<f32>(cycle, 1.0), 61.0) < 0.6 && q < 0.35) {
        let x0 = (0.15 + hash(vec2<f32>(cycle, 2.0), 63.0) * 0.7) * aspect;
        let jag = sin(uv.y * 23.0 + cycle) * 0.025 + sin(uv.y * 61.0 + cycle * 3.0) * 0.012;
        let d = abs(p.x - x0 - jag);
        let power = (1.0 - q / 0.35) * (0.6 + 0.4 * sin(q * 90.0));
        let reach = 1.0 - smoothstep(0.55, 0.75, uv.y);
        light = params.color.rgb * ((exp(-d / 0.004) + exp(-d / 0.05) * 0.35) * reach + 0.12) * power;
    }
    return vec4<f32>(c.rgb + light * a, c.a);
}
