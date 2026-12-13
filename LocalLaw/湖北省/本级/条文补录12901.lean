import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第二条（节选）　本条例适用于本省各级人民代表大会常务委员会开展规范性文件备案审查工作。
机关边界与适用事项比对
-/
def check_062169a98956_2 : Rule :=
  ⟨.actor, "本省各级人民代表大会常务委员会", "开展规范性文件备案审查工作"⟩
theorem rule_062169a98956_2 (e : Evidence) :
    route check_062169a98956_2 e = .matches ↔ e.sameVersion = true ∧ gate check_062169a98956_2 e = .yes ∧
      e.matter check_062169a98956_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_062169a98956_2 e
example : tests check_062169a98956_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第二条（节选）　本省行政区域内设区的市（自治州）、县（市、区）人民政府所在地的城区的市容环境卫生管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_9cd7a1ce2d4c_2 : Rule :=
  ⟨.area, "本省行政区域内", "设区的市（自治州）、县（市、区）人民政府所在地的城区的市容环境卫生管理活动"⟩
theorem rule_9cd7a1ce2d4c_2 (e : Evidence) :
    route check_9cd7a1ce2d4c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9cd7a1ce2d4c_2 e = .yes ∧
      e.matter check_9cd7a1ce2d4c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9cd7a1ce2d4c_2 e
example : tests check_9cd7a1ce2d4c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
