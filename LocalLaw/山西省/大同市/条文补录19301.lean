import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第三十八条（节选）　违反本条例规定，损毁云冈石窟保护标志和界碑的，由云冈石窟保护管理机构给予警告，尚不严重的，并处二百元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_200a2db448db_38 : Rule :=
  ⟨"违反本条例规定，损毁云冈石窟保护标志和界碑的，由云冈石窟保护管理机构给予警告，尚不严重的", "并处二百元罚款", .impose⟩
theorem rule_200a2db448db_38 (e : Evidence) :
    inspectCase check_200a2db448db_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_200a2db448db_38.situation = .yes ∧ e.responseScope check_200a2db448db_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_200a2db448db_38.branch e = .yes ∧
    e.record check_200a2db448db_38.branch check_200a2db448db_38.response = .yes :=
  documented_iff check_200a2db448db_38 e
example : tests check_200a2db448db_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
