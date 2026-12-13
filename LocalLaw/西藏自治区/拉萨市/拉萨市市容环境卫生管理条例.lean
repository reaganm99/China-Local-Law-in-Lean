import Std

/- 《拉萨市市容环境卫生管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-04-02
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市市容环境卫生管理条例»

/- 原文
第三条　市容环境卫生工作实行统一领导、分级负责、部门管理、公众参与、社会监督相结合的原则。
-/

/- 说明：原文所列条件。市容环境卫生管理结合统一领导、分级负责、部门管理、公众参与和社会监督 -/
def followsManagementPrinciples (leadership levels departments publicParticipation oversight : Bool) : Bool := leadership && levels && departments && publicParticipation && oversight

theorem publicParticipationIsRequired : followsManagementPrinciples true true true false true = false := by decide

example : followsManagementPrinciples true true true true true = true := by decide
example : followsManagementPrinciples true false true true true = false := by decide

/- 原文
第五条　市、县（区）城市管理执法部门按照职责，依照本条例对市容环境卫生违法行为实施行政处罚。
-/

/- 说明：原文所列条件。市县区城管执法部门依照条例在职责范围内实施行政处罚 -/
def canImposePenalty (cityOrCountyDepartment assignedDuty underOrdinance : Bool) : Bool := cityOrCountyDepartment && assignedDuty && underOrdinance

theorem penaltyRequiresAssignedDuty : canImposePenalty true false true = false := by decide

example : canImposePenalty true true true = true := by decide
example : canImposePenalty false true true = false := by decide

/- 原文
第四十四条　产生工业垃圾、医用垃圾以及易燃、易爆、剧毒、放射性等有毒、有害废弃物的，相关单位和个人应当按照国家有关规定妥善处置，不得混入生活垃圾收集站和垃圾消纳场所。
-/

/- 说明：原文所列条件。工业垃圾不得混入生活垃圾收集站或垃圾消纳场所 -/
def industrialWasteComplies (industrialWaste keptOutOfDomesticSites : Bool) : Bool := !industrialWaste || keptOutOfDomesticSites

theorem industrialWasteRequiresSeparation : industrialWasteComplies true false = false := by decide

example : industrialWasteComplies true true = true := by decide
example : industrialWasteComplies true false = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市市容环境卫生管理条例»
