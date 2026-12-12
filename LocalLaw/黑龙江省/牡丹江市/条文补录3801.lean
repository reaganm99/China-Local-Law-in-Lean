import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第三条（节选）　城市绿化应当坚持生态优先、科学规划、因地制宜、建管并重、公众参与、社会监督的原则。
原则适用核对
-/
def check_cbc12a4c2d66_3 : Rule := ⟨"城市绿化", none, .principle, "生态优先、科学规划、因地制宜、建管并重、公众参与、社会监督的原则",
    "生态优先、科学规划、因地制宜、建管并重、公众参与、社会监督的原则", [], none⟩
theorem rule_cbc12a4c2d66_3 (e : Evidence) :
    review check_cbc12a4c2d66_3 e = .unmet ↔ gap check_cbc12a4c2d66_3 e :=
  gap_iff check_cbc12a4c2d66_3 e
example : tests check_cbc12a4c2d66_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第四条（节选）　红色文化遗存的保护利用，应当坚持保护为主、合理利用、科学规划、加强管理的原则。
原则适用核对
-/
def check_a2f0d393d55a_4 : Rule := ⟨"红色文化遗存的保护利用，", none, .principle, "保护为主、合理利用、科学规划、加强管理的原则",
    "保护为主、合理利用、科学规划、加强管理的原则", [], none⟩
theorem rule_a2f0d393d55a_4 (e : Evidence) :
    review check_a2f0d393d55a_4 e = .unmet ↔ gap check_a2f0d393d55a_4 e :=
  gap_iff check_a2f0d393d55a_4 e
example : tests check_a2f0d393d55a_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
