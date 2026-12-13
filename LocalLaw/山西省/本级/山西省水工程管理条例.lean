import Std

/- 《山西省水工程管理条例》
山西省人民代表大会常务委员会 · 索引公布日 1990-11-16
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
-/

namespace LocalLaw.«山西省».«本级».«山西省水工程管理条例»

/- 原文
第八条　灌区、排水区、滞洪区应实行民主管理。由受益单位和群众推举代表，定期召开受益区代表会，听取管理单位的工作报告，反映受益单位和群众的意见，检查监督管理工作。
-/

/- 受益区代表会的议程。灌区、排水区、滞洪区的代表会听取报告、反映意见并检查监督管理工作 -/
inductive BeneficiaryArea where
  | irrigation | drainage | floodRetention | other

def beneficiaryMeetingAgenda (area : BeneficiaryArea) (report feedback oversight : Bool) : Bool :=
  match area with
  | .other => true
  | _ => report && feedback && oversight

theorem beneficiaryMeeting_requiresFeedback (area : BeneficiaryArea)
    (covered : area ≠ .other) (report oversight : Bool) :
    beneficiaryMeetingAgenda area report false oversight = false := by
  cases area <;> simp_all [beneficiaryMeetingAgenda, Bool.and_false]

example : beneficiaryMeetingAgenda .irrigation true true true = true := by decide
example : beneficiaryMeetingAgenda .drainage true true false = false := by decide

/- 原文
第二十一条　划定的水工程管理范围，县级人民政府发给水工程管理单位土地使用证书，水工程管理单位应制图划界、树立标志。划定的保护范围，水工程管理单位与村民委员会及有关单位共同签订保护协议。
-/

/- 划定范围后的手续。管理范围需要发给土地使用证书、制图划界并设立标志；保护范围适用共同签订保护协议的要求 -/
inductive WaterBoundary where
  | management | protection

def waterBoundaryFormalities (boundary : WaterBoundary)
    (certificate mapped marked agreement : Bool) : Bool :=
  match boundary with
  | .management => certificate && mapped && marked
  | .protection => agreement

theorem managementBoundary_requiresCertificate (mapped marked agreement : Bool) :
    waterBoundaryFormalities .management false mapped marked agreement = false := by
  simp [waterBoundaryFormalities]

example : waterBoundaryFormalities .protection false false false true = true := by decide
example : waterBoundaryFormalities .management true true false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省水工程管理条例»
