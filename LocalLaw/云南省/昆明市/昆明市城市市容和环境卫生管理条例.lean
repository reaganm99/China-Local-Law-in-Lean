import Std

/- 《昆明市城市市容和环境卫生管理条例》
昆明市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-09-30
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市城市市容和环境卫生管理条例»

/- 原文
第一条　为了加强城市市容和环境卫生管理，创建整洁、优美、文明的城市环境，保障公民身体健康，促进社会主义物质文明和精神文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国行政处罚法》、国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列明加强管理、建设整洁优美文明的城市环境、保障身体健康和促进两个文明建设的目的 -/
def appearanceAims (management : Bool) (urbanEnvironment : Bool) (publicHealth : Bool) (materialCivilization : Bool) (culturalCivilization : Bool) : Bool := management && urbanEnvironment && publicHealth && materialCivilization && culturalCivilization

theorem appearanceAimsAll : appearanceAims true true true true true = true := by decide

example : appearanceAims false true true true true = false := by decide
example : appearanceAims true true true true true = true := by decide

/- 原文
第三条　城市市容和环境卫生管理工作坚持统一领导、分级负责、属地管理、社会监督与公众参与相结合的原则。
-/

/- 管理原则。同时体现统一领导、分级负责、属地管理、社会监督和公众参与 -/
def managementPrinciples (centralLeadership : Bool) (tieredResponsibility : Bool) (localAdministration : Bool) (socialOversight : Bool) (publicParticipation : Bool) : Bool := centralLeadership && tieredResponsibility && localAdministration && socialOversight && publicParticipation

theorem managementPrinciplesAll : managementPrinciples true true true true true = true := by decide

example : managementPrinciples false true true true true = false := by decide
example : managementPrinciples true true true true true = true := by decide

/- 原文
第十四条　城市临街单位和个人应当做到：
（一）店面整洁有序，店面招牌按照规定设置，无店外经营、乱摆摊点、乱堆乱放、乱停车辆；
（二）门前区域无烟头、纸屑、果皮、积水、污渍，无乱涂乱画、喷涂小广告等行为；
（三）门前绿地内无倾倒垃圾、摊晒衣物、堆放物料，无在树木上拴挂物品、倚树盖房搭棚等行为。
-/

/- 临街单位和个人的义务。同时检查门面秩序和招牌、门前地面卫生和涂写、门前绿地卫生和树木使用 -/
def frontageCompliance (orderlyFront : Bool) (lawfulSign : Bool) (noOutdoorDisorder : Bool) (cleanEntrance : Bool) (noGraffiti : Bool) (noGreenSpaceMisuse : Bool) (noTreeMisuse : Bool) : Bool := orderlyFront && lawfulSign && noOutdoorDisorder && cleanEntrance && noGraffiti && noGreenSpaceMisuse && noTreeMisuse

theorem frontageComplianceAll : frontageCompliance true true true true true true true = true := by decide

example : frontageCompliance false true true true true true true = false := by decide
example : frontageCompliance true true true true true true true = true := by decide

/- 原文
第二十五条　城市环境卫生清扫保洁的管理，按下列分工负责：
（一）城市道路，由辖区城市管理部门负责；
（二）居住区及周边街、巷，由街道办事处或者居住区管理部门负责；
（三）桥梁、隧道、高速公路、城市快速路、轨道交通、铁路由经营管理单位负责；
（四）文化、体育、娱乐、游览、公园、机场、车站、码头等公共场所，由管理单位负责；
（五）建设工地由建设单位负责，整治土地、建设用地由土地使用权单位负责；
（六）商业区、集贸市场由经营管理单位负责；
（七）公共厕所、垃圾中转站及其他公共环境卫生设施由管理单位负责；
（八）各机关、团体、企业、事业单位的卫生责任区，由各单位负责。
-/

/- 环境卫生清扫保洁分工。按地点分配管理主体，居住区及周边街巷可由街道办或居住区管理部门负责 -/
inductive CleaningSite where
  | road | residential | transport | publicVenue | construction | land
  | commercial | sanitation | institutional

inductive CleaningManager where
  | districtCityManagement | streetOffice | residentialAdministration
  | operator | venueAdministration | developer | landUseRightHolder | institution
  deriving DecidableEq

def cleaningManagers : CleaningSite → List CleaningManager
  | .road => [.districtCityManagement]
  | .residential => [.streetOffice, .residentialAdministration]
  | .transport => [.operator]
  | .publicVenue => [.venueAdministration]
  | .construction => [.developer]
  | .land => [.landUseRightHolder]
  | .commercial => [.operator]
  | .sanitation => [.venueAdministration]
  | .institutional => [.institution]

theorem residentialCleaningAlternatives :
    cleaningManagers .residential = [.streetOffice, .residentialAdministration] := rfl

example : CleaningManager.landUseRightHolder ∈ cleaningManagers .land := by decide
example : CleaningManager.landUseRightHolder ∉ cleaningManagers .construction := by decide

/- 原文
第四十一条　侮辱、殴打城市市容和环境卫生工作者的，由公安机关依法处罚。
-/

/- 法定处罚机关。对侮辱、殴打市容环境卫生工作者的行为，由公安机关依法处罚 -/
def policePenaltyApplies (insultedWorker assaultedWorker : Bool) : Bool :=
  insultedWorker || assaultedWorker

theorem insultingWorkerTriggersPolicePenalty : policePenaltyApplies true false = true := rfl

example : policePenaltyApplies false true = true := by decide
example : policePenaltyApplies false false = false := by decide

/- 原文
第四十三条　城市市容和环境卫生执法人员在工作中玩忽职守、徇私舞弊、滥用职权的，由其所在单位、上级主管部门或者监察机关依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 执法人员责任。对玩忽职守、徇私舞弊、滥用职权的依法给予处分，构成犯罪的依法追究刑事责任 -/
def enforcementAccountability (dereliction favoritism abuse constitutesCrime : Bool) :
    Bool × Bool :=
  let misconduct := dereliction || favoritism || abuse
  (misconduct, misconduct && constitutesCrime)

theorem criminalAbuseTriggersBoth :
    enforcementAccountability false false true true = (true, true) := rfl

example : enforcementAccountability false true false false = (true, false) := by decide
example : enforcementAccountability false false false false = (false, false) := by decide

/- 原文
第四十五条　本条例以面积为单位进行处罚的，不足一平方米按一平方米计算；以体积为单位进行处罚的，不足一立方米按一立方米计算。
-/

/- 面积和体积的处罚计算单位。输入以百分之一平方米或立方米表示，未达一单位时按一单位计 -/
def penaltyHundredths (quantity : Nat) : Nat := max 100 quantity

theorem belowOnePenaltyUnit : penaltyHundredths 99 = 100 := by decide

example : penaltyHundredths 100 = 100 := by decide
example : penaltyHundredths 101 = 101 := by decide

end LocalLaw.«云南省».«昆明市».«昆明市城市市容和环境卫生管理条例»
