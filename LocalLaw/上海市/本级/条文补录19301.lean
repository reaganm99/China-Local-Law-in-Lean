import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第四十条（节选）　单位和个人违反本条例相关规定，除依法追究相应法律责任外，相关部门还应当按规定将其失信信息向市公共信用信息服务平台归集，并依照有关规定进行惩戒。
本项后果与明列前提下的追责前提及认定核对
-/
def check_ed8919f13dc8_40 : Rule :=
  ⟨"单位和个人违反本条例相关规定", "除依法追究相应法律责任外，相关部门还应当按规定将其失信信息向市公共信用信息服务平台归集，并依照有关规定进行惩戒", .liability⟩
theorem rule_ed8919f13dc8_40 (e : Evidence) :
    inspectCase check_ed8919f13dc8_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed8919f13dc8_40.situation = .yes ∧ e.responseScope check_ed8919f13dc8_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed8919f13dc8_40.branch e = .yes ∧
    e.record check_ed8919f13dc8_40.branch check_ed8919f13dc8_40.response = .yes :=
  documented_iff check_ed8919f13dc8_40 e
example : tests check_ed8919f13dc8_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第四十九条（节选）　造成严重后果构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_2e3e8cbd58a1_49 : Rule :=
  ⟨"造成严重后果构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2e3e8cbd58a1_49 (e : Evidence) :
    inspectCase check_2e3e8cbd58a1_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e3e8cbd58a1_49.situation = .yes ∧ e.responseScope check_2e3e8cbd58a1_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e3e8cbd58a1_49.branch e = .yes ∧
    e.record check_2e3e8cbd58a1_49.branch check_2e3e8cbd58a1_49.response = .yes :=
  documented_iff check_2e3e8cbd58a1_49 e
example : tests check_2e3e8cbd58a1_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
