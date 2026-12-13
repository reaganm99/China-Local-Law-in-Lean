import Std

/- 《山西省法律援助条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-11-22，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
-/

namespace LocalLaw.«山西省».«本级».«山西省法律援助条例»

/- 原文
第十七条　申请法律援助可以由本人或者其近亲属、代理人现场提出，也可以采用邮寄或者网络申请等方式提出，并向法律援助机构提交下列材料：
（一）法律援助申请表；
（二）居民身份证或者其他有效身份证明，代理申请人应当提交代理权证明；
（三）经济困难状况说明材料，或者依法不受经济困难条件限制的证明材料；
（四）与所申请法律援助事项有关的其他材料。
-/

/- 法律援助申请材料。要求申请表、有效身份证明、经济困难说明或法定豁免证明以及其他相关材料，代理申请另须代理权证明 -/
def aidMaterialsComplete
    (form identity proxy authority hardship exemption otherMaterials : Bool) : Bool :=
  form && identity && (!proxy || authority) && (hardship || exemption) && otherMaterials

theorem proxyApplicationNeedsAuthority :
    aidMaterialsComplete true true true false true false true = false := by decide

example : aidMaterialsComplete true true false false false true true = true := by decide
example : aidMaterialsComplete true true true true true false true = true := by decide
example : aidMaterialsComplete true true false false false false true = false := by decide

/- 原文
第二十六条　法律援助人员办理法律援助案件过程中，需要有关部门、单位和组织提供相关材料的，有关部门、单位和组织应当予以配合；需要异地调查取证、送达文书等，相关法律援助机构应当予以协助。
人民法院、人民检察院、公安机关应当保障法律援助人员依法执业的权利，案件办理需要翻译的，及时安排翻译人员。
-/

/- 法律援助案件办理中的异地协助。对于异地调查取证、送达文书等需要，相关法律援助机构应当协助 -/
def localAidAgencyAssistance
    (remoteEvidence remoteService otherRemoteTask : Bool) : Bool :=
  remoteEvidence || remoteService || otherRemoteTask

theorem remoteServiceTriggersAssistance :
    localAidAgencyAssistance false true false = true := by decide

example : localAidAgencyAssistance true false false = true := by decide
example : localAidAgencyAssistance false false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省法律援助条例»
