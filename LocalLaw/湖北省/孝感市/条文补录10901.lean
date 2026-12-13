import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第八条（节选）　各类开发区和城市新区由城市管理主管部门设立派出机构，按照规定权限负责辖区内的城市综合管理工作。
授权范围和办理记录
-/
def check_43dd72750018_8 : Rule :=
  ⟨"各类开发区和城市新区由城市管理主管部门设立派出机构，", .authorization, "按照规定权限", "负责辖区内的城市综合管理工作"⟩
theorem rule_43dd72750018_8 (e : Evidence) :
    review check_43dd72750018_8 e = .recorded ↔ e.scope check_43dd72750018_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_43dd72750018_8 e = .yes ∧ e.record check_43dd72750018_8.action = .yes ∧
      e.follows check_43dd72750018_8.basis check_43dd72750018_8.action = .yes :=
  recorded_iff check_43dd72750018_8 e
example : tests check_43dd72750018_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
