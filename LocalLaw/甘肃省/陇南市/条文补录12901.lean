import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止、解释的地方性法规，适用本规则。
机关边界与适用事项比对
-/
def check_344d81a25f43_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改、废止、解释的地方性法规"⟩
theorem rule_344d81a25f43_2 (e : Evidence) :
    route check_344d81a25f43_2 e = .matches ↔ e.sameVersion = true ∧ gate check_344d81a25f43_2 e = .yes ∧
      e.matter check_344d81a25f43_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_344d81a25f43_2 e
example : tests check_344d81a25f43_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第二条（节选）　本市行政区域内犬只的饲养、经营、监督管理等活动适用本条例。
地域边界与适用事项比对
-/
def check_e400bf82e349_2 : Rule :=
  ⟨.area, "本市行政区域内", "犬只的饲养、经营、监督管理等活动"⟩
theorem rule_e400bf82e349_2 (e : Evidence) :
    route check_e400bf82e349_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e400bf82e349_2 e = .yes ∧
      e.matter check_e400bf82e349_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e400bf82e349_2 e
example : tests check_e400bf82e349_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
