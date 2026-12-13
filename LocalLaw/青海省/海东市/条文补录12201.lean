import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进移风易俗工作，树立文明社会风尚，减轻群众负担，提升精神文明建设水平，根据有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_80f7b6d93112_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "促进移风易俗工作", "树立文明社会风尚", "减轻群众负担", "提升精神文明建设水平"], some "根据有关法律法规", some "结合本市实际"⟩
theorem rule_80f7b6d93112_1 (e : Review) :
    linked check_80f7b6d93112_1 e = true ↔ e.sameVersion = true ∧ check_80f7b6d93112_1.goals ≠ [] ∧
      (∀ g ∈ check_80f7b6d93112_1.goals, e.supported g = true) ∧
      (∀ s, check_80f7b6d93112_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_80f7b6d93112_1.background = some s → e.identified s = true) :=
  linked_iff check_80f7b6d93112_1 e
set_option maxRecDepth 4096 in
example : tests check_80f7b6d93112_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第一条（节选）　为了加强海东高原特色农作物种质资源（以下简称农作物种质资源）的保护和利用，推广地方农作物优异品种，保障粮食安全和重要农产品有效供给，推进乡村振兴，根据《中华人民共和国农业法》、《中华人民共和国种子法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_edde271e7cee_1 : Rule :=
  ⟨["加强海东高原特色农作物种质资源（以下简称农作物种质资源）的保护和利用", "推广地方农作物优异品种", "保障粮食安全和重要农产品有效供给", "推进乡村振兴"], some "根据《中华人民共和国农业法》、《中华人民共和国种子法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_edde271e7cee_1 (e : Review) :
    linked check_edde271e7cee_1 e = true ↔ e.sameVersion = true ∧ check_edde271e7cee_1.goals ≠ [] ∧
      (∀ g ∈ check_edde271e7cee_1.goals, e.supported g = true) ∧
      (∀ s, check_edde271e7cee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_edde271e7cee_1.background = some s → e.identified s = true) :=
  linked_iff check_edde271e7cee_1 e
set_option maxRecDepth 4096 in
example : tests check_edde271e7cee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
