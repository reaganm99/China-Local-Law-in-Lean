import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三十四条（节选）　构成违反治安管理行为的，依法给予治安管理处罚；
治安管理处罚转引记录
-/
def check_fd39b590c43e_34 : Rule :=
  ⟨"构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_fd39b590c43e_34 (e : Evidence) :
    inspectCase check_fd39b590c43e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd39b590c43e_34.situation = .yes ∧ e.responseScope check_fd39b590c43e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd39b590c43e_34.branch e = .yes ∧
    e.record check_fd39b590c43e_34.branch check_fd39b590c43e_34.response = .yes :=
  documented_iff check_fd39b590c43e_34 e
example : tests check_fd39b590c43e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
