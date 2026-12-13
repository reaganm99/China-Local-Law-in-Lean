import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第四条（节选）　省电信管理机构依法委托的信息化主管部门等行政部门或者其他具有管理公共事务职能的组织（以下简称受委托组织），依照委托的范围和权限依法履行相关职责。
授权范围和办理记录
-/
def check_8c89f888c171_4 : Rule :=
  ⟨"省电信管理机构依法委托的信息化主管部门等行政部门或者其他具有管理公共事务职能的组织（以下简称受委托组织），", .authorization, "依照委托的范围和权限", "依法履行相关职责"⟩
theorem rule_8c89f888c171_4 (e : Evidence) :
    review check_8c89f888c171_4 e = .recorded ↔ e.scope check_8c89f888c171_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8c89f888c171_4 e = .yes ∧ e.record check_8c89f888c171_4.action = .yes ∧
      e.follows check_8c89f888c171_4.basis check_8c89f888c171_4.action = .yes :=
  recorded_iff check_8c89f888c171_4 e
example : tests check_8c89f888c171_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第五条（节选）　县级以上人民政府林业草原、农业农村主管部门（以下简称野生植物保护主管部门）主管本行政区域内野生植物的保护和监督管理工作，具体职责分工按照国家和省重点保护野生植物名录的规定执行。
明示办理依据和办理记录
-/
def check_e51433ff7a1e_5 : Rule :=
  ⟨"县级以上人民政府林业草原、农业农村主管部门（以下简称野生植物保护主管部门）主管本行政区域内野生植物的保护和监督管理工作，具体职责分工", .standard, "按照国家和省重点保护野生植物名录的规定", "执行"⟩
theorem rule_e51433ff7a1e_5 (e : Evidence) :
    review check_e51433ff7a1e_5 e = .recorded ↔ e.scope check_e51433ff7a1e_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e51433ff7a1e_5 e = .yes ∧ e.record check_e51433ff7a1e_5.action = .yes ∧
      e.follows check_e51433ff7a1e_5.basis check_e51433ff7a1e_5.action = .yes :=
  recorded_iff check_e51433ff7a1e_5 e
example : tests check_e51433ff7a1e_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
