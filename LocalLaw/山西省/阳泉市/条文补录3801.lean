import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第三条（节选）　文明行为促进工作应当遵循法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则。
原则适用核对
-/
def check_4a9ba984cbda_3 : Rule := ⟨"文明行为促进工作", none, .principle, "法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则",
    "法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则", [], none⟩
theorem rule_4a9ba984cbda_3 (e : Evidence) :
    review check_4a9ba984cbda_3 e = .unmet ↔ gap check_4a9ba984cbda_3 e :=
  gap_iff check_4a9ba984cbda_3 e
example : tests check_4a9ba984cbda_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通安全活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_aaa2613985c0_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通安全活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_aaa2613985c0_2 (e : Evidence) :
    review check_aaa2613985c0_2 e = .unmet ↔ gap check_aaa2613985c0_2 e :=
  gap_iff check_aaa2613985c0_2 e
example : tests check_aaa2613985c0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第三条（节选）　黑热病防治工作应当坚持政府主导、部门协同、属地管理、全民参与、预防为主、防治结合的原则。
原则适用核对
-/
def check_1ee0c16b754a_3 : Rule := ⟨"黑热病防治工作", none, .principle, "政府主导、部门协同、属地管理、全民参与、预防为主、防治结合的原则",
    "政府主导、部门协同、属地管理、全民参与、预防为主、防治结合的原则", [], none⟩
theorem rule_1ee0c16b754a_3 (e : Evidence) :
    review check_1ee0c16b754a_3 e = .unmet ↔ gap check_1ee0c16b754a_3 e :=
  gap_iff check_1ee0c16b754a_3 e
example : tests check_1ee0c16b754a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
