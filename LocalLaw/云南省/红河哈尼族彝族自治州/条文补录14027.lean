import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二条（节选）　自治州行政区域内留守儿童的关爱保护适用本条例。
地域边界与适用事项比对
-/
def check_641f3b59ba48_2 : Rule :=
  ⟨.area, "自治州行政区域内", "留守儿童的关爱保护"⟩
theorem rule_641f3b59ba48_2 (e : Evidence) :
    route check_641f3b59ba48_2 e = .matches ↔ e.sameVersion = true ∧ gate check_641f3b59ba48_2 e = .yes ∧
      e.matter check_641f3b59ba48_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_641f3b59ba48_2 e
example : tests check_641f3b59ba48_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二条（节选）　市城市规划区内的城市管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_e574ee3bd24c_2 : Rule :=
  ⟨.area, "市城市规划区内的", "城市管理活动"⟩
theorem rule_e574ee3bd24c_2 (e : Evidence) :
    route check_e574ee3bd24c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e574ee3bd24c_2 e = .yes ∧
      e.matter check_e574ee3bd24c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e574ee3bd24c_2 e
example : tests check_e574ee3bd24c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第三条（节选）　本州行政区域内国家级、省级、州级、县（市）级非遗代表性传承人的保护，适用本条例。
地域边界与适用事项比对
-/
def check_9cd403870e4a_3 : Rule :=
  ⟨.area, "本州行政区域内", "国家级、省级、州级、县（市）级非遗代表性传承人的保护"⟩
theorem rule_9cd403870e4a_3 (e : Evidence) :
    route check_9cd403870e4a_3 e = .matches ↔ e.sameVersion = true ∧ gate check_9cd403870e4a_3 e = .yes ∧
      e.matter check_9cd403870e4a_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9cd403870e4a_3 e
example : tests check_9cd403870e4a_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
