import Std

/- 《甘孜藏族自治州文明行为促进条例》
甘孜藏族自治州人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-03-05
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州文明行为促进条例»

/- 原文
第二十二条　行政执法人员应当严格、规范、公正、文明执法，执行职务时按照规定出示执法证件，全程记录执法过程，仪容严整、语言文明。
-/

/- 行政执法人员执行职务时的证件与记录程序。按规定出示执法证件，并全程记录执法过程。 -/
def enforcementProcedure (credentialShown fullRecord : Bool) : Bool :=
  credentialShown && fullRecord

theorem incompleteRecordFails (credentialShown : Bool) :
    enforcementProcedure credentialShown false = false := by
  cases credentialShown <;> decide

example : enforcementProcedure true true = true := by decide
example : enforcementProcedure true false = false := by decide

/- 原文
第三十一条　自治州、县（市）人民政府及有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。对举报人、投诉人的身份信息等应当予以保密。
任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻，对不履行文明行为促进工作职责或者不听劝阻的情况可以向有关部门投诉、举报。
-/

/- 自治州、县（市）人民政府及有关部门的投诉举报办理。建立举报、投诉、查处制度，公布举报投诉渠道，及时受理和查处，并保护投诉举报人身份信息。 -/
def complaintProcedure
    (systemEstablished channelsPublic promptHandling identityProtected : Bool) : Bool :=
  systemEstablished && channelsPublic && promptHandling && identityProtected

theorem identityProtectionRequired (identityProtected : Bool) :
    complaintProcedure true true true identityProtected = identityProtected := by
  cases identityProtected <;> decide

example : complaintProcedure true true true true = true := by decide
example : complaintProcedure true true true false = false := by decide

end LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州文明行为促进条例»
