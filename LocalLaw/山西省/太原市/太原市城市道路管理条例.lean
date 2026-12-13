import Std

/- 《太原市城市道路管理条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128713cad2f54
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市道路管理条例»

/- 原文
第七条　城市道路建设与各类管线敷设应当同步规划、同步实施，有条件的应当同步建设公共管线走廊。
-/

/- 城市道路建设和管线敷设。应同步规划和实施，具备条件时还应同步建设公共管线走廊。 -/
def coordinatedRoadWorks (planning implementation feasible corridor : Bool) : Bool :=
  planning && implementation && (!feasible || corridor)

theorem corridorRequiredWhenFeasible :
    coordinatedRoadWorks true true true false = false := by decide

example : coordinatedRoadWorks true true false false = true := by decide
example : coordinatedRoadWorks true false true true = false := by decide

/- 原文
第二十一条　挖掘城市道路遇地下设施时，建设单位应当采取保护措施，不得擅自移动、损坏，并及时报告市城市道路主管部门。
-/

/- 挖掘城市道路遇地下设施。遇地下设施时，建设单位采取保护措施，避免擅自移动或损坏，并及时报告市城市道路主管部门。 -/
def roadExcavationFacilityDuties
    (encountered protectionTaken unauthorizedMove damaged promptReport : Bool) : Bool :=
  !encountered || (protectionTaken && !unauthorizedMove && !damaged && promptReport)

theorem reportRequiredAfterFindingFacility :
    roadExcavationFacilityDuties true true false false false = false := by decide

example : roadExcavationFacilityDuties true true false false true = true := by decide
example : roadExcavationFacilityDuties true true true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市城市道路管理条例»


/- 《太原市城市道路管理条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128713cad2f54
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市道路管理条例».Extra6

/- 原文
第六条　城市道路的建设资金采取政府投资、国内外贷款、受益者出资及其他方式筹集。
-/

/- 全文。城市道路建设资金来自政府投资、国内外贷款、受益者出资及其他方式。 -/
def urbanRoadFunding6 (urbanRoadConstruction governmentInvestment domesticForeignLoans beneficiaryFunding otherMethod : Bool) : Bool := urbanRoadConstruction && (governmentInvestment || domesticForeignLoans || beneficiaryFunding || otherMethod)
theorem urbanRoadFunding6Positive : urbanRoadFunding6 true false true false false = true := rfl
example : urbanRoadFunding6 true false true false false = true := rfl
example : urbanRoadFunding6 false false true false false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市城市道路管理条例».Extra6
