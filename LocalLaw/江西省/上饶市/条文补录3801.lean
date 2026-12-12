import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第三条（节选）　历史建筑的保护应当遵循严格保护、科学管理、合理利用、社会参与的原则。
原则适用核对
-/
def check_1df13cb0f7ea_3 : Rule := ⟨"历史建筑的保护", none, .principle, "严格保护、科学管理、合理利用、社会参与的原则",
    "严格保护、科学管理、合理利用、社会参与的原则", [], none⟩
theorem rule_1df13cb0f7ea_3 (e : Evidence) :
    review check_1df13cb0f7ea_3 e = .unmet ↔ gap check_1df13cb0f7ea_3 e :=
  gap_iff check_1df13cb0f7ea_3 e
example : tests check_1df13cb0f7ea_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第十一条（节选）　机动车的消声器和喇叭应当符合国家规定。
符合要求核对
-/
def check_8a2ee72a6d2a_11 : Rule := ⟨"机动车的消声器和喇叭", none, .matchRule, "国家规定",
    "国家规定", [], none⟩
theorem rule_8a2ee72a6d2a_11 (e : Evidence) :
    review check_8a2ee72a6d2a_11 e = .unmet ↔ gap check_8a2ee72a6d2a_11 e :=
  gap_iff check_8a2ee72a6d2a_11 e
example : tests check_8a2ee72a6d2a_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_5d7f81370d13_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5d7f81370d13_2 (e : Evidence) :
    review check_5d7f81370d13_2 e = .unmet ↔ gap check_5d7f81370d13_2 e :=
  gap_iff check_5d7f81370d13_2 e
example : tests check_5d7f81370d13_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
