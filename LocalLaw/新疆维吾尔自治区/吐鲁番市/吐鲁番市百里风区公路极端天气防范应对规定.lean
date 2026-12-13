import Std

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2025-10-23，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市百里风区公路极端天气防范应对规定»

/- 原文
第七条　吐鲁番市人民政府与哈密市人民政府签订百里风区公路极端天气协同应对合作协议，明确在监测预警、应急处置、资源调配等方面的职责分工与合作流程，定期召开联席会议，共同研究解决跨区域应对中的重大问题。
-/

/- 两地政府合作程序。两市人民政府签订合作协议并定期召开联席会议。 -/
def coordinationProcedureMet (agreementSigned specifiesCooperation regularJointMeetings : Bool) : Bool :=
  agreementSigned && specifiesCooperation && regularJointMeetings

theorem agreementAloneInsufficient (specifiesCooperation : Bool) :
    coordinationProcedureMet true specifiesCooperation false = false := by
  cases specifiesCooperation <;> decide

example : coordinationProcedureMet true true true = true := by decide
example : coordinationProcedureMet true true false = false := by decide

/- 原文
第八条　设立吐鲁番-哈密百里风区公路极端天气防范应对联合指挥机构，由吐鲁番市人民政府与哈密市人民政府分管副市长共同担任指挥长；指挥机构办公室设在市公安机关，负责日常联络和应急处置协调。
-/

/- 联合机构负责人。两市人民政府分管副市长共同担任指挥长。 -/
def jointCommandLeadership (turpanDeputyMayor hamiDeputyMayor : Bool) : Bool :=
  turpanDeputyMayor && hamiDeputyMayor

theorem bothDeputyMayorsRequired (turpan hami : Bool)
    (appointed : jointCommandLeadership turpan hami = true) :
    turpan = true ∧ hami = true := by
  cases turpan <;> cases hami <;> simp_all [jointCommandLeadership]

example : jointCommandLeadership true true = true := by decide
example : jointCommandLeadership true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市百里风区公路极端天气防范应对规定»
