import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十条（节选）　县级以上地方各级人民代表大会常务委员会和乡级人民代表大会主席、副主席根据主席团的安排，组织本级人民代表大会代表开展闭会期间的活动。
明示办理依据和办理记录
-/
def check_b2b4f1052571_20 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会和乡级人民代表大会主席、副主席", .standard, "根据主席团的安排", "组织本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_b2b4f1052571_20 (e : Evidence) :
    review check_b2b4f1052571_20 e = .recorded ↔ e.scope check_b2b4f1052571_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b2b4f1052571_20 e = .yes ∧ e.record check_b2b4f1052571_20.action = .yes ∧
      e.follows check_b2b4f1052571_20.basis check_b2b4f1052571_20.action = .yes :=
  recorded_iff check_b2b4f1052571_20 e
example : tests check_b2b4f1052571_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
