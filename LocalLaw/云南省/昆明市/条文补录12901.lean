import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规及相关活动，适用本条例。
机关边界与适用事项比对
-/
def check_ad2f08168a05_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改和废止地方性法规及相关活动"⟩
theorem rule_ad2f08168a05_2 (e : Evidence) :
    route check_ad2f08168a05_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ad2f08168a05_2 e = .yes ∧
      e.matter check_ad2f08168a05_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ad2f08168a05_2 e
example : tests check_ad2f08168a05_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第二条（节选）　本市行政区域内的爱国卫生工作适用本条例。
地域边界与适用事项比对
-/
def check_52a38d29d67c_2 : Rule :=
  ⟨.area, "本市行政区域内的", "爱国卫生工作"⟩
theorem rule_52a38d29d67c_2 (e : Evidence) :
    route check_52a38d29d67c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_52a38d29d67c_2 e = .yes ∧
      e.matter check_52a38d29d67c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_52a38d29d67c_2 e
example : tests check_52a38d29d67c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
