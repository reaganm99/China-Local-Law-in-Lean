import Std

/- 《内蒙古自治区水工程管理保护办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2012-03-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区水工程管理保护办法»

/- 原文
第九条　水工程管理范围内的土地权属确定后，由旗县级以上人民政府发给水工程管理单位土地使用证书，水工程管理单位应当制图划界，树立标志。
各级水行政主管部门应当将本行政区域内的水工程的分布及其管理范围、保护范围和有关情况通报同级土地、环保、公安、农业、畜牧、林业、交通、地矿、电力、城建及其他有关部门，并在水工程所在地公告。
-/

/- 首款所列管理范围内土地权属确定后的手续。土地权属确定后，旗县级以上人民政府向管理单位发证，管理单位应制图划界并树立标志。 -/
def landFormalitiesComplete
    (certificateFromQualifiedGovernment mapAndBoundary markers : Bool) : Bool :=
  certificateFromQualifiedGovernment && mapAndBoundary && markers

theorem certificateDoesNotCompleteManagementWork (mapAndBoundary markers : Bool) :
    landFormalitiesComplete true mapAndBoundary markers = true ↔
      mapAndBoundary = true ∧ markers = true := by
  cases mapAndBoundary <;> cases markers <;> decide

example : landFormalitiesComplete true true true = true := by decide
example : landFormalitiesComplete true false true = false := by decide
example : landFormalitiesComplete true true false = false := by decide

/- 原文
第十三条　在水工程保护范围内爆破、采石、采砂、挖筑鱼塘、打井、考古挖掘、采矿、排污、兴建地下工程，须经旗县级以上水行政主管部门批准，并应当采取相应的净化和安全保护措施方可以进行。
-/

/- 水工程保护范围内的考古挖掘。考古挖掘须经旗县级以上水行政主管部门批准，并采取相应的净化和安全保护措施。 -/
def protectedAreaArchaeologyAllowed
    (authorityApproval purificationMeasures protectiveMeasures : Bool) : Bool :=
  authorityApproval && purificationMeasures && protectiveMeasures

theorem archaeologicalExcavationRequiresAllConditions
    (authorityApproval purificationMeasures protectiveMeasures : Bool) :
    protectedAreaArchaeologyAllowed authorityApproval purificationMeasures protectiveMeasures = true ↔
      authorityApproval = true ∧ purificationMeasures = true ∧ protectiveMeasures = true := by
  cases authorityApproval <;> cases purificationMeasures <;> cases protectiveMeasures <;> decide

example : protectedAreaArchaeologyAllowed true true true = true := by decide
example : protectedAreaArchaeologyAllowed true true false = false := by decide
example : protectedAreaArchaeologyAllowed false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区水工程管理保护办法»
