import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第二条（节选）　本市行政区域内养犬、从事犬只经营以及相关监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_94ba3c592b64_2 : Rule :=
  ⟨.area, "本市行政区域内", "养犬、从事犬只经营以及相关监督管理活动"⟩
theorem rule_94ba3c592b64_2 (e : Evidence) :
    route check_94ba3c592b64_2 e = .matches ↔ e.sameVersion = true ∧ gate check_94ba3c592b64_2 e = .yes ∧
      e.matter check_94ba3c592b64_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_94ba3c592b64_2 e
example : tests check_94ba3c592b64_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第二条（节选）　本市行政区域内非物质文化遗产的保护、保存适用本条例。
地域边界与适用事项比对
-/
def check_004e049e1fa0_2 : Rule :=
  ⟨.area, "本市行政区域内", "非物质文化遗产的保护、保存"⟩
theorem rule_004e049e1fa0_2 (e : Evidence) :
    route check_004e049e1fa0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_004e049e1fa0_2 e = .yes ∧
      e.matter check_004e049e1fa0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_004e049e1fa0_2 e
example : tests check_004e049e1fa0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
