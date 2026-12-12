import Std

/- 《新疆维吾尔自治区实施宪法宣誓制度办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施宪法宣誓制度办法»

/- 原文
第二条　下列国家工作人员就职时应当依法公开进行宪法宣誓：
（一）自治区各级人民代表大会及县级以上各级人民代表大会常务委员会（以下统称人大常委会）选举、表决通过或者任命、决定任命、批准任命及个别任命的国家工作人员；
（二）自治区各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员；
（三）自治区人民政府任命的地区行政公署国家工作人员和地区行政公署任命的国家工作人员；
（四）兵团及各师、团（场）任命的国家工作人员。
-/

/- 所列国家工作人员就职。按任用机关及程序判断是否属于就职时依法公开进行宪法宣誓的范围。 -/
inductive SelectionProcedure where
  | election | vote | appointment | decisionAppointment | approvedAppointment
  | individualAppointment | other
  deriving DecidableEq

inductive SelectingBody where
  | peoplesCongress | countyOrHigherStandingCommittee | government
  | supervisoryCommission | court | procuratorate | regionalAdministration
  | corpsOrUnit | other
  deriving DecidableEq

def publicOathRequired (staff assumingOffice : Bool) (body : SelectingBody)
    (procedure : SelectionProcedure) : Bool :=
  staff && assumingOffice &&
    (match body with
    | .peoplesCongress | .countyOrHigherStandingCommittee => procedure != .other
    | .government | .supervisoryCommission | .court | .procuratorate
    | .regionalAdministration | .corpsOrUnit => procedure == .appointment
    | .other => false)

theorem standingCommitteeApprovedAppointmentQualifies :
    publicOathRequired true true .countyOrHigherStandingCommittee .approvedAppointment =
      true := rfl

example : publicOathRequired true true .corpsOrUnit .appointment = true := rfl
example : publicOathRequired true false .court .appointment = false := rfl
example : publicOathRequired true true .court .election = false := rfl

/- 原文
第八条　按照法律规定应当进行宪法宣誓的其他国家工作人员的宣誓具体事项，由有关机关、部门按照本办法的有关规定执行。
-/

/- 依法律应当宣誓的其他国家工作人员。由有关机关、部门依本办法办理具体宣誓事项。 -/
def otherOathProcedureCompliant (otherStaff legallyRequired relevantBody followsMeasures : Bool) :
    Prop :=
  (otherStaff = true ∧ legallyRequired = true) →
    relevantBody = true ∧ followsMeasures = true

theorem coveredOathRequiresBothConditions (relevantBody followsMeasures : Bool)
    (h : otherOathProcedureCompliant true true relevantBody followsMeasures) :
    relevantBody = true ∧ followsMeasures = true := h ⟨rfl, rfl⟩

example : otherOathProcedureCompliant true true true true := by
  unfold otherOathProcedureCompliant
  decide

example : ¬ otherOathProcedureCompliant true true false true := by
  unfold otherOathProcedureCompliant
  decide

example : ¬ otherOathProcedureCompliant true true true false := by
  unfold otherOathProcedureCompliant
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施宪法宣誓制度办法»
