import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第四十条（节选）　周口市城乡一体化示范区、周口市经济开发区、周口市港口物流产业集聚区管委会依照本条例关于县（市、区）人民政府的规定，负责本辖区的文明行为促进工作。
明示办理依据和办理记录
-/
def check_eb4b1286092b_40 : Rule :=
  ⟨"周口市城乡一体化示范区、周口市经济开发区、周口市港口物流产业集聚区管委会", .standard, "依照本条例关于县（市、区）人民政府的规定", "负责本辖区的文明行为促进工作"⟩
theorem rule_eb4b1286092b_40 (e : Evidence) :
    review check_eb4b1286092b_40 e = .recorded ↔ e.scope check_eb4b1286092b_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb4b1286092b_40 e = .yes ∧ e.record check_eb4b1286092b_40.action = .yes ∧
      e.follows check_eb4b1286092b_40.basis check_eb4b1286092b_40.action = .yes :=
  recorded_iff check_eb4b1286092b_40 e
example : tests check_eb4b1286092b_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第二十条（节选）　市人民政府根据依法批准的流域水生态环境保护规划和实际需要，组织编制本行政区域贾鲁河水生态环境保护规划，并向社会公布。
所据情况和办理记录
-/
def check_d6b620e80e3c_20 : Rule :=
  ⟨"市人民政府", .circumstance, "根据依法批准的流域水生态环境保护规划和实际需要", "组织编制本行政区域贾鲁河水生态环境保护规划，并向社会公布"⟩
theorem rule_d6b620e80e3c_20 (e : Evidence) :
    review check_d6b620e80e3c_20 e = .recorded ↔ e.scope check_d6b620e80e3c_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d6b620e80e3c_20 e = .yes ∧ e.record check_d6b620e80e3c_20.action = .yes ∧
      e.follows check_d6b620e80e3c_20.basis check_d6b620e80e3c_20.action = .yes :=
  recorded_iff check_d6b620e80e3c_20 e
example : tests check_d6b620e80e3c_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
