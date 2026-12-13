import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第二条（节选）　本市城市规划区内的供热、用热以及相关的规划、设计、建设、管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_972a537b5bc5_2 : Rule :=
  ⟨.area, "本市城市规划区内的", "供热、用热以及相关的规划、设计、建设、管理活动"⟩
theorem rule_972a537b5bc5_2 (e : Evidence) :
    route check_972a537b5bc5_2 e = .matches ↔ e.sameVersion = true ∧ gate check_972a537b5bc5_2 e = .yes ∧
      e.matter check_972a537b5bc5_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_972a537b5bc5_2 e
example : tests check_972a537b5bc5_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第二条（节选）　本市城市规划区内城市绿化的规划、建设、保护和管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_5b060620975d_2 : Rule :=
  ⟨.area, "本市城市规划区内", "城市绿化的规划、建设、保护和管理等活动"⟩
theorem rule_5b060620975d_2 (e : Evidence) :
    route check_5b060620975d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5b060620975d_2 e = .yes ∧
      e.matter check_5b060620975d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5b060620975d_2 e
example : tests check_5b060620975d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第二条（节选）　本行政区域内设置户外广告及其相关管理活动适用本规定。
地域边界与适用事项比对
-/
def check_bb825c5980f3_2 : Rule :=
  ⟨.area, "本行政区域内", "设置户外广告及其相关管理活动"⟩
theorem rule_bb825c5980f3_2 (e : Evidence) :
    route check_bb825c5980f3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bb825c5980f3_2 e = .yes ∧
      e.matter check_bb825c5980f3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bb825c5980f3_2 e
example : tests check_bb825c5980f3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第二条（节选）　在本行政区域内从事水泥、水泥制品和预拌混凝土（包括预拌砂浆，下同）的生产、经营、运输、使用和相关的监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_7eb7bb3d4109_2 : Rule :=
  ⟨.area, "在本行政区域内", "从事水泥、水泥制品和预拌混凝土（包括预拌砂浆，下同）的生产、经营、运输、使用和相关的监督管理活动"⟩
theorem rule_7eb7bb3d4109_2 (e : Evidence) :
    route check_7eb7bb3d4109_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7eb7bb3d4109_2 e = .yes ∧
      e.matter check_7eb7bb3d4109_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7eb7bb3d4109_2 e
example : tests check_7eb7bb3d4109_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
