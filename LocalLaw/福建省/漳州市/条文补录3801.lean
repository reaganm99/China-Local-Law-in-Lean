import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第三条（节选）　农用地土壤污染防治应当坚持预防为主、防治结合、分类管理、风险管控、政府主导、公众参与的原则。
原则适用核对
-/
def check_14f6752e9731_3 : Rule := ⟨"农用地土壤污染防治", none, .principle, "预防为主、防治结合、分类管理、风险管控、政府主导、公众参与的原则",
    "预防为主、防治结合、分类管理、风险管控、政府主导、公众参与的原则", [], none⟩
theorem rule_14f6752e9731_3 (e : Evidence) :
    review check_14f6752e9731_3 e = .unmet ↔ gap check_14f6752e9731_3 e :=
  gap_iff check_14f6752e9731_3 e
example : tests check_14f6752e9731_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第三条（节选）　海域养殖污染防治应当坚持科学规划、预防为主、防治结合、系统治理、损害担责的原则。
原则适用核对
-/
def check_d9b4be4ef8e4_3 : Rule := ⟨"海域养殖污染防治", none, .principle, "科学规划、预防为主、防治结合、系统治理、损害担责的原则",
    "科学规划、预防为主、防治结合、系统治理、损害担责的原则", [], none⟩
theorem rule_d9b4be4ef8e4_3 (e : Evidence) :
    review check_d9b4be4ef8e4_3 e = .unmet ↔ gap check_d9b4be4ef8e4_3 e :=
  gap_iff check_d9b4be4ef8e4_3 e
example : tests check_d9b4be4ef8e4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第四条（节选）　漳州水仙花保护管理应当坚持政府引导与社会参与相结合、产业发展与文化传承相结合、品质提升与品牌保护相结合的原则。
原则适用核对
-/
def check_711183634ab7_4 : Rule := ⟨"漳州水仙花保护管理", none, .principle, "政府引导与社会参与相结合、产业发展与文化传承相结合、品质提升与品牌保护相结合的原则",
    "政府引导与社会参与相结合、产业发展与文化传承相结合、品质提升与品牌保护相结合的原则", [], none⟩
theorem rule_711183634ab7_4 (e : Evidence) :
    review check_711183634ab7_4 e = .unmet ↔ gap check_711183634ab7_4 e :=
  gap_iff check_711183634ab7_4 e
example : tests check_711183634ab7_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
