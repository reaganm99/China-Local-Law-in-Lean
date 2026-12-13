import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第二条（节选）　本省行政区域内的法律援助工作及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_5b0efa5aada2_2 : Rule :=
  ⟨.area, "本省行政区域内的", "法律援助工作及其监督管理"⟩
theorem rule_5b0efa5aada2_2 (e : Evidence) :
    route check_5b0efa5aada2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5b0efa5aada2_2 e = .yes ∧
      e.matter check_5b0efa5aada2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5b0efa5aada2_2 e
example : tests check_5b0efa5aada2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二条（节选）　本条例适用于本省县级以上人民代表大会及其常务委员会对预算、预算调整、决算的审查和批准以及预算执行的监督。
机关边界与适用事项比对
-/
def check_b4b156ea0d40_2 : Rule :=
  ⟨.actor, "本省县级以上人民代表大会及其常务委员会", "对预算、预算调整、决算的审查和批准以及预算执行的监督"⟩
theorem rule_b4b156ea0d40_2 (e : Evidence) :
    route check_b4b156ea0d40_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b4b156ea0d40_2 e = .yes ∧
      e.matter check_b4b156ea0d40_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b4b156ea0d40_2 e
example : tests check_b4b156ea0d40_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
