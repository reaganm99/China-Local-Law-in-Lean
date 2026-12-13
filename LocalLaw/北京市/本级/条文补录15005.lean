import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第二条（节选）　本市行政区域内单用途预付卡的发行、兑付及其监督管理等活动适用本条例。
地域边界与适用事项比对
-/
def check_490acade2619_2 : Rule :=
  ⟨.area, "本市行政区域内", "单用途预付卡的发行、兑付及其监督管理等活动"⟩
theorem rule_490acade2619_2 (e : Evidence) :
    route check_490acade2619_2 e = .matches ↔ e.sameVersion = true ∧ gate check_490acade2619_2 e = .yes ∧
      e.matter check_490acade2619_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_490acade2619_2 e
example : tests check_490acade2619_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二条（节选）　本条例适用于本市行政区域内湿地的规划和建设、管理和利用、监督检查及其他湿地保护活动。
地域边界与适用事项比对
-/
def check_89753a224609_2 : Rule :=
  ⟨.area, "本市行政区域内", "湿地的规划和建设、管理和利用、监督检查及其他湿地保护活动"⟩
theorem rule_89753a224609_2 (e : Evidence) :
    route check_89753a224609_2 e = .matches ↔ e.sameVersion = true ∧ gate check_89753a224609_2 e = .yes ∧
      e.matter check_89753a224609_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_89753a224609_2 e
example : tests check_89753a224609_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
