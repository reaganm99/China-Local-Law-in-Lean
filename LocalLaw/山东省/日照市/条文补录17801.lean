import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第三十三条（节选）　热线工作中涉及的国家秘密、商业秘密、个人隐私及有关个人信息，有关单位和人员应当依法履行保密义务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cec47f9997d_33 : Rule :=
  ⟨"热线工作中涉及的国家秘密、商业秘密、个人隐私及有关个人信息", "有关单位和人员", "依法", "履行保密义务", .duty⟩
theorem rule_7cec47f9997d_33 (e : Evidence) :
    review check_7cec47f9997d_33 e = outcome check_7cec47f9997d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cec47f9997d_33.context = .yes ∧ e.party check_7cec47f9997d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cec47f9997d_33.action = .yes ∧ qualification check_7cec47f9997d_33 e = .yes :=
  review_iff check_7cec47f9997d_33 e
example : tests check_7cec47f9997d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十三条（节选）　公园设计应当坚持以人为本、尊重科学、顺应自然、低碳环保的理念，体现地方特色，以植物造景为主，发展乡土植物、适生植物、彩叶植物，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d3134a3c0314_13 : Rule :=
  ⟨"公园设计", "本分句依上下文确定的适用主体", "", "坚持以人为本、尊重科学、顺应自然、低碳环保的理念，体现地方特色，以植物造景为主，发展乡土植物、适生植物、彩叶植物", .duty⟩
theorem rule_d3134a3c0314_13 (e : Evidence) :
    review check_d3134a3c0314_13 e = outcome check_d3134a3c0314_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3134a3c0314_13.context = .yes ∧ e.party check_d3134a3c0314_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3134a3c0314_13.action = .yes ∧ qualification check_d3134a3c0314_13 e = .yes :=
  review_iff check_d3134a3c0314_13 e
example : tests check_d3134a3c0314_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第二十三条（节选）　公园地下空间的开发利用，应当以公共停车场等公益性服务设施建设为主，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d3134a3c0314_23 : Rule :=
  ⟨"公园地下空间的开发利用，", "本分句依上下文确定的适用主体", "", "以公共停车场等公益性服务设施建设为主", .duty⟩
theorem rule_d3134a3c0314_23 (e : Evidence) :
    review check_d3134a3c0314_23 e = outcome check_d3134a3c0314_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3134a3c0314_23.context = .yes ∧ e.party check_d3134a3c0314_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3134a3c0314_23.action = .yes ∧ qualification check_d3134a3c0314_23 e = .yes :=
  review_iff check_d3134a3c0314_23 e
example : tests check_d3134a3c0314_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第四十条（节选）　公安机关交通管理部门查处违法停车行为，应当坚持教育与处罚相结合的原则，推行人性化执法。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_59751a7ced43_40 : Rule :=
  ⟨"公安机关交通管理部门查处违法停车行为，", "本分句依上下文确定的适用主体", "", "坚持教育与处罚相结合的原则，推行人性化执法", .duty⟩
theorem rule_59751a7ced43_40 (e : Evidence) :
    review check_59751a7ced43_40 e = outcome check_59751a7ced43_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_59751a7ced43_40.context = .yes ∧ e.party check_59751a7ced43_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59751a7ced43_40.action = .yes ∧ qualification check_59751a7ced43_40 e = .yes :=
  review_iff check_59751a7ced43_40 e
example : tests check_59751a7ced43_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
