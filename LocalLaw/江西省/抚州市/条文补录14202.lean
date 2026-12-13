import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第二条（节选）　本市行政区域内的养犬行为以及相关管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_ed088fda0b03_2 : Rule :=
  ⟨.area, "本市行政区域内的", "养犬行为以及相关管理活动"⟩
theorem rule_ed088fda0b03_2 (e : Evidence) :
    route check_ed088fda0b03_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ed088fda0b03_2 e = .yes ∧
      e.matter check_ed088fda0b03_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ed088fda0b03_2 e
example : tests check_ed088fda0b03_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止地方性法规，以及立法相关活动，适用本条例。
机关边界与适用事项比对
-/
def check_69034bfeb53f_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改、废止地方性法规，以及立法相关活动"⟩
theorem rule_69034bfeb53f_2 (e : Evidence) :
    route check_69034bfeb53f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_69034bfeb53f_2 e = .yes ∧
      e.matter check_69034bfeb53f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_69034bfeb53f_2 e
example : tests check_69034bfeb53f_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
