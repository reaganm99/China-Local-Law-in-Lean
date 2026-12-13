import Std

/- 《临沂市饮用水水源地保护条例》
临沂市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市饮用水水源地保护条例»

/- 原文
第十六条　在地下水饮用水水源保护区、准保护区内，从事开发建设、生产经营和其他活动，应当采取防护措施，维持地下水合理水位，防止地下水体污染，并遵守下列规定：
（一）人工回灌补给地下水，不得恶化地下水质；
（二）农田灌溉水的水质，应当符合国家农田灌溉水质标准；
（三）建设地下工程设施或者进行地下勘探、采矿等活动，应当采取防止地下水污染的措施；
（四）对地下水饮用水水源保护区内停止使用的取水口，有关单位应当及时封闭；
（五）禁止利用高压水井、渗井、渗坑、矿井、矿坑、裂隙和溶洞排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物；
（六）禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废弃物；
（七）禁止输送污水的渠道、管道及输油管道通过一级保护区；
（八）法律、法规的其他有关规定。
-/

/- 第二项和第四项。保护区及准保护区内农田灌溉水质须符合国家标准，保护区内停止使用的取水口须由有关单位及时封闭 -/
def meetsGroundwaterMeasures (inProtectionArea inQuasiProtectionArea irrigating
    meetsIrrigationStandard intakeDisused timelyClosure : Bool) : Bool :=
  (!(inProtectionArea || inQuasiProtectionArea) || !irrigating || meetsIrrigationStandard) &&
  (!inProtectionArea || !intakeDisused || timelyClosure)

theorem groundwaterIrrigationAndIntake :
    meetsGroundwaterMeasures false true true false false false = false ∧
    meetsGroundwaterMeasures true false false false true false = false := by decide

example : meetsGroundwaterMeasures true false true true true true = true := by decide
example : meetsGroundwaterMeasures false true true false false false = false := by decide

/- 原文
第二十二条　对穿越饮用水水源保护区的主要公路、桥梁，交通运输等部门应当监督建设单位或者管理单位设置隔离防护设施和事故应急处置设施。
-/

/- 跨越保护区道路和桥梁的设施监督。主管部门应监督穿越饮用水水源保护区的主要公路、桥梁的建设或者管理单位设置隔离防护和事故应急处置设施 -/
def meetsRoadFacilitySupervision (qualifyingCrossing separationFacilitySupervised
    emergencyFacilitySupervised : Bool) : Bool :=
  !qualifyingCrossing || (separationFacilitySupervised && emergencyFacilitySupervised)

theorem bothRoadFacilityTypesRequired :
    meetsRoadFacilitySupervision true true false = false := by decide

example : meetsRoadFacilitySupervision true true true = true := by decide
example : meetsRoadFacilitySupervision true false true = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市饮用水水源地保护条例»
