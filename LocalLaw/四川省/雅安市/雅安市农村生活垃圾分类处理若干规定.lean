import Std

/- 《雅安市农村生活垃圾分类处理若干规定》
雅安市人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市农村生活垃圾分类处理若干规定»

/- 原文
第五条　农村生活垃圾分类投放实行责任人制度：
（一）村（居）民住宅和房前屋后，房屋实际使用人为责任人；
（二）村（社区）内的办公、生产经营场所，单位或者生产经营者为责任人；
（三）村（社区）内的公共场所，村（居）民委员会、新村聚居点自主管理委员会或者其委托的管理人为责任人；
（四）村（社区）内的施工现场，建设单位或者施工单位为责任人。
依照前款规定不能确定责任人的，由所在地村（居）民委员会确定。
-/

/- 责任人无法依场所规则确定时。由所在地村（居）民委员会确定责任人。 -/
def needsCommitteeDetermination {α : Type} : Option α → Bool
  | none => true
  | some _ => false

theorem identified_responsibility_needs_no_fallback {α : Type} (responsible : α) :
    needsCommitteeDetermination (some responsible) = false := rfl

example : needsCommitteeDetermination (none : Option Nat) = true := rfl
example : needsCommitteeDetermination (some 1) = false := rfl

/- 原文
第十七条　负有农村生活垃圾分类管理职责的部门和乡（镇）人民政府、街道办事处及其工作人员未履职尽责的，依法依规处理。
-/

/- 履职失责的处理条件。负有管理职责的主体未履职尽责时，依法依规处理。 -/
def failureTriggersHandling (hasManagementDuty fulfilledDuty : Bool) : Bool :=
  hasManagementDuty && !fulfilledDuty

theorem fulfilled_duties_do_not_trigger_handling (hasManagementDuty : Bool) :
    failureTriggersHandling hasManagementDuty true = false := by
  cases hasManagementDuty <;> rfl

example : failureTriggersHandling true false = true := rfl
example : failureTriggersHandling true true = false := rfl

end LocalLaw.«四川省».«雅安市».«雅安市农村生活垃圾分类处理若干规定»
