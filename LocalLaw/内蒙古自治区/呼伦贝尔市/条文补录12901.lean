import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，适用本条例。
机关边界与适用事项比对
-/
def check_84393de6381b_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改和废止地方性法规"⟩
theorem rule_84393de6381b_2 (e : Evidence) :
    route check_84393de6381b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_84393de6381b_2 e = .yes ∧
      e.matter check_84393de6381b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_84393de6381b_2 e
example : tests check_84393de6381b_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第二条（节选）　本条例适用于本市行政区域内的市辖区、不设区的市、旗所在地镇等实行城市管理的地区。
地域边界与适用事项比对
-/
def check_3802efd37c2e_2 : Rule :=
  ⟨.area, "本市行政区域内的", "市辖区、不设区的市、旗所在地镇等实行城市管理的地区"⟩
theorem rule_3802efd37c2e_2 (e : Evidence) :
    route check_3802efd37c2e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3802efd37c2e_2 e = .yes ∧
      e.matter check_3802efd37c2e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3802efd37c2e_2 e
example : tests check_3802efd37c2e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
