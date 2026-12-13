import Std

/- 《山西省民用建筑节能条例》
山西省人民代表大会常务委员会 · 索引公布日 2008-09-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
-/

namespace LocalLaw.«山西省».«本级».«山西省民用建筑节能条例»

/- 原文
第十二条　设区的市、县（市、区）人民政府城乡规划主管部门下达的民用建设工程项目规划设计条件，应当包含节能、节地、节材等民用建筑节能指标。
设区的市、县（市、区）城乡规划主管部门依法对民用建筑进行规划审查，应当对其设计方案是否符合民用建筑节能强制性标准征求同级建设主管部门的意见;不符合民用建筑节能强制性标准的，不得颁发建设工程规划许可证。
-/

/- 规划审查与许可。民用建筑设计方案不符合节能强制性标准时，规划主管部门不得颁发建设工程规划许可证 -/
def article12PermitBar (civilBuilding planningReview complies : Bool) : Bool :=
  civilBuilding && planningReview && !complies

def article12ConsultationDuty (civilBuilding planningReview : Bool) : Bool :=
  civilBuilding && planningReview

theorem consultationDoesNotRemoveEnergyStandardBar :
    article12ConsultationDuty true true = true ∧
      article12PermitBar true true false = true := by decide

example : article12PermitBar true true false = true := by decide
example : article12PermitBar true true true = false := by decide
example : article12ConsultationDuty true false = false := by decide

/- 原文
第二十条　民用建筑节能测评机构依法取得相应的资质和计量认定合格证后，方可从事建筑能效测评。
民用建筑节能测评机构应当对其测评报告的真实性和准确性负责。
-/

/- 建筑能效测评准入。测评机构必须同时依法取得相应资质和计量认定合格证 -/
def article20AssessmentCredentials (qualified certified : Bool) : Bool :=
  qualified && certified

theorem assessmentRequiresBothCredentials (qualified certified : Bool)
    (eligible : article20AssessmentCredentials qualified certified = true) :
    qualified = true ∧ certified = true := by
  cases qualified <;> cases certified <;>
    simp_all [article20AssessmentCredentials]

example : article20AssessmentCredentials true true = true := by decide
example : article20AssessmentCredentials true false = false := by decide
example : article20AssessmentCredentials false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省民用建筑节能条例»
