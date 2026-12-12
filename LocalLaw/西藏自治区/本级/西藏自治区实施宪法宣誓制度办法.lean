import Std

/- 《西藏自治区实施宪法宣誓制度办法》
西藏自治区人民代表大会常务委员会 · 索引公布日 2018-04-10，施行日 2018-04-10
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
-/

namespace LocalLaw.«西藏自治区».«本级».«西藏自治区实施宪法宣誓制度办法»

/- 原文
第二条　自治区各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 公开宣誓适用范围。国家工作人员由条文所列机关按对应方式产生时，就职须公开宣誓。 -/
inductive Selection
  | congressElection
  | congressAppointmentDecision
  | countyOrHigherCommitteeElection
  | countyOrHigherCommitteeAppointmentDecision
  | governmentAppointment
  | supervisionCommissionAppointment
  | courtAppointment
  | procuratorateAppointment
  | other

def mustTakePublicOath (selection : Selection) (stateEmployee takingOffice : Bool) : Bool :=
  stateEmployee && takingOffice && (match selection with
    | .other => false
    | _ => true)

theorem governmentAppointeeMustTakePublicOath :
    mustTakePublicOath .governmentAppointment true true = true := by decide

example : mustTakePublicOath .courtAppointment true true = true := by decide
example : mustTakePublicOath .congressElection true false = false := by decide
example : mustTakePublicOath .other true true = false := by decide

end LocalLaw.«西藏自治区».«本级».«西藏自治区实施宪法宣誓制度办法»
