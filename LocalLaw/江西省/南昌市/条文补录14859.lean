import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第三条（节选）　本市城市规划区内水土流失的预防、治理和监督，适用本条例。
地域边界与适用事项比对
-/
def check_57e9a59c4355_3 : Rule :=
  ⟨.area, "本市城市规划区内", "水土流失的预防、治理和监督"⟩
theorem rule_57e9a59c4355_3 (e : Evidence) :
    route check_57e9a59c4355_3 e = .matches ↔ e.sameVersion = true ∧ gate check_57e9a59c4355_3 e = .yes ∧
      e.matter check_57e9a59c4355_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_57e9a59c4355_3 e
example : tests check_57e9a59c4355_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二条（节选）　本条例适用于本市行政区域内的殡葬活动及其管理。
地域边界与适用事项比对
-/
def check_0929beb286f5_2 : Rule :=
  ⟨.area, "本市行政区域内的", "殡葬活动及其管理"⟩
theorem rule_0929beb286f5_2 (e : Evidence) :
    route check_0929beb286f5_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0929beb286f5_2 e = .yes ∧
      e.matter check_0929beb286f5_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0929beb286f5_2 e
example : tests check_0929beb286f5_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二条（节选）　本条例适用于本市行政区域内个人见义勇为行为的奖励和保护。
地域边界与适用事项比对
-/
def check_9d688e19a9fb_2 : Rule :=
  ⟨.area, "本市行政区域内", "个人见义勇为行为的奖励和保护"⟩
theorem rule_9d688e19a9fb_2 (e : Evidence) :
    route check_9d688e19a9fb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9d688e19a9fb_2 e = .yes ∧
      e.matter check_9d688e19a9fb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9d688e19a9fb_2 e
example : tests check_9d688e19a9fb_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
