import Std

/- 《新乡市卫河保护条例》
新乡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市卫河保护条例»

/- 原文
第一条　为了加强卫河流域生态环境保护，防御、减轻洪涝灾害，推动高质量发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的洪涝风险。防御和减轻洪涝灾害均属于立法目的 -/
def floodProtectionPurpose (prevention mitigation : Bool) : Bool :=
  prevention && mitigation

theorem floodProtectionPurposeVerified (prevention : Bool) :
    floodProtectionPurpose prevention false = false := by cases prevention <;> rfl

example : floodProtectionPurpose true true = true := by decide
example : floodProtectionPurpose true false = false := by decide

/- 原文
第七条　市、卫河流域县级人民政府应当运用网络技术和科技手段，在卫河主要支流汇入口、水库、大坝、入河排污口以及行政区划交界断面等场所设置视频监控、在线监测等设备，提高水情、水质监管能力，促进卫河流域精细化、智能化管理。
-/

/- 入河排污口的水质监测职责。市或流域县级人民政府在入河排污口设置在线监测等设备 -/
def outfallMonitoringApplies (competentGovernment riverOutfall : Bool) : Bool :=
  competentGovernment && riverOutfall

theorem outfallMonitoring (riverOutfall : Bool) : outfallMonitoringApplies true riverOutfall = riverOutfall := rfl

example : outfallMonitoringApplies true true = true := by decide
example : outfallMonitoringApplies false true = false := by decide

/- 原文
第十七条　市、卫河流域县级司法机关应当与毗邻的同级司法机关协同，建立健全卫河保护工作的司法协作机制，共同预防和惩治破坏流域生态保护和灾害防治等各类违法犯罪活动。
-/

/- 横向司法协作。市或流域县级司法机关与毗邻的同级司法机关建立卫河保护协作机制 -/
def judicialCooperationApplies (adjacent sameLevel : Bool) : Bool :=
  adjacent && sameLevel

theorem judicialCooperation (sameLevel : Bool) : judicialCooperationApplies true sameLevel = sameLevel := rfl

example : judicialCooperationApplies true true = true := by decide
example : judicialCooperationApplies false true = false := by decide

/- 原文
第三十二条　市、卫河流域县级人民政府应当制定本行政区域的突发生态环境事件应急预案并按照规定备案。
可能发生水污染事故的企业事业单位，应当制定有关水污染事故的应急预案，并定期组织演练。
生产、经营、储存、运输危险化学品的企业事业单位，应当采取必要措施，防止在处理安全生产事故过程中产生的可能严重污染水体的消防废物直接排入卫河。
-/

/- 突发生态环境事件应急预案备案。市或流域县级人民政府制定本行政区域预案并依规定备案 -/
def environmentalPlanFilingApplies (competentGovernment localEmergencyPlan : Bool) : Bool :=
  competentGovernment && localEmergencyPlan

theorem environmentalPlanFiling (localEmergencyPlan : Bool) : environmentalPlanFilingApplies true localEmergencyPlan = localEmergencyPlan := rfl

example : environmentalPlanFilingApplies true true = true := by decide
example : environmentalPlanFilingApplies false true = false := by decide

/- 原文
第三十四条　有条件的工业园区、城镇和农村建设生活污水处理设施时，应当配套建设尾水湿地，通过水生植物和微生物作用等净化水质、修复水生态环境。
-/

/- 污水设施配套建设。具备条件的地区建设生活污水处理设施时配建尾水湿地 -/
def tailwaterWetlandApplies (eligibleArea buildsWastewaterFacility : Bool) : Bool :=
  eligibleArea && buildsWastewaterFacility

theorem tailwaterWetland (buildsWastewaterFacility : Bool) : tailwaterWetlandApplies true buildsWastewaterFacility = buildsWastewaterFacility := rfl

example : tailwaterWetlandApplies true true = true := by decide
example : tailwaterWetlandApplies false true = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市卫河保护条例»
