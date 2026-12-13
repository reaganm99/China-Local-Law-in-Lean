import Std

/- 《贺州市历史文化街区和历史建筑保护条例》
贺州市人民代表大会常务委员会 · 索引公布日 2022-02-08，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市历史文化街区和历史建筑保护条例»

/- 原文
第十二条　建成五十年以上且未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合下列条件之一的，可以认定为历史建筑：
（一）反映贺州历史文化和民俗传统，具有特定时代特征和地域特色的；
（二）建筑样式、结构、材料、施工工艺或者工程技术反映地域建筑历史文化特点、艺术特色或者具有科学研究价值的；
（三）与重要政治、经济、文化、军事等历史事件或者著名人物有关，具有纪念意义的；
（四）作坊、商铺、厂房、仓库、码头和桥梁等在地方发展史上具有代表性的；
（五）其他具有历史文化意义的。
对建成三十年以上不满五十年，具有特殊历史、文化、纪念或者教育意义，突出反映地方时代特点的建筑物、构筑物，也可以认定为历史建筑。
-/

/- 历史建筑认定的年限和条件。年满五十年适用未公布、未登记和至少一项列举特征条件；三十年至不满五十年适用特殊意义和地方时代特点条件。 -/
def eligibleHistoricBuilding (years : Nat)
    (listed registered qualifyingFeature specialSignificance localPeriodCharacter : Bool) : Bool :=
  (decide (50 ≤ years) && !listed && !registered && qualifyingFeature) ||
  (decide (30 ≤ years ∧ years < 50) && specialSignificance && localPeriodCharacter)

theorem thirtyYearsQualifiesUnderSecondParagraph :
    eligibleHistoricBuilding 30 false false false true true = true := by decide

example : eligibleHistoricBuilding 29 false false true true true = false := by decide
example : eligibleHistoricBuilding 50 false false true false false = true := by decide
example : eligibleHistoricBuilding 50 true false true true true = false := by decide

/- 原文
第二十四条　历史文化街区保护范围内的消防设施和消防通道，应当按照有关消防技术标准和规范设置。确因历史文化街区保护需要，无法按照标准和规范设置的，由消防主管部门会同住房城乡建设主管部门制订相应的防火安全保障方案。
-/

/- 保护冲突情形下的部门协同程序。在历史文化街区保护范围内，确因保护需要而无法按标准设置时，触发两个主管部门共同制订方案的程序。 -/
def requiresJointPlan (withinArea protectionNeed standardsFeasible : Bool) : Bool :=
  withinArea && protectionNeed && !standardsFeasible

theorem standardsFeasibleDoesNotTriggerJointPlan :
    requiresJointPlan true true true = false := by decide

example : requiresJointPlan true true false = true := by decide
example : requiresJointPlan true false false = false := by decide

/- 原文
第三十二条　历史建筑保护实行保护责任人制度，保护责任人按照以下规定确定：
（一）国有历史建筑，其管理人为保护责任人。
（二）非国有历史建筑，其所有权人为保护责任人；所有权人不明的，管理人为保护责任人；没有管理人的，其使用人为保护责任人；所有权人、管理人、使用人另有约定的，从其约定。所有权人、管理人、使用人均不明确的，由市、县人民政府指定保护责任人。
-/

/- 历史建筑保护责任人的确定顺序。国有建筑由管理人负责；非国有建筑优先依约，无约定时依次按所有权人、管理人、使用人确定，均无法确定时由市县人民政府指定。 -/
inductive ProtectionRole where
  | manager | owner | user | agreed | governmentAppointee
  deriving DecidableEq

def protectionRole (stateOwned agreement ownerKnown managerKnown userKnown : Bool) :
    ProtectionRole :=
  if stateOwned then .manager
  else if agreement then .agreed
  else if ownerKnown then .owner
  else if managerKnown then .manager
  else if userKnown then .user
  else .governmentAppointee

theorem managerWhenOwnerUnknown (occupied : Bool) :
    protectionRole false false false true occupied = .manager := by
  cases occupied <;> decide

example : protectionRole false false false false false = .governmentAppointee := by decide
example : protectionRole false true true true true = .agreed := by decide
example : protectionRole false false true true true ≠ .manager := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市历史文化街区和历史建筑保护条例»
