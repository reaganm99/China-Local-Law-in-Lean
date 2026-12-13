import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第二条（节选）　本省行政区域内非物质文化遗产的保护、保存工作适用本条例。
地域边界与适用事项比对
-/
def check_29e69fa4323d_2 : Rule :=
  ⟨.area, "本省行政区域内", "非物质文化遗产的保护、保存工作"⟩
theorem rule_29e69fa4323d_2 (e : Evidence) :
    route check_29e69fa4323d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_29e69fa4323d_2 e = .yes ∧
      e.matter check_29e69fa4323d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_29e69fa4323d_2 e
example : tests check_29e69fa4323d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第二条（节选）　本条例适用于本省县级以上人民代表大会及其常务委员会对预算、预算调整、决算的审查批准和预算执行的监督。
机关边界与适用事项比对
-/
def check_cf2a0aa1c7dd_2 : Rule :=
  ⟨.actor, "本省县级以上人民代表大会及其常务委员会", "对预算、预算调整、决算的审查批准和预算执行的监督"⟩
theorem rule_cf2a0aa1c7dd_2 (e : Evidence) :
    route check_cf2a0aa1c7dd_2 e = .matches ↔ e.sameVersion = true ∧ gate check_cf2a0aa1c7dd_2 e = .yes ∧
      e.matter check_cf2a0aa1c7dd_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_cf2a0aa1c7dd_2 e
example : tests check_cf2a0aa1c7dd_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
