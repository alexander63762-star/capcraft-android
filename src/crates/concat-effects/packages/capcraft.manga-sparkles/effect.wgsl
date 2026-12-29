struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
var light = 0.0;
    for (var k: i32 = 0; k < 10; k++) {
        let n = f32(k);
        let clock = t * 0.7 + n * 0.31;
        let cycle = floor(clock);
        let q = fract(clock);
        let at = vec2<f32>(hash(vec2<f32>(n, cycle), 281.0) * aspect, hash(vec2<f32>(n, cycle), 283.0));
        let d = abs(p - at);
        let size = 0.05 * sin(q * 3.14159);
        let arm = exp(-d.x / 0.0035) * exp(-d.y / max(size, 0.001)) + exp(-d.y / 0.0035) * exp(-d.x / max(size, 0.001));
        light += arm * sin(q * 3.14159);
    }
    return vec4<f32>(c.rgb + params.color.rgb * light * a, c.a);
}
