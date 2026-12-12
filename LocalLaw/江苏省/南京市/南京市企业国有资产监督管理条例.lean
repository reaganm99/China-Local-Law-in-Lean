import Std

/- 《南京市企业国有资产监督管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2015-07-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
-/

namespace LocalLaw.«江苏省».«南京市».«南京市企业国有资产监督管理条例»

/- 原文
第十二条　国有及国有控股企业管理者实行任期制，每届任期三年。国有独资公司的董事长、总经理在同一职位任职一般不得超过三届，监事会主席和总会计师在同一职位任职一般不得超过两届。
-/

/- 国有及国有控股企业管理者的任期和国有独资公司的同岗届数。每届任期三年。国有独资公司的董事长、总经理同岗通常至多三届，监事会主席、总会计师通常至多两届。 -/
inductive Position where
  | chair | generalManager | supervisoryChair | chiefAccountant

def ordinaryTermLimit : Position → Nat
  | .chair | .generalManager => 3
  | .supervisoryChair | .chiefAccountant => 2

def ordinaryTenure (position : Position) (yearsPerTerm terms : Nat) : Bool :=
  decide (yearsPerTerm = 3) && decide (terms ≤ ordinaryTermLimit position)

theorem threeTermsAllowedForChairButNotChiefAccountant :
    ordinaryTenure .chair 3 3 = true ∧ ordinaryTenure .chiefAccountant 3 3 = false := by
  decide

example : ordinaryTenure .supervisoryChair 3 2 = true := by decide
example : ordinaryTenure .generalManager 4 2 = false := by decide

/- 原文
第十七条　国有及国有控股企业就重大事项作出决策前，应当充分论证，按照法律、法规和企业章程规定履行经理办公会、董事会、股东会（股东大会）等程序，并记录参会人员意见，经签名确认后存档。监事会主席或者监事应当列席前述会议。
-/

/- 国有及国有控股企业重大事项的决策程序。决策前须充分论证并履行适用的会议程序，记录参会人员意见，经签名确认后存档，且须有监事会主席或监事列席。 -/
structure MajorDecisionRecord where
  evaluated : Bool
  requiredMeetingsHeld : Bool
  opinionsRecorded : Bool
  opinionsSignedBeforeFiling : Bool
  opinionsFiled : Bool
  supervisoryChairAttended : Bool
  supervisorAttended : Bool

def decisionProcedureMet (record : MajorDecisionRecord) : Bool :=
  record.evaluated && record.requiredMeetingsHeld && record.opinionsRecorded &&
    record.opinionsSignedBeforeFiling && record.opinionsFiled &&
    (record.supervisoryChairAttended || record.supervisorAttended)

theorem absenceOfBothSupervisoryRolesFails (record : MajorDecisionRecord)
    (chairAbsent : record.supervisoryChairAttended = false)
    (supervisorAbsent : record.supervisorAttended = false) :
    decisionProcedureMet record = false := by
  simp [decisionProcedureMet, chairAbsent, supervisorAbsent]

example : decisionProcedureMet ⟨true, true, true, true, true, false, true⟩ = true := by decide
example : decisionProcedureMet ⟨true, true, true, false, true, true, false⟩ = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市企业国有资产监督管理条例»
