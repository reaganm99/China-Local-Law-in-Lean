import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二条（节选）　自治州行政区域内民宿的开办、经营、管理、促进等活动，适用本条例。
地域边界与适用事项比对
-/
def check_49f3d306932f_2 : Rule :=
  ⟨.area, "自治州行政区域内", "民宿的开办、经营、管理、促进等活动"⟩
theorem rule_49f3d306932f_2 (e : Evidence) :
    route check_49f3d306932f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_49f3d306932f_2 e = .yes ∧
      e.matter check_49f3d306932f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_49f3d306932f_2 e
example : tests check_49f3d306932f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二条（节选）　自治州行政区域内非物质文化遗产的调查、保存、认定、传承、传播、发展和利用等保护活动，适用本条例。
地域边界与适用事项比对
-/
def check_c2540e3171f2_2 : Rule :=
  ⟨.area, "自治州行政区域内", "非物质文化遗产的调查、保存、认定、传承、传播、发展和利用等保护活动"⟩
theorem rule_c2540e3171f2_2 (e : Evidence) :
    route check_c2540e3171f2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_c2540e3171f2_2 e = .yes ∧
      e.matter check_c2540e3171f2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c2540e3171f2_2 e
example : tests check_c2540e3171f2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
