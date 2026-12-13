import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五十九条（节选）　市人民政府制定规章时，尚未制定法律、法规的，对违反行政管理秩序的行为设定警告、一定数额罚款的行政处罚的，应当依照法律法规规定的立法权限和罚款限额的规定设定。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_c616770fb9e7_59 : Rule :=
  ⟨"市人民政府制定规章时，尚未制定法律、法规的，对违反行政管理秩序的行为设定警告、一定数额罚款的行政处罚的", "应当依照法律法规规定的立法权限和罚款限额的规定设定", .impose⟩
theorem rule_c616770fb9e7_59 (e : Evidence) :
    inspectCase check_c616770fb9e7_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c616770fb9e7_59.situation = .yes ∧ e.responseScope check_c616770fb9e7_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c616770fb9e7_59.branch e = .yes ∧
    e.record check_c616770fb9e7_59.branch check_c616770fb9e7_59.response = .yes :=
  documented_iff check_c616770fb9e7_59 e
example : tests check_c616770fb9e7_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
