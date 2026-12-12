import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第三条（节选）　城市绿化应当遵循生态优先、因地制宜、科学规划、建管并重、政府主导、全民参与的原则。
原则适用核对
-/
def check_76c62f684cd1_3 : Rule := ⟨"城市绿化", none, .principle, "生态优先、因地制宜、科学规划、建管并重、政府主导、全民参与的原则",
    "生态优先、因地制宜、科学规划、建管并重、政府主导、全民参与的原则", [], none⟩
theorem rule_76c62f684cd1_3 (e : Evidence) :
    review check_76c62f684cd1_3 e = .unmet ↔ gap check_76c62f684cd1_3 e :=
  gap_iff check_76c62f684cd1_3 e
example : tests check_76c62f684cd1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第三条（节选）　居家养老服务应当遵循政府主导、家庭尽责、社会参与、适度普惠、就近便利的原则。
原则适用核对
-/
def check_1c4d12b4644d_3 : Rule := ⟨"居家养老服务", none, .principle, "政府主导、家庭尽责、社会参与、适度普惠、就近便利的原则",
    "政府主导、家庭尽责、社会参与、适度普惠、就近便利的原则", [], none⟩
theorem rule_1c4d12b4644d_3 (e : Evidence) :
    review check_1c4d12b4644d_3 e = .unmet ↔ gap check_1c4d12b4644d_3 e :=
  gap_iff check_1c4d12b4644d_3 e
example : tests check_1c4d12b4644d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第三条（节选）　海绵城市建设应当遵循政府主导、规划引领、生态为本、因地制宜、统筹推进、社会参与的原则。
原则适用核对
-/
def check_bc4afa78558e_3 : Rule := ⟨"海绵城市建设", none, .principle, "政府主导、规划引领、生态为本、因地制宜、统筹推进、社会参与的原则",
    "政府主导、规划引领、生态为本、因地制宜、统筹推进、社会参与的原则", [], none⟩
theorem rule_bc4afa78558e_3 (e : Evidence) :
    review check_bc4afa78558e_3 e = .unmet ↔ gap check_bc4afa78558e_3 e :=
  gap_iff check_bc4afa78558e_3 e
example : tests check_bc4afa78558e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
