import Std

/- 《洛阳市燃气管理条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2015-12-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市燃气管理条例»

/- 原文
第三条　市、县(市）人民政府应当加强对燃气工作的领导，将燃气事业的建设和发展纳入国民经济和社会发展规划，加大燃气建设投入，建立工作协调机制、燃气应急储备制度和燃气事故应急处置机制，及时处理燃气管理中的重大事项。
-/

/- 市及县级政府燃气工作职责。市、县及县级市政府应加强领导，把燃气建设和发展纳入国民经济和社会发展规划，加大投入，建立协调、应急储备和事故应急处置机制，并及时处理重大事项。仅建模制度建立义务。 -/
def gasGovernanceComplete (leadership planning investment coordination
    reserveSystem accidentResponseSystem timelyHandling : Bool) : Bool :=
  leadership && planning && investment && coordination &&
    reserveSystem && accidentResponseSystem && timelyHandling

theorem gasGovernanceRequiresPlanning :
    gasGovernanceComplete true false true true true true true = false := by decide

example : gasGovernanceComplete true true true true true true true = true := by decide
example : gasGovernanceComplete true true true false true true true = false := by decide

/- 原文
第四十六条　违反本条例规定，县级以上人民政府及其燃气管理部门和其他有关部门工作人员在燃气管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 燃气管理失职的处分及刑事责任。县级以上政府、燃气管理部门及其他有关部门工作人员有玩忽职守、滥用职权或徇私舞弊行为的，对直接负责主管人员和其他直接责任人员依法给予处分，构成犯罪时追究刑事责任。 -/
inductive GasOfficialMisconduct where
  | neglect | abuse | favoritism

def gasOfficialLiability (coveredStaff directlyResponsible : Bool)
    (misconduct : Option GasOfficialMisconduct) (criminal : Bool) : Bool × Bool :=
  let discipline := coveredStaff && directlyResponsible && misconduct.isSome
  (discipline, discipline && criminal)

theorem gasMisconductCrimeAddsCriminalLiability :
    gasOfficialLiability true true (some .favoritism) true = (true, true) := by decide

example : gasOfficialLiability true true (some .abuse) false = (true, false) := by decide
example : gasOfficialLiability true false (some .neglect) true = (false, false) := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市燃气管理条例»
