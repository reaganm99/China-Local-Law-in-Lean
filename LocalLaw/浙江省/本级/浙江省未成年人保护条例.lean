import Std

/- 《浙江省未成年人保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2024-11-27，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省未成年人保护条例»

/- 原文
第十一条　未成年人的父母外出务工、经商的，鼓励携未成年子女共同生活或者一方留家照料未成年子女。
未成年人的父母或者其他监护人因外出务工、经商等原因不能完全履行监护职责超过国家和省规定期限的，应当依法委托具有照护能力的完全民事行为能力人代为照护，并与未成年人、被委托人至少每周联系和交流一次，及时向学校、幼儿园和村（居）民委员会了解未成年人的生活、学习、心理等情况，给予未成年人亲情关爱。
-/

/- 第二款的委托资格及每周联系。超出规定期限而不能完全履行监护职责时，受托人须具照护能力和完全民事行为能力，对未成年人及被委托人每周各至少联系交流一次。 -/
def delegationAndContactMet (beyondLimit canCare fullCivilCapacity : Bool)
    (contactsWithChild contactsWithCarer : Nat) : Bool :=
  !beyondLimit || (canCare && fullCivilCapacity &&
    decide (1 ≤ contactsWithChild) && decide (1 ≤ contactsWithCarer))

theorem delegationAndWeeklyContactMet
    (childContacts carerContacts : Nat)
    (childWeekly : 1 ≤ childContacts) (carerWeekly : 1 ≤ carerContacts) :
    delegationAndContactMet true true true childContacts carerContacts = true := by
  simp [delegationAndContactMet, childWeekly, carerWeekly]

example : delegationAndContactMet true true true 1 2 = true := by decide
example : delegationAndContactMet true true true 1 0 = false := by decide
example : delegationAndContactMet true true false 1 1 = false := by decide

/- 原文
第三十六条　剧本娱乐经营场所使用的剧本脚本应当设置适龄提示，标明适龄范围。
剧本娱乐经营场所设置的场景不适宜未成年人的，经营者应当在显著位置予以提示，并不得允许未成年人进入。
除国家法定节假日、休息日和寒暑假期外，剧本娱乐经营场所不得向未成年人提供剧本娱乐活动。
-/

/- 不适宜场景和活动日期限制。未成年人不得进入不适宜场景，且提供活动受法定节假日、休息日或寒暑假期的日期限制。 -/
def passesScriptEntertainmentRestrictions (unsuitableScene statutoryHoliday restDay schoolVacation : Bool) :
    Bool :=
  !unsuitableScene && (statutoryHoliday || restDay || schoolVacation)

theorem unsuitableSceneBarsParticipation (holiday restDay vacation : Bool) :
    passesScriptEntertainmentRestrictions true holiday restDay vacation = false := by
  simp [passesScriptEntertainmentRestrictions]

example : passesScriptEntertainmentRestrictions false false true false = true := by decide
example : passesScriptEntertainmentRestrictions false false false false = false := by decide
example : passesScriptEntertainmentRestrictions true true false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省未成年人保护条例»
