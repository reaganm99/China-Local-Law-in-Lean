import Std

/- 《张家口市机动车停车场管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2022-08-03，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市机动车停车场管理条例»

/- 原文
第二十七条　住宅区内的停车场不能满足停车需求时，经业主大会决定，可以依法在住宅区内业主共有的道路及其他场地施划停车泊位。
经业主大会或其授权的物业服务企业申请，城市管理主管部门、公安机关交通管理部门应当会同消防救援机构给予施划指导。
-/

/- 第一款住宅区共有场地施划泊位。停车需求不能满足、业主大会作出决定、拟施划处属于业主共有的区内道路或其他场地且符合法律要求时，方满足本款所列条件。 -/
def residentialMarkingConditions (unmetDemand ownersDecided commonSite lawful : Bool) : Bool :=
  unmetDemand && ownersDecided && commonSite && lawful

theorem markingFailsWithoutOwnersDecision (unmetDemand commonSite lawful : Bool) :
    residentialMarkingConditions unmetDemand false commonSite lawful = false := by
  cases unmetDemand <;> rfl

example : residentialMarkingConditions true true true true = true := by decide
example : residentialMarkingConditions true true false true = false := by decide

/- 原文
第三十二条　市、县（区）城市管理主管部门、公安机关交通管理部门和消防救援机构依照道路临时停车泊位施划方案，根据停车设置相关规定，经公示后统一设置或者撤除道路临时停车泊位。
设置道路临时停车泊位，应当确保残疾人专用停车泊位数量不少于停车泊位总数的百分之二。
-/

/- 第二款残疾人专用停车泊位比例。专用泊位以整数计，将专用数乘以五十后与总泊位数比较，保留百分之二的下限。 -/
def accessibleBayMinimum (total accessible : Nat) : Prop :=
  total ≤ 50 * accessible

theorem exactMultipleRequiresOnePerFifty (blocks accessible : Nat) :
    accessibleBayMinimum (50 * blocks) accessible ↔ blocks ≤ accessible := by
  unfold accessibleBayMinimum
  omega

example : accessibleBayMinimum 51 2 := by unfold accessibleBayMinimum; decide
example : ¬ accessibleBayMinimum 51 1 := by unfold accessibleBayMinimum; decide

end LocalLaw.«河北省».«张家口市».«张家口市机动车停车场管理条例»
