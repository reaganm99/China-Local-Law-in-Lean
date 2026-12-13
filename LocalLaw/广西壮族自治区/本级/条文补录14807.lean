import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第六条（节选）　县级以上人民政府林业、城市绿化主管部门（以下简称古树名木主管部门）按照职责分工负责本行政区域内古树名木保护管理工作。
授权范围和办理记录
-/
def check_84cb87b14cc1_6 : Rule :=
  ⟨"县级以上人民政府林业、城市绿化主管部门（以下简称古树名木主管部门）", .authorization, "按照职责分工", "负责本行政区域内古树名木保护管理工作"⟩
theorem rule_84cb87b14cc1_6 (e : Evidence) :
    review check_84cb87b14cc1_6 e = .recorded ↔ e.scope check_84cb87b14cc1_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84cb87b14cc1_6 e = .yes ∧ e.record check_84cb87b14cc1_6.action = .yes ∧
      e.follows check_84cb87b14cc1_6.basis check_84cb87b14cc1_6.action = .yes :=
  recorded_iff check_84cb87b14cc1_6 e
example : tests check_84cb87b14cc1_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十条（节选）　鼓励有条件的县（市、区）根据需要建立未成年人观察保护教育基地。
所据情况和办理记录
-/
def check_7fb4ee274020_40 : Rule :=
  ⟨"鼓励有条件的县（市、区）", .circumstance, "根据需要", "建立未成年人观察保护教育基地"⟩
theorem rule_7fb4ee274020_40 (e : Evidence) :
    review check_7fb4ee274020_40 e = .recorded ↔ e.scope check_7fb4ee274020_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7fb4ee274020_40 e = .yes ∧ e.record check_7fb4ee274020_40.action = .yes ∧
      e.follows check_7fb4ee274020_40.basis check_7fb4ee274020_40.action = .yes :=
  recorded_iff check_7fb4ee274020_40 e
example : tests check_7fb4ee274020_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
