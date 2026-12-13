import Std

/- 《哈密市百里风区公路极端天气防范应对规定》
哈密市人民代表大会常务委员会 · 索引公布日 2025-10-29，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市百里风区公路极端天气防范应对规定»

/- 原文
第七条　哈密市人民政府与吐鲁番市人民政府签订百里风区公路极端天气协同应对合作协议，明确在监测预警、应急处置、资源调配等方面的职责分工与合作流程，定期召开联席会议，共同研究解决跨区域应对中的重大问题。
-/

/- 跨市协调程序。两市政府签订合作协议并定期召开联席会议。 -/
def jointCoordinationComplete (agreementSigned regularMeetings : Bool) : Bool :=
  agreementSigned && regularMeetings

theorem agreementAloneInsufficient :
    jointCoordinationComplete true false = false := by decide

example : jointCoordinationComplete true true = true := by decide
example : jointCoordinationComplete false true = false := by decide

/- 原文
第八条　设立哈密—吐鲁番百里风区公路极端天气防范应对联合指挥机构，由哈密市人民政府与吐鲁番市人民政府分管副市长共同担任指挥长；指挥机构办公室设在市公安机关，负责日常联络和应急处置协调。
-/

/- 联合指挥机构领导任职。哈密、吐鲁番两市政府分管副市长共同担任指挥长。 -/
def jointCommandStaffed (hamiDeputy turpanDeputy : Bool) : Bool :=
  hamiDeputy && turpanDeputy

theorem requiresTurpanCoCommander (hamiDeputy : Bool) :
    jointCommandStaffed hamiDeputy false = false := by
  cases hamiDeputy <;> decide

example : jointCommandStaffed true true = true := by decide
example : jointCommandStaffed false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市百里风区公路极端天气防范应对规定»
