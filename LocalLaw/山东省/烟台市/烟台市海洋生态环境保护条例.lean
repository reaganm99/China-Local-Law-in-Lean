import Std

/- 《烟台市海洋生态环境保护条例》
烟台市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市海洋生态环境保护条例»

/- 原文
第四条　生态环境部门负责本行政区域内海洋生态环境监督管理工作，负责组织海洋生态环境调查、监测、监视、评价和科学研究，并负责本行政区域内防治陆源污染物以及海岸工程、海洋工程建设项目、海洋倾倒废弃物对海洋污染损害的生态环境保护工作。
自然资源和规划部门负责组织划定生态保护红线，负责本市行政区域内各类自然保护地、湿地的保护、修复和监督管理工作。
海洋发展和渔业部门对本行政区域内的海岸带保护工作实施指导、协调和监督，组织实施海域、海岛、海岸线的保护、修复与管理工作，负责渔港水域内非军事船舶和渔港水域外渔业船舶污染海洋环境的监督管理，负责保护海洋渔业水域生态环境工作和海水养殖造成海洋环境污染防治工作，并按照职责调查处理渔业污染事故。
发展改革、财政、城市管理、交通运输、水利、农业农村、应急、海事、海警等部门和单位应当依法按照各自职责，相互配合，共同做好海洋生态环境保护相关工作。
-/

/- 前两款职责分工。生态环境部门负责海洋生态环境监督管理，自然资源和规划部门负责组织划定生态保护红线。 -/
def firstTwoDepartments (task : Nat) : Option Nat := if task == 0 then some 0 else if task == 1 then some 1 else none
theorem planningHandlesEcologicalRedLine : firstTwoDepartments 1 = some 1 := by decide
example : firstTwoDepartments 0 = some 0 := by decide
example : firstTwoDepartments 1 ≠ some 0 := by decide

/- 原文
第三十条　海水养殖应当按照养殖水域滩涂规划划定的养殖区域，科学确定养殖密度和养殖规模，合理投饵、投饲、投药，及时规范收集处理固体废物，防止造成海洋生态环境的损害。
-/

/- 规划区域要求。海水养殖应当位于养殖水域滩涂规划划定的养殖区域。 -/
def meetsAquacultureAreaRequirement (zone designatedZone : Nat) : Bool := zone == designatedZone
theorem cultureOutsidePlannedZonesFails : meetsAquacultureAreaRequirement 1 2 = false := by decide
example : meetsAquacultureAreaRequirement 2 2 = true := by decide
example : meetsAquacultureAreaRequirement 3 2 = false := by decide

/- 原文
第四十二条　船舶发生海难事故，造成或者可能造成海洋环境重大污染损害的，由海事管理机构依法采取强制清除、打捞或者拖航等应急处置措施，避免或者减少污染损害。属于渔港水域内非军事船舶和渔港水域外渔业船舶的，由海洋发展和渔业部门依法进行处理。
因处理海难事故产生的费用，依法应当由肇事船舶所有者或者经营者承担的，船舶所有者或者经营者应当及时缴清；未缴清或者未提供相应担保的，不得开航。
-/

/- 第一款处理机关。渔港内非军事船舶和渔港外渔业船舶在符合重大污染损害条件时由海洋发展和渔业部门处理。 -/
def incidentAuthority (majorPollution inFishingPort nonMilitary fishingVessel : Bool) : Option Nat := if majorPollution then if (inFishingPort && nonMilitary) || (!inFishingPort && fishingVessel) then some 1 else some 0 else none
theorem fisheryAgencyHandlesFishingVesselOutsidePort : incidentAuthority true false true true = some 1 := by decide
example : incidentAuthority true true true false = some 1 := by decide
example : incidentAuthority false true true false = none := by decide

end LocalLaw.«山东省».«烟台市».«烟台市海洋生态环境保护条例»
