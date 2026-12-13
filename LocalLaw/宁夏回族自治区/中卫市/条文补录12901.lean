import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、解释、修改和废止地方性法规以及开展其他相关立法活动，适用本规定。
机关边界与适用事项比对
-/
def check_14fac2b78656_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、解释、修改和废止地方性法规以及开展其他相关立法活动"⟩
theorem rule_14fac2b78656_2 (e : Evidence) :
    route check_14fac2b78656_2 e = .matches ↔ e.sameVersion = true ∧ gate check_14fac2b78656_2 e = .yes ∧
      e.matter check_14fac2b78656_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_14fac2b78656_2 e
example : tests check_14fac2b78656_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
