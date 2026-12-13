import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第二条（节选）　本省各级人民代表大会常务委员会对规范性文件进行备案审查，适用本条例。
机关边界与适用事项比对
-/
def check_19dd859fe38f_2 : Rule :=
  ⟨.actor, "本省各级人民代表大会常务委员会", "对规范性文件进行备案审查"⟩
theorem rule_19dd859fe38f_2 (e : Evidence) :
    route check_19dd859fe38f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_19dd859fe38f_2 e = .yes ∧
      e.matter check_19dd859fe38f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_19dd859fe38f_2 e
example : tests check_19dd859fe38f_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
