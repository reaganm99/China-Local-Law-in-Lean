import Std

/- 《保定市文明行为促进条例》
保定市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
-/

namespace LocalLaw.«河北省».«保定市».«保定市文明行为促进条例»

/- 原文
第二十二条　本市各级人民政府及其有关部门，市、县级精神文明建设委员会及其办事机构，应当深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动全过程，推动文明行为促进工作。
-/

/- 精神文明创建全过程。创建活动须把社会公德、职业道德、家庭美德、个人品德建设都贯穿全过程 -/
def creationCoversVirtues (publicVirtue professional family personal : Bool) : Bool :=
  publicVirtue && professional && family && personal

theorem familyVirtueRequired (publicVirtue professional personal : Bool) :
    creationCoversVirtues publicVirtue professional false personal = false := by
  simp [creationCoversVirtues]

example : creationCoversVirtues true true true true = true := by decide
example : creationCoversVirtues true false true true = false := by decide

/- 原文
第四十二条　违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；初次违法且危害后果轻微并及时改正的，可以不予行政处罚；实施不文明行为，拒不改正或者多次违反的，依法从重处罚。
-/

/- 初次违法的可不予处罚情形。在本条例所指违法行为范围内，初次违法、危害后果轻微且及时改正时，可不予行政处罚 -/
def mayForgoPenaltyForFirstViolation (first minor timelyCorrection : Bool) : Bool :=
  first && minor && timelyCorrection

theorem firstViolationRequiresAllConditions (first minor timelyCorrection : Bool) :
    mayForgoPenaltyForFirstViolation first minor timelyCorrection = true ↔
      first = true ∧ minor = true ∧ timelyCorrection = true := by
  cases first <;> cases minor <;> cases timelyCorrection <;>
    simp [mayForgoPenaltyForFirstViolation]

example : mayForgoPenaltyForFirstViolation true true true = true := by decide
example : mayForgoPenaltyForFirstViolation true true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市文明行为促进条例»
