import Std

/- 《遵义市城市绿化条例》
遵义市人民代表大会常务委员会 · 索引公布日 2022-10-25，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
-/

namespace LocalLaw.«贵州省».«遵义市».«遵义市城市绿化条例»

/- 原文
第二条　本条例适用于本市主城区、县（市）人民政府所在地的城市规划区内城市绿化规划、建设、保护和管理。
前款所称主城区，是指市辖区、新蒲新区和绥阳县南部的集中建设区范围，包括红花岗区所辖街道和深溪镇、巷口镇，汇川区所辖街道和团泽镇，播州区所辖街道和三岔镇、芶江镇、三合镇、龙坪镇，新蒲新区所辖街道和新舟镇、虾子镇、喇叭镇，绥阳县所辖街道和风华镇、蒲场镇、郑场镇。
-/

/- 地域与事项。城市绿化事项在主城区或县市政府所在地的城市规划区内适用。 -/
def greeningScope (mainArea countySeatUrbanPlan greening : Bool) : Bool := greening && (mainArea || countySeatUrbanPlan)

theorem greeningScopeTest : greeningScope true false true = true := by decide

example : greeningScope true false true = true := by decide
example : greeningScope false false true = false := by decide

/- 原文
第三条　城市绿化坚持政府主导、社会参与、生态优先、科学规划、因地制宜、建管并重的原则。
-/

/- 绿化工作原则。政府主导、社会参与、生态优先、科学规划、因地制宜、建管并重共同适用。 -/
def greeningPrinciples (government participation ecology planning locality upkeep : Bool) : Bool := government && participation && ecology && planning && locality && upkeep

theorem greeningPrinciplesTest : greeningPrinciples true true true true true true = true := by decide

example : greeningPrinciples true true true true true true = true := by decide
example : greeningPrinciples true true true true true false = false := by decide

/- 原文
第二十三条　具备绿化条件的室外公共停车场、停车位，应当配植庇荫乔木、建设绿化隔离带、铺设植草地坪，建成林荫停车场、停车位。
-/

/- 室外公共停车绿化。具备绿化条件的室外公共停车场、位需要庇荫乔木、绿化隔离带和植草地坪。 -/
def parkingGreening (eligible trees strip grassPavement : Bool) : Bool := !eligible || (trees && strip && grassPavement)

theorem parkingGreeningTest : parkingGreening true true true true = true := by decide

example : parkingGreening true true true true = true := by decide
example : parkingGreening true true false true = false := by decide

/- 原文
第二十四条　城市绿地的养护管理责任人按照以下原则确定：
（一）政府投资建设的绿地，由政府指定或者委托的单位负责；
（二）单位土地使用权范围内的绿地，由该单位负责；
（三）居住区绿地，实行物业管理的，由业主或者业主委托的物业服务企业负责；未实行物业管理的，由所在地的乡镇人民政府或者街道办事处负责；
（四）建设工程范围内保留的绿地，在建设期间由建设单位负责；
（五）城市规划区内集体所有的绿地，由该集体负责。
前款规定以外的绿地，由所在地的乡镇人民政府或者街道办事处负责。
-/

/- 居住区绿地养护。实行物业管理的由业主或其委托企业负责，否则由所在地乡镇政府或街道办事处负责。 -/
def residentialUpkeep (propertyManaged owner delegatedCompany localOffice : Bool) : Bool := if propertyManaged then owner || delegatedCompany else localOffice

theorem residentialUpkeepTest : residentialUpkeep true false true false = true := by decide

example : residentialUpkeep true false true false = true := by decide
example : residentialUpkeep false false true false = false := by decide

/- 原文
第二十五条　城市绿化养护管理责任人应当按照城市绿化养护管理技术规范实施养护管理，接受城市绿化行政主管部门的监督和指导，履行以下责任：
（一）及时修复损坏的绿化设施；
（二）适时补植更新死亡缺株的植物；
（三）及时防治病虫害；
（四）适时修剪植物，排除安全隐患；
（五）其他法律、法规或者有关规定中规定的绿化养护管理责任。
-/

/- 养护责任中的设施修复。绿化设施发生损坏时，养护管理责任人应及时修复。 -/
def facilityRepair (damaged timelyRepair : Bool) : Bool := !damaged || timelyRepair

theorem facilityRepairTest : facilityRepair true true = true := by decide

example : facilityRepair true true = true := by decide
example : facilityRepair true false = false := by decide

/- 原文
第四十一条　违反本条例第三十五条规定，损害城市绿地、树木和绿化设施的，由综合行政执法部门责令停止违法行为，限期改正，逾期不改正的，按照下列规定给予处罚：
（一）违反第一项规定，情节轻微的，给予批评教育；拒不改正的，处以警告或者20元罚款；
（二）违反第二项、第三项、第四项、第五项规定，情节轻微的，处以100元以上500元以下罚款；情节严重的，处以500元以上1000元以下罚款；
（三）违反第六项规定，情节轻微的，处以100元以上500元以下罚款；情节严重的，处以500元以上1000元以下罚款；造成树木死亡的，按照擅自砍伐树木的规定予以处罚。
前款违法行为，造成损失的，应当依法承担赔偿责任。
-/

/- 第二项至第五项的罚款区间。责令停止、限期改正后逾期未改的，轻微和严重档适用各自的闭区间。 -/
def greeningFineRange (overdue serious : Bool) (yuan : Nat) : Bool := overdue && (if serious then decide (500 ≤ yuan ∧ yuan ≤ 1000) else decide (100 ≤ yuan ∧ yuan ≤ 500))

theorem greeningFineRangeTest : greeningFineRange true false 100 = true := by decide

example : greeningFineRange true false 100 = true := by decide
example : greeningFineRange true true 499 = false := by decide

/- 原文
第四十二条　城市绿化行政主管部门和其他有关部门及其工作人员违反本条例规定，在城市绿化规划、建设、保护或者管理工作中玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，对直接责任的主管人员和其他直接责任人员依法给予处分。
-/

/- 直接责任人员处分。城市绿化部门等在相关工作中存在所列失职等行为、尚不构成犯罪时，对直接责任人员依法处分。 -/
def greeningDiscipline (direct neglect abuse favoritism crime : Bool) : Bool := direct && (neglect || abuse || favoritism) && !crime

theorem greeningDisciplineTest : greeningDiscipline true true false false false = true := by decide

example : greeningDiscipline true true false false false = true := by decide
example : greeningDiscipline true true false false true = false := by decide

end LocalLaw.«贵州省».«遵义市».«遵义市城市绿化条例»
