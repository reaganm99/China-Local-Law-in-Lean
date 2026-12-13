import Std

/- 《铜陵市城市公共汽车客运管理规定》
铜陵市人民代表大会常务委员会 · 索引公布日 2024-08-07，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市城市公共汽车客运管理规定»

/- 原文
第二条　市和县级人民政府是发展城市公共汽车客运的责任主体，应当在城市规划、财政政策、用地安排、设施建设和维护、技术装备、运营服务等方面予以保障。
-/

/- 城市公共汽车客运发展的政府责任主体。市和县级人民政府均为发展责任主体 -/
inductive BusDevelopmentBody where
  | municipalGovernment | countyLevelGovernment | operator

def designatedDevelopmentBody : BusDevelopmentBody → Bool
  | .municipalGovernment | .countyLevelGovernment => true
  | .operator => false

theorem municipalAndCountyGovernmentsResponsible :
    designatedDevelopmentBody .municipalGovernment = true ∧
    designatedDevelopmentBody .countyLevelGovernment = true := by decide

example : designatedDevelopmentBody .countyLevelGovernment = true := by decide
example : designatedDevelopmentBody .operator = false := by decide

/- 原文
第十三条　下列人员免费乘车：
（一）现役军人、因公致残人民警察；
（二）持《中华人民共和国退役军人优待证》《中华人民共和国烈士、因公牺牲军人、病故军人遗属优待证》的人员；
（三）盲人、二级以上肢体残疾人；
（四）七十周岁以上老年人；
（五）身高1.3米以下的儿童；
（六）获得铜都英才卡、“铜陵市荣誉市民”称号的人员；
（七）持有《铜陵市无偿献血荣誉证》的人员；
（八）其他享受免费乘车政策的人员。
-/

/- 第六项免费乘车资格。铜都英才卡和铜陵市荣誉市民称号均可单独满足本项资格 -/
def qualifiesUnderFreeRideItemSix (talentCard honoraryCitizen : Bool) : Bool :=
  talentCard || honoraryCitizen

theorem honoraryCitizenQualifiesForFreeRide (talentCard : Bool) :
    qualifiesUnderFreeRideItemSix talentCard true = true := by
  simp [qualifiesUnderFreeRideItemSix]

example : qualifiesUnderFreeRideItemSix false true = true := by decide
example : qualifiesUnderFreeRideItemSix false false = false := by decide

/- 原文
第十六条　城市公共汽车客运经营企业应当履行下列安全生产管理责任：
（一）合法合规经营，接受监管；
（二）科学调配运力，合理调度车次；
（三）建立企业安全生产管理机构和安全生产管理责任制，配备专职安全生产管理人员；
（四）制定城市公共汽车客运经营企业运营安全操作规程，定期对城市公共汽车客运从业人员进行安全管理和教育培训；
（五）完善监控系统，加强城市公共汽车客运运营安全动态监管；
（六）对重要岗位人员进行安全背景审查，对有不适合情形的人员及时调整工作岗位；
（七）定期开展安全检查，及时消除事故隐患；
（八）在公共汽车客运站场醒目位置公布禁止携带物品的目录；
（九）在公共汽车内张贴安全警示标志、安全疏散示意图，配备灭火器、安全锤、车门紧急开启装置、驾驶区域安全防护隔离设施等设备，并保证正常使用；
（十）国家和省规定的其他安全生产管理责任。
交通运输主管部门可以根据实际制定公共汽车客运经营企业安全管理的规定。
-/

/- 第一款第二项的运营调度责任。企业须科学调配运力并合理调度车次 -/
def meetsOperationsSchedulingDuty (soundCapacityAllocation reasonableTripScheduling : Bool) : Bool :=
  soundCapacityAllocation && reasonableTripScheduling

theorem capacityAllocationAloneInsufficient (soundCapacityAllocation : Bool) :
    meetsOperationsSchedulingDuty soundCapacityAllocation false = false := by
  simp [meetsOperationsSchedulingDuty]

example : meetsOperationsSchedulingDuty true true = true := by decide
example : meetsOperationsSchedulingDuty true false = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市城市公共汽车客运管理规定»
