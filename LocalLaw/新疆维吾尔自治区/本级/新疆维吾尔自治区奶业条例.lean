import Std

/- 《新疆维吾尔自治区奶业条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2011-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区奶业条例»

/- 原文
第五条　县级以上人民政府畜牧兽医、质量技术监督、工商、卫生、食品药品监督以及其他有关部门，按照国务院《乳品质量安全监督管理条例》和本条例规定的职责范围，履行奶业监督管理职责。
前款规定由县级以上人民政府畜牧兽医行政主管部门履行的职责，可以委托其所属的奶业管理机构实施，但是行政许可除外。
-/

/- 第二款职责委托。县级以上畜牧兽医主管部门可委托所属奶业管理机构实施自身法定职责，行政许可除外。 -/
def mayDelegate (ownDuty affiliatedAgency licensing : Bool) : Bool :=
  ownDuty && affiliatedAgency && !licensing

theorem licensing_excluded_from_delegation (duty agency : Bool) :
    mayDelegate duty agency true = false := by
  cases duty <;> cases agency <;> rfl

example : mayDelegate true true false = true := rfl
example : mayDelegate true false false = false := rfl
example : mayDelegate true true true = false := rfl

/- 原文
第三十八条　任何单位和个人有权对违反本条例的行为进行举报或者投诉；受理举报或者投诉的有关部门应当及时调查处理，对举报或者投诉重大违法行为查证属实的给予奖励。
-/

/- 重大违法举报或投诉奖励。举报或投诉涉及重大违法行为且经查证属实，应予奖励。 -/
def rewardDue (reported complained serious verified : Bool) : Bool :=
  (reported || complained) && serious && verified

theorem reward_requires_verification (reported complained serious : Bool)
    (h : rewardDue reported complained serious false = true) : False := by
  cases reported <;> cases complained <;> cases serious <;> cases h

example : rewardDue true false true true = true := rfl
example : rewardDue false true true true = true := rfl
example : rewardDue true true false true = false := rfl
example : rewardDue true false true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区奶业条例»
