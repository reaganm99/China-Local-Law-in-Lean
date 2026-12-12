import Std

/- 《杭州市水上交通发展与管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市水上交通发展与管理条例»

/- 原文
第十一条　航道两岸应当按照有关规定因地制宜组织开展绿化、美化，但是不得阻碍行洪。
航道工程中附属建设的两岸绿化项目在航道工程交工验收后，应当依法移交给所在地的区、县（市）人民政府管理和养护。
-/

/- 航道工程配套绿化项目的移交。工程附属建设的两岸绿化项目须在航道工程交工验收后依法移交所在地的区、县（市）人民政府 -/
def transferToLocalGovernmentDue (ancillaryBanksideGreening workAccepted : Bool) : Bool :=
  ancillaryBanksideGreening && workAccepted

theorem noTransferBeforeAcceptance :
    transferToLocalGovernmentDue true false = false := by decide

example : transferToLocalGovernmentDue true true = true := by decide
example : transferToLocalGovernmentDue false true = false := by decide

/- 原文
第二十一条　船舶应当按照规定及时移交船舶垃圾、生活污水、含油污水等污染物和废弃物，具体办法由市交通运输主管部门另行制定。
港口、水上服务区、船闸、船舶修造厂和其他船舶污染物接收单位的经营者、管理者，应当按照规定接收船舶污染物和废弃物，并提供电子或者纸质接收凭证。
-/

/- 船舶污染物和废弃物接收单位的履行条件。接收单位须按规定接收，并提供电子或纸质接收凭证 -/
def receptionRequirementsMet (receivedAccordingToRules electronicReceipt paperReceipt : Bool) :
    Bool :=
  receivedAccordingToRules && (electronicReceipt || paperReceipt)

theorem receiptDoesNotReplaceReception (electronicReceipt paperReceipt : Bool) :
    receptionRequirementsMet false electronicReceipt paperReceipt = false := by rfl

example : receptionRequirementsMet true false true = true := by decide
example : receptionRequirementsMet true true false = true := by decide
example : receptionRequirementsMet true false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市水上交通发展与管理条例»
