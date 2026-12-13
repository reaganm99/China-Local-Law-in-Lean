import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第二条（节选）　本市行政区域内养犬行为以及相关管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_de02767fde9a_2 : Rule :=
  ⟨.area, "本市行政区域内", "养犬行为以及相关管理活动"⟩
theorem rule_de02767fde9a_2 (e : Evidence) :
    route check_de02767fde9a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_de02767fde9a_2 e = .yes ∧
      e.matter check_de02767fde9a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_de02767fde9a_2 e
example : tests check_de02767fde9a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，以及相关立法活动，适用本条例。
机关边界与适用事项比对
-/
def check_53d701852949_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改和废止地方性法规，以及相关立法活动"⟩
theorem rule_53d701852949_2 (e : Evidence) :
    route check_53d701852949_2 e = .matches ↔ e.sameVersion = true ∧ gate check_53d701852949_2 e = .yes ∧
      e.matter check_53d701852949_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_53d701852949_2 e
example : tests check_53d701852949_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
