import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第二条（节选）　本条例适用于本省各级人民代表大会常务委员会开展规范性文件备案审查工作。
机关边界与适用事项比对
-/
def check_b59bc37483d7_2 : Rule :=
  ⟨.actor, "本省各级人民代表大会常务委员会", "开展规范性文件备案审查工作"⟩
theorem rule_b59bc37483d7_2 (e : Evidence) :
    route check_b59bc37483d7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b59bc37483d7_2 e = .yes ∧
      e.matter check_b59bc37483d7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b59bc37483d7_2 e
example : tests check_b59bc37483d7_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
