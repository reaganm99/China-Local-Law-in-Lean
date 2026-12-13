import Std

/- 《乌海市黄河河道保护和管理条例》
乌海市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市黄河河道保护和管理条例»

/- 原文
第二十五条　各级总河长是本行政区域内河长制工作第一责任人，负责河长制工作的组织领导、决策部署和监督检查，统筹解决河长制工作任务落实中的重大问题。
各级河长应当分级分段做好责任河道的管理工作，协调和督促有关部门和单位以及下一级河长履行职责。
-/

/- 总河长及河长职责。分别核对总河长统筹职责与责任河段管理职责。 -/
def chiefDutiesMet (leads plans checks resolves : Bool) : Bool :=
  leads && plans && checks && resolves

def sectionDutiesMet (manages coordinates supervises : Bool) : Bool :=
  manages && coordinates && supervises

theorem riverChiefDutiesIncludeOversightAndCoordination
    (leads plans checks resolves manages coordinates supervises : Bool)
    (hchief : chiefDutiesMet leads plans checks resolves = true)
    (hsection : sectionDutiesMet manages coordinates supervises = true) :
    checks = true ∧ coordinates = true := by
  simp only [chiefDutiesMet, sectionDutiesMet, Bool.and_eq_true] at hchief hsection
  exact ⟨hchief.1.2, hsection.1.2⟩

example : chiefDutiesMet true true true true = true ∧
    sectionDutiesMet true true true = true := by decide
example : chiefDutiesMet true true false true = false ∧
    sectionDutiesMet true false true = false := by decide

/- 原文
第二十六条　市、区人民政府应当建立由水行政、公安、生态环境、自然资源、农牧、住房和城乡建设、交通运输等部门共同参与、协同配合、信息共享的联合执法机制，定期组织开展联合巡查，按照各自职责协同查处影响堤防护岸安全、阻碍行洪排涝畅通、损害河道生态环境等违法行为。
-/

/- 联合执法机制。核对共同参与、协同配合、信息共享、定期联合巡查和按职责协同查处。 -/
def jointEnforcementMet
    (participation coordination sharing inspections enforcement : Bool) : Bool :=
  participation && coordination && sharing && inspections && enforcement

theorem jointEnforcementRequiresPeriodicInspections
    (participation coordination sharing enforcement : Bool) :
    jointEnforcementMet participation coordination sharing false enforcement = false := by
  simp [jointEnforcementMet]

example : jointEnforcementMet true true true true true = true := by decide
example : jointEnforcementMet true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市黄河河道保护和管理条例»
