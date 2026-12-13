import Std

/- 《浏阳河管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
-/

namespace LocalLaw.«湖南省».«长沙市».«浏阳河管理条例»

/- 原文
第三条　浏阳河的管理应遵循全面规划，综合防治，统一管理，分级负责，服从防洪，合理利用的原则。
-/

/- 浏阳河管理原则。六项原则须同时落实。 -/
def principles (planning prevention unified graded flood rational : Bool) : Bool :=
  planning && prevention && unified && graded && flood && rational
theorem comprehensivePlanningRequired : principles false true true true true true = false := rfl
example : principles true true true true true true = true := rfl
example : principles true true true true false true = false := rfl

/- 原文
第六条　浏阳河流域应保护自然植被，涵养水源，营造护岸林带，防治水土流失，改善生态环境。
-/

/- 浏阳河流域生态保护。在流域内五项生态保护措施均适用。 -/
def meetsDuties (inBasin vegetation sources bankForest erosion ecology : Bool) : Bool :=
  !inBasin || (vegetation && sources && bankForest && erosion && ecology)
theorem waterConservationRequired : meetsDuties true true false true true true = false := rfl
example : meetsDuties true true true true true true = true := rfl
example : meetsDuties true true true false true true = false := rfl

/- 原文
第八条　严格执行国家关于防治地表水污染的规定，禁止向浏阳河倾倒和排放油、酸、碱类等有毒有害物质和工业废渣、垃圾及其他废弃物。
-/

/- 向浏阳河倾倒和排放。向浏阳河倾倒或排放条文所列有毒有害物质或废弃物均被禁止。 -/
def prohibited (intoRiver dumping discharging toxic industrialSlag garbage otherWaste : Bool) : Bool :=
  intoRiver && (dumping || discharging) && (toxic || industrialSlag || garbage || otherWaste)
theorem garbageDumpingProhibited : prohibited true true false false false true false = true := rfl
example : prohibited true false true false true false false = true := rfl
example : prohibited false true false false false true false = false := rfl

/- 原文
第九条　浏阳河的河道管理范围：有堤防的河道为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区，两岸堤防及护堤地。无堤防的河道以历史最高洪水位或者设计洪水位确定。
-/

/- 浏阳河河道管理范围。有堤防时识别两岸堤防之间的列举区域及堤防、护堤地。无堤防时依据依法采用的洪水位界线。 -/
def inRange (embanked betweenListed embankment protectionLand withinApplicableFloodLine : Bool) : Bool :=
  if embanked then betweenListed || embankment || protectionLand else withinApplicableFloodLine
theorem embankmentProtectionLandIncluded : inRange true false false true false = true := rfl
example : inRange false false false false true = true := rfl
example : inRange true false false false true = false := rfl

/- 原文
第十四条　浏阳河沿岸各级人民政府应加强对浏阳河渔业和其他水生资源的管理。禁止在河内使用毒品、炸药及禁用渔具非法捕捞水生动物。
-/

/- 沿岸政府水生资源管理职责。对沿岸各级人民政府同时检查渔业和其他水生资源管理。 -/
def meetsManagementDuty (riparianGovernment fisheries otherAquaticResources : Bool) : Bool :=
  !riparianGovernment || (fisheries && otherAquaticResources)
theorem otherAquaticResourcesRequired : meetsManagementDuty true true false = false := rfl
example : meetsManagementDuty true true true = true := rfl
example : meetsManagementDuty true false true = false := rfl

/- 原文
第十七条　在堤防管理范围内，禁止建房、爆破、钻探、开渠、打井、挖窑、取土、葬坟、挖筑鱼塘、存放物料、开采地下资源、进行考古发掘以及开展集市贸易等危及堤防安全的行为。
-/

/- 堤防管理范围内的土地使用限制。检查管理范围内建房、挖筑鱼塘、存放物料和集市贸易。 -/
def prohibitedLandUse (managed building pond storage market : Bool) : Bool :=
  managed && (building || pond || storage || market)
theorem marketInManagedAreaProhibited : prohibitedLandUse true false false false true = true := rfl
example : prohibitedLandUse true false true false false = true := rfl
example : prohibitedLandUse false false false false true = false := rfl

end LocalLaw.«湖南省».«长沙市».«浏阳河管理条例»
