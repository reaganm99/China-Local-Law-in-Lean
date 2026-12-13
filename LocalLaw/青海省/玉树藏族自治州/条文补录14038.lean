import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二条（节选）　本行政区域内的水资源保护及其监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_5548bee23828_2 : Rule :=
  ⟨.area, "本行政区域内的", "水资源保护及其监督管理等活动"⟩
theorem rule_5548bee23828_2 (e : Evidence) :
    route check_5548bee23828_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5548bee23828_2 e = .yes ∧
      e.matter check_5548bee23828_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5548bee23828_2 e
example : tests check_5548bee23828_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第二条（节选）　本州行政区域内石刻文化的保护、传承、研究、利用和管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_1d3a9db63382_2 : Rule :=
  ⟨.area, "本州行政区域内", "石刻文化的保护、传承、研究、利用和管理活动"⟩
theorem rule_1d3a9db63382_2 (e : Evidence) :
    route check_1d3a9db63382_2 e = .matches ↔ e.sameVersion = true ∧ gate check_1d3a9db63382_2 e = .yes ∧
      e.matter check_1d3a9db63382_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_1d3a9db63382_2 e
example : tests check_1d3a9db63382_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
