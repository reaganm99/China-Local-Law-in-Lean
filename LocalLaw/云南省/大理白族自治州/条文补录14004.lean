import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第九条（节选）　自治州、县（市）人民政府发展和改革、教育、财政、国土资源、环境保护、住房和城乡建设、交通运输、水务、农业、林业、卫生计生等有关行政主管部门按照职责和分工做好乡村清洁工作。
授权范围和办理记录
-/
def check_aa0fa60bb8b3_9 : Rule :=
  ⟨"自治州、县（市）人民政府发展和改革、教育、财政、国土资源、环境保护、住房和城乡建设、交通运输、水务、农业、林业、卫生计生等有关行政主管部门", .authorization, "按照职责和分工", "做好乡村清洁工作"⟩
theorem rule_aa0fa60bb8b3_9 (e : Evidence) :
    review check_aa0fa60bb8b3_9 e = .recorded ↔ e.scope check_aa0fa60bb8b3_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_aa0fa60bb8b3_9 e = .yes ∧ e.record check_aa0fa60bb8b3_9.action = .yes ∧
      e.follows check_aa0fa60bb8b3_9.basis check_aa0fa60bb8b3_9.action = .yes :=
  recorded_iff check_aa0fa60bb8b3_9 e
example : tests check_aa0fa60bb8b3_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
