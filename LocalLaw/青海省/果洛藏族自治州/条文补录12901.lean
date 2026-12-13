import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第二条（节选）　自治州人民代表大会及其常务委员会制定、修改、废止和解释自治条例、单行条例、地方性法规以及开展相关立法活动，适用本条例。
机关边界与适用事项比对
-/
def check_07667c5b673a_2 : Rule :=
  ⟨.actor, "自治州人民代表大会及其常务委员会", "制定、修改、废止和解释自治条例、单行条例、地方性法规以及开展相关立法活动"⟩
theorem rule_07667c5b673a_2 (e : Evidence) :
    route check_07667c5b673a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_07667c5b673a_2 e = .yes ∧
      e.matter check_07667c5b673a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_07667c5b673a_2 e
example : tests check_07667c5b673a_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
