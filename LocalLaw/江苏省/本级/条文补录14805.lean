import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第五条（节选）　市人民政府设立的风景区管理机构（以下简称管理机构），依据有关法律、法规和本条例的规定，负责风景区的保护、利用和统一管理工作。
明示办理依据和办理记录
-/
def check_e5b45b057b67_5 : Rule :=
  ⟨"市人民政府设立的风景区管理机构（以下简称管理机构），", .standard, "依据有关法律、法规和本条例的规定", "负责风景区的保护、利用和统一管理工作"⟩
theorem rule_e5b45b057b67_5 (e : Evidence) :
    review check_e5b45b057b67_5 e = .recorded ↔ e.scope check_e5b45b057b67_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e5b45b057b67_5 e = .yes ∧ e.record check_e5b45b057b67_5.action = .yes ∧
      e.follows check_e5b45b057b67_5.basis check_e5b45b057b67_5.action = .yes :=
  recorded_iff check_e5b45b057b67_5 e
example : tests check_e5b45b057b67_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第九条（节选）　县级以上地方人民政府根据非物质文化遗产保护工作需要，组织对本行政区域内的非物质文化遗产进行调查。
所据情况和办理记录
-/
def check_3790a84de09f_9 : Rule :=
  ⟨"县级以上地方人民政府", .circumstance, "根据非物质文化遗产保护工作需要", "组织对本行政区域内的非物质文化遗产进行调查"⟩
theorem rule_3790a84de09f_9 (e : Evidence) :
    review check_3790a84de09f_9 e = .recorded ↔ e.scope check_3790a84de09f_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3790a84de09f_9 e = .yes ∧ e.record check_3790a84de09f_9.action = .yes ∧
      e.follows check_3790a84de09f_9.basis check_3790a84de09f_9.action = .yes :=
  recorded_iff check_3790a84de09f_9 e
example : tests check_3790a84de09f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
