import Std

/- 《昌都市河道采砂管理条例》
昌都市人民代表大会常务委员会 · 索引公布日 2025-07-28，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市河道采砂管理条例»

/- 原文
第八条　下列区域为禁采区：
（一）饮用水水源保护区、自然保护区、风景名胜区、湿地公园、森林公园、地质公园和水产种质资源保护区核心区以及其他生态保护红线规定的区域；
（二）河道防洪工程、河道整治工程、水库枢纽、水文监测设施、水环境监测设施、涵闸以及取水、排水、水电站等工程及其附属设施的安全保护范围；
（三）公路、桥梁、浮桥、过河电缆、管道、隧道等工程及其附属设施的安全保护范围；
（四）河道顶冲段、险工、险段、护堤地、地质灾害危险区域；
（五）法律法规禁止采砂的其他区域。
-/

/- 生态保护类和其他依法禁止采砂区域。条文列出的生态保护区域及法律法规另行禁止采砂的区域属于禁采区。 -/
inductive SelectedExtractionZone where
  | drinkingWaterProtection | natureReserve | otherListedEcological | otherwiseLegallyProhibited | outsideScope

def selectedZoneProhibitsExtraction : SelectedExtractionZone → Bool
  | .drinkingWaterProtection | .natureReserve | .otherListedEcological | .otherwiseLegallyProhibited => true
  | .outsideScope => false

theorem drinkingWaterZoneProhibitsExtraction :
    selectedZoneProhibitsExtraction .drinkingWaterProtection = true := by decide

example : selectedZoneProhibitsExtraction .natureReserve = true := by decide
example : selectedZoneProhibitsExtraction .outsideScope = false := by decide

/- 原文
第九条　下列时段为禁采期：
（一）主汛期；
（二）河道水位达到或者超过防洪警戒水位时；
（三）采砂存在明显安全隐患时；
（四）法律法规禁止采砂的其他时段。
-/

/- 禁采期的认定条件。主汛期、河道水位达到或超过防洪警戒水位、采砂存在明显安全隐患或法律法规另行禁止，均触发禁采期。 -/
def inExtractionMoratorium (mainFloodSeason obviousHazard otherLegalBan : Bool)
    (waterLevel warningLevel : Int) : Bool :=
  mainFloodSeason || decide (warningLevel ≤ waterLevel) || obviousHazard || otherLegalBan

theorem warningLevelEqualityProhibitsExtraction (level : Int) :
    inExtractionMoratorium false false false level level = true := by
  simp [inExtractionMoratorium]

example : inExtractionMoratorium true false false 9 10 = true := by decide
example : inExtractionMoratorium false false false 9 10 = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市河道采砂管理条例»
