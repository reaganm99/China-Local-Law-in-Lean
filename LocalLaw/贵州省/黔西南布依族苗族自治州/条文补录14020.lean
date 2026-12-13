import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第二条（节选）　本条例适用于自治州行政区域内反餐饮浪费的宣传教育、监督管理等活动。
地域边界与适用事项比对
-/
def check_5ecfb808a05d_2 : Rule :=
  ⟨.area, "自治州行政区域内", "反餐饮浪费的宣传教育、监督管理等活动"⟩
theorem rule_5ecfb808a05d_2 (e : Evidence) :
    route check_5ecfb808a05d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5ecfb808a05d_2 e = .yes ∧
      e.matter check_5ecfb808a05d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5ecfb808a05d_2 e
example : tests check_5ecfb808a05d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第二条（节选）　在自治州行政区域内进行古茶树资源保护、管理、研究、开发利用等活动，适用本条例。
地域边界与适用事项比对
-/
def check_6ef9ae6f3ce0_2 : Rule :=
  ⟨.area, "在自治州行政区域内", "进行古茶树资源保护、管理、研究、开发利用等活动"⟩
theorem rule_6ef9ae6f3ce0_2 (e : Evidence) :
    route check_6ef9ae6f3ce0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_6ef9ae6f3ce0_2 e = .yes ∧
      e.matter check_6ef9ae6f3ce0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_6ef9ae6f3ce0_2 e
example : tests check_6ef9ae6f3ce0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
