import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第十条（节选）　按照建设花园海岛的目标制定绿化规划，推进养马岛美丽宜居。
明示办理依据和办理记录
-/
def check_9f80de44b6b3_10 : Rule :=
  ⟨"", .standard, "按照建设花园海岛的目标制定绿化规划", "推进养马岛美丽宜居"⟩
theorem rule_9f80de44b6b3_10 (e : Evidence) :
    review check_9f80de44b6b3_10 e = .recorded ↔ e.scope check_9f80de44b6b3_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9f80de44b6b3_10 e = .yes ∧ e.record check_9f80de44b6b3_10.action = .yes ∧
      e.follows check_9f80de44b6b3_10.basis check_9f80de44b6b3_10.action = .yes :=
  recorded_iff check_9f80de44b6b3_10 e
example : tests check_9f80de44b6b3_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第三十三条（节选）　市、区（市）人民政府根据国土空间规划和海上交通安全需要，组织自然资源和规划、海洋发展和渔业、交通运输、城市管理、文化和旅游、海事等有关部门和机构，划定海上休闲活动区域，建设海上休闲活动船舶停泊点，并向社会公布。
所据情况和办理记录
-/
def check_f8f28f0c95a6_33 : Rule :=
  ⟨"市、区（市）人民政府", .circumstance, "根据国土空间规划和海上交通安全需要", "组织自然资源和规划、海洋发展和渔业、交通运输、城市管理、文化和旅游、海事等有关部门和机构，划定海上休闲活动区域，建设海上休闲活动船舶停泊点，并向社会公布"⟩
theorem rule_f8f28f0c95a6_33 (e : Evidence) :
    review check_f8f28f0c95a6_33 e = .recorded ↔ e.scope check_f8f28f0c95a6_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f8f28f0c95a6_33 e = .yes ∧ e.record check_f8f28f0c95a6_33.action = .yes ∧
      e.follows check_f8f28f0c95a6_33.basis check_f8f28f0c95a6_33.action = .yes :=
  recorded_iff check_f8f28f0c95a6_33 e
example : tests check_f8f28f0c95a6_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
