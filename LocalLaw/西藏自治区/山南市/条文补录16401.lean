import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第四条（节选）　文明行为促进工作应当坚持党委领导、政府主导、公众参与、系统推进，引导、鼓励、教育与处罚相结合的原则，形成共建、共治、共享文明建设长效机制，推动文明行为促进工作与经济社会协调发展。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7e072be06668_4 : Rule :=
  ⟨"本条适用范围与共同条件", "文明行为促进工作", "", "坚持党委领导、政府主导、公众参与、系统推进，引导、鼓励、教育与处罚相结合的原则，形成共建、共治、共享文明建设长效机制，推动文明行为促进工作与经济社会协调发展", .duty⟩
theorem rule_7e072be06668_4 (e : Evidence) :
    review check_7e072be06668_4 e = outcome check_7e072be06668_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e072be06668_4.context = .yes ∧ e.party check_7e072be06668_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e072be06668_4.action = .yes ∧ qualification check_7e072be06668_4 e = .yes :=
  review_iff check_7e072be06668_4 e
example : tests check_7e072be06668_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第二十条（节选）　高于规定额度的，砂石料采矿权人在取得采矿许可证前，首次缴款比例不得低于砂石料采矿权出让收益的百分之二十，剩余部分在砂石料采矿权有效期内分年度缴纳。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad216f7c397d_20 : Rule :=
  ⟨"高于规定额度的，砂石料采矿权人在取得采矿许可证前，首次缴款比例", "本分句依上下文确定的适用主体", "", "低于砂石料采矿权出让收益的百分之二十，剩余部分在砂石料采矿权有效期内分年度缴纳", .ban⟩
theorem rule_ad216f7c397d_20 (e : Evidence) :
    review check_ad216f7c397d_20 e = outcome check_ad216f7c397d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad216f7c397d_20.context = .yes ∧ e.party check_ad216f7c397d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad216f7c397d_20.action = .yes ∧ qualification check_ad216f7c397d_20 e = .yes :=
  review_iff check_ad216f7c397d_20 e
example : tests check_ad216f7c397d_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五十七条（节选）　解释地方性法规应当坚持法制统一原则，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c9885e79679d_57 : Rule :=
  ⟨"解释地方性法规", "本分句依上下文确定的适用主体", "", "坚持法制统一原则", .duty⟩
theorem rule_c9885e79679d_57 (e : Evidence) :
    review check_c9885e79679d_57 e = outcome check_c9885e79679d_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9885e79679d_57.context = .yes ∧ e.party check_c9885e79679d_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9885e79679d_57.action = .yes ∧ qualification check_c9885e79679d_57 e = .yes :=
  review_iff check_c9885e79679d_57 e
example : tests check_c9885e79679d_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
