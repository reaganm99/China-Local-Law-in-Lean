import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第二条（节选）　自治州行政区域内的乡村清洁，适用本条例。
地域边界与适用事项比对
-/
def check_9c91266d1792_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "乡村清洁"⟩
theorem rule_9c91266d1792_2 (e : Evidence) :
    route check_9c91266d1792_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9c91266d1792_2 e = .yes ∧
      e.matter check_9c91266d1792_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9c91266d1792_2 e
example : tests check_9c91266d1792_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第二条（节选）　自治州行政区域内列入古树名木保护名录的古树名木的保护管理，适用本条例。
地域边界与适用事项比对
-/
def check_20a2868f4a04_2 : Rule :=
  ⟨.area, "自治州行政区域内", "列入古树名木保护名录的古树名木的保护管理"⟩
theorem rule_20a2868f4a04_2 (e : Evidence) :
    route check_20a2868f4a04_2 e = .matches ↔ e.sameVersion = true ∧ gate check_20a2868f4a04_2 e = .yes ∧
      e.matter check_20a2868f4a04_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_20a2868f4a04_2 e
example : tests check_20a2868f4a04_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
