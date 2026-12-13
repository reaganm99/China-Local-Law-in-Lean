import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第六十条（节选）　市、区人民政府及其有关部门负有领导责任的人员，未履行或者未完全履行安全管理职责，管辖范围内发生安全责任事故的，根据情节和事故等级，给予通报批评或者相应的处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_622b7411ad0a_60 : Rule :=
  ⟨"市、区人民政府及其有关部门负有领导责任的人员，未履行或者未完全履行安全管理职责，管辖范围内发生安全责任事故的", "根据情节和事故等级，给予通报批评或者相应的处分", .discipline⟩
theorem rule_622b7411ad0a_60 (e : Evidence) :
    inspectCase check_622b7411ad0a_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_622b7411ad0a_60.situation = .yes ∧ e.responseScope check_622b7411ad0a_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_622b7411ad0a_60.branch e = .yes ∧
    e.record check_622b7411ad0a_60.branch check_622b7411ad0a_60.response = .yes :=
  documented_iff check_622b7411ad0a_60 e
example : tests check_622b7411ad0a_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
