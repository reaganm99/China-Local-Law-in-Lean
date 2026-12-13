import Std

/- 《泰州市历史文化名城名镇保护条例》
泰州市人民代表大会常务委员会 · 索引公布日 2018-12-04，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市历史文化名城名镇保护条例»

/- 原文
第十二条　未被确定为历史文化街区，符合下列条件之一的区域，市、县级市人民政府可以确定为历史地段：
（一）传统格局和历史风貌比较完整，并具有一定规模;
（二）具有典型性和鲜明性，能够反映一定历史时期的民族和地方特色；
（三）文物古迹较多或者泰州传统民居成片分布。
-/

/- 历史地段的认定条件。尚未确定为历史文化街区的区域，满足保护格局及规模条件、典型性条件或古迹与传统民居条件之一时，可以确定为历史地段。 -/
def mayDesignateHistoricArea
    (historicDistrict intactPatternAndCharacter sufficientScale representativeCharacter
      numerousRelics clusteredTraditionalDwellings : Bool) : Bool :=
  !historicDistrict &&
    ((intactPatternAndCharacter && sufficientScale) || representativeCharacter ||
      numerousRelics || clusteredTraditionalDwellings)

theorem clusterQualifiesOnlyOutsideHistoricDistrict (historicDistrict : Bool) :
    mayDesignateHistoricArea historicDistrict false false false false true =
      !historicDistrict := by
  cases historicDistrict <;> rfl

example : mayDesignateHistoricArea false true true false false false = true := rfl
example : mayDesignateHistoricArea false true false false false false = false := rfl

/- 原文
第十三条　建成三十年以上未公布为文物保护单位，并且未登记为不可移动文物，符合下列条件之一的建筑物、构筑物，市、县级市人民政府可以确定为历史建筑：
（一）建筑样式与细部等具有一定的艺术价值和地方特色；
（二）建筑材料、结构、施工技术反映当时的建筑工程技术和科技水平；
（三）建筑形体组合或者空间布局在一定时期具有先进性；
（四）具有其他历史价值。
-/

/- 历史建筑的认定条件。建筑物或构筑物须建成满三十年，未公布为文物保护单位且未登记为不可移动文物，并符合四项价值条件之一。 -/
def mayDesignateHistoricBuilding (age : Nat)
    (protectedUnit registeredRelic artisticAndLocalValue reflectsEngineering advancedLayout
      otherHistoricValue : Bool) : Bool :=
  decide (30 ≤ age) && !protectedUnit && !registeredRelic &&
    (artisticAndLocalValue || reflectsEngineering || advancedLayout || otherHistoricValue)

theorem otherHistoricValueAtThirty :
    mayDesignateHistoricBuilding 30 false false false false false true = true := rfl

example : mayDesignateHistoricBuilding 31 false false true false false false = true := rfl
example : mayDesignateHistoricBuilding 29 false false false false false true = false := rfl
example : mayDesignateHistoricBuilding 30 false true false false false true = false := rfl

end LocalLaw.«江苏省».«泰州市».«泰州市历史文化名城名镇保护条例»


/- 《泰州市历史文化名城名镇保护条例》
泰州市人民代表大会常务委员会 · 索引公布日 2018-12-04，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市历史文化名城名镇保护条例».Extra47

/- 原文
第四十七条　违反本条例规定，有关主管部门及其工作人员不履行监督管理职责，发现违法行为不予查处或者有其他滥用职权、玩忽职守、徇私舞弊行为，对有关负责人和直接责任人由所在单位或者上级主管机关给予处分。
-/

/- 责任人员处分。主管部门及工作人员违反条例规定，存在不履行监管职责、发现违法不查处或其他滥权、失职、徇私舞弊行为时，由所在单位或上级主管机关处分有关负责人、直接责任人。 -/
def heritageDisciplineRequired (violatesRegulation responsibleLeader directlyResponsible
    failsOversight knowinglyFailsToInvestigate abuseOfPower neglectOfDuty favoritism : Bool) : Bool :=
  violatesRegulation && (responsibleLeader || directlyResponsible) &&
    (failsOversight || knowinglyFailsToInvestigate || abuseOfPower || neglectOfDuty || favoritism)

def heritageDisciplinaryAuthority (personnelUnit superiorAuthority : Bool) : Bool :=
  personnelUnit || superiorAuthority

theorem failureToInvestigateTriggersDiscipline
    (failsOversight abuseOfPower neglectOfDuty favoritism : Bool) :
    heritageDisciplineRequired true false true failsOversight true abuseOfPower neglectOfDuty favoritism = true := by
  simp [heritageDisciplineRequired]

theorem heritageDisciplinaryAuthorityIff (personnelUnit superiorAuthority : Bool) :
    heritageDisciplinaryAuthority personnelUnit superiorAuthority = true ↔
    personnelUnit = true ∨ superiorAuthority = true := by
  simp [heritageDisciplinaryAuthority, Bool.or_eq_true]

example : heritageDisciplineRequired true true false false true false false false = true := by decide
example : heritageDisciplineRequired true false false false true false false false = false := by decide
example : heritageDisciplinaryAuthority false true = true := by decide
example : heritageDisciplinaryAuthority false false = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市历史文化名城名镇保护条例».Extra47
