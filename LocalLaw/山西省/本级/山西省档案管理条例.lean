import Std

/- 《山西省档案管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-04-01，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
-/

namespace LocalLaw.«山西省».«本级».«山西省档案管理条例»

/- 原文
第二十条　档案馆应当根据职责权限和馆藏档案实际，会同档案形成单位或者移交单位依法确定延期向社会开放的档案目录，并报同级档案主管部门审核。
-/

/- 延期开放目录的确定与报审。档案馆应结合职责权限和馆藏实际，会同形成或移交单位依法确定目录，再报同级档案主管部门审核 -/
def deferredListRequirements (withinDuties reflectsHoldings formationUnit transferUnit
    lawfullyDetermined submittedToPeerAuthority : Prop) : Prop :=
  withinDuties ∧ reflectsHoldings ∧ (formationUnit ∨ transferUnit) ∧
    lawfullyDetermined ∧ submittedToPeerAuthority

theorem deferredListRequiresConsultation {withinDuties reflectsHoldings formationUnit transferUnit
    lawfullyDetermined submittedToPeerAuthority : Prop}
    (h : deferredListRequirements withinDuties reflectsHoldings formationUnit transferUnit
      lawfullyDetermined submittedToPeerAuthority) :
    formationUnit ∨ transferUnit :=
  h.2.2.1

example : deferredListRequirements True True False True True True := by
  simp [deferredListRequirements]
example : ¬ deferredListRequirements True True True False True False := by
  simp [deferredListRequirements]

/- 原文
第三十六条　违反本条例规定，擅自改变档案馆馆舍的建筑功能和用途的，由县级以上档案主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 擅自改变档案馆馆舍建筑功能和用途后的处理。擅自改变的由县级以上档案主管部门责令限期改正，逾期未改正时依法处分直接负责的主管人员和其他直接责任人员 -/
def correctionOrderGround (unauthorizedChange : Prop) : Prop :=
  unauthorizedChange

def disciplinaryGround (unauthorizedChange notCorrectedByDeadline : Prop) : Prop :=
  correctionOrderGround unauthorizedChange ∧ notCorrectedByDeadline

theorem disciplinaryGroundImpliesCorrectionGround {unauthorizedChange notCorrectedByDeadline : Prop}
    (h : disciplinaryGround unauthorizedChange notCorrectedByDeadline) :
    correctionOrderGround unauthorizedChange :=
  h.1

example : disciplinaryGround True True := by
  simp [disciplinaryGround, correctionOrderGround]
example : ¬ disciplinaryGround True False := by
  simp [disciplinaryGround, correctionOrderGround]

end LocalLaw.«山西省».«本级».«山西省档案管理条例»
