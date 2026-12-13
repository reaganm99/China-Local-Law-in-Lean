import Std

/- 《淄博市地下管线管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2016-11-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市地下管线管理条例»

/- 原文
第四十条　在地下综合管廊建成区域，除因技术要求无法纳入综合管廊的管线外，各类管线应当全部纳入地下综合管廊，不得在地下综合管廊以外建设管线。
-/

/- 已建成地下综合管廊区域的管线纳入义务。区域已建成综合管廊且管线未因技术要求无法纳入时，应将该管线纳入管廊。 -/
def corridorInclusionRequired (corridorBuilt technicallyExcluded : Bool) : Bool :=
  corridorBuilt && !technicallyExcluded
theorem technicalExceptionRemovesCorridorDuty :
    corridorInclusionRequired true true = false := by decide
example : corridorInclusionRequired true false = true := by decide
example : corridorInclusionRequired false false = false := by decide

/- 原文
第五十三条　本章规定的行政处罚，依照集中行使行政处罚权有关规定应当由城市管理和行政执法部门处罚的，由城市管理和行政执法部门实施处罚。
-/

/- 集中行使行政处罚权时的实施机关。本章规定的处罚依集中行使行政处罚权规定应由城市管理和行政执法部门处罚的，由该部门实施。 -/
def urbanManagementImplementsPenalty (penaltyInChapter assignedUnderCentralization : Bool) : Bool :=
  penaltyInChapter && assignedUnderCentralization
theorem centralizedAssignmentDeterminesEnforcer :
    urbanManagementImplementsPenalty true true = true := by decide
example : urbanManagementImplementsPenalty true false = false := by decide
example : urbanManagementImplementsPenalty false true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市地下管线管理条例»
