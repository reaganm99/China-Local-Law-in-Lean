import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第三十三条（节选）　城乡规划确定的铁路、公路、道路、港口、轨道交通、机场、公园、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、水库、水源地、自然保护区、风景名胜保护区、文物保护区、防汛通道、消防通道、公交场站、公厕、垃圾中转站、垃圾填埋场及焚烧厂、污水处理厂和学校、幼儿园、文化体育等公共服务设施用地以及其他需要依法保护的用地，不得擅自改变使用性质，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a828623c4362_33 : Rule :=
  ⟨"城乡规划确定的铁路、公路、道路、港口、轨道交通、机场、公园、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、水库、水源地、自然保护区、风景名胜保护区、文物保护区、防汛通道、消防通道、公交场站、公厕、垃圾中转站、垃圾填埋场及焚烧厂、污水处理厂和学校、幼儿园、文化体育等公共服务设施用地以及其他需要依法保护的用地，", "本分句依上下文确定的适用主体", "擅自", "改变使用性质", .ban⟩
theorem rule_a828623c4362_33 (e : Evidence) :
    review check_a828623c4362_33 e = outcome check_a828623c4362_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a828623c4362_33.context = .yes ∧ e.party check_a828623c4362_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a828623c4362_33.action = .yes ∧ qualification check_a828623c4362_33 e = .yes :=
  review_iff check_a828623c4362_33 e
example : tests check_a828623c4362_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
