import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第三条（节选）　文明行为促进活动应当遵循党委领导、政府实施、社会共治、倡导为主、奖惩结合的原则。
原则适用核对
-/
def check_1a007cf594d0_3 : Rule := ⟨"文明行为促进活动", none, .principle, "党委领导、政府实施、社会共治、倡导为主、奖惩结合的原则",
    "党委领导、政府实施、社会共治、倡导为主、奖惩结合的原则", [], none⟩
theorem rule_1a007cf594d0_3 (e : Evidence) :
    review check_1a007cf594d0_3 e = .unmet ↔ gap check_1a007cf594d0_3 e :=
  gap_iff check_1a007cf594d0_3 e
example : tests check_1a007cf594d0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_25e421d70eb8_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_25e421d70eb8_2 (e : Evidence) :
    review check_25e421d70eb8_2 e = .unmet ↔ gap check_25e421d70eb8_2 e :=
  gap_iff check_25e421d70eb8_2 e
example : tests check_25e421d70eb8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第四条（节选）　陶瓷文化传承创新工作应当坚持政府主导、社会参与、有效保护、合理利用、开放包容、创新发展的原则。
原则适用核对
-/
def check_1b8a3df69929_4 : Rule := ⟨"陶瓷文化传承创新工作", none, .principle, "政府主导、社会参与、有效保护、合理利用、开放包容、创新发展的原则",
    "政府主导、社会参与、有效保护、合理利用、开放包容、创新发展的原则", [], none⟩
theorem rule_1b8a3df69929_4 (e : Evidence) :
    review check_1b8a3df69929_4 e = .unmet ↔ gap check_1b8a3df69929_4 e :=
  gap_iff check_1b8a3df69929_4 e
example : tests check_1b8a3df69929_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
