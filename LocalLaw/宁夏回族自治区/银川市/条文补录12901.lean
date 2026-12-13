import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、解释、修改和废止地方性法规，适用本规定。
机关边界与适用事项比对
-/
def check_008ac7551bd8_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、解释、修改和废止地方性法规"⟩
theorem rule_008ac7551bd8_2 (e : Evidence) :
    route check_008ac7551bd8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_008ac7551bd8_2 e = .yes ∧
      e.matter check_008ac7551bd8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_008ac7551bd8_2 e
example : tests check_008ac7551bd8_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第二条（节选）　本市行政区域内电梯的使用安全和监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_5d1210f9f77a_2 : Rule :=
  ⟨.area, "本市行政区域内", "电梯的使用安全和监督管理"⟩
theorem rule_5d1210f9f77a_2 (e : Evidence) :
    route check_5d1210f9f77a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5d1210f9f77a_2 e = .yes ∧
      e.matter check_5d1210f9f77a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5d1210f9f77a_2 e
example : tests check_5d1210f9f77a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
