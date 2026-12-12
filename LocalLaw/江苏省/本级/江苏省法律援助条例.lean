import Std

/- 《江苏省法律援助条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省法律援助条例»

/- 原文
第二十六条　申请法律援助应当有合理的请求以及事实依据。因经济困难申请代理、刑事辩护法律援助的，申请人应当按照国家规定提交下列材料：
（一）法律援助申请表；
（二）居民身份证或者其他有效身份证件，代为申请的还应当提交有代理权的材料；
（三）经济困难状况说明；
（四）与所申请法律援助事项有关的其他材料。
-/

/- 法律援助申请及因经济困难申请代理、刑事辩护的材料。合理请求和事实依据是一般要求。因经济困难申请代理、刑事辩护时另核对申请表、身份和相关材料、经济困难说明，代办还需代理权材料。 -/
def meetsArticle26 (reasonable factBasis economic representationOrDefense form identity
    submittedByRepresentative authority statement related : Bool) : Bool :=
  reasonable && factBasis && (!(economic && representationOrDefense) ||
    (form && identity && (!submittedByRepresentative || authority) && statement && related))
theorem representative_without_authority_fails (reasonable factBasis form identity statement related : Bool) :
    meetsArticle26 reasonable factBasis true true form identity true false statement related = false := by
  cases reasonable <;> cases factBasis <;> cases form <;> cases identity <;> rfl
example : meetsArticle26 true true true true true true false false true true = true := by decide
example : meetsArticle26 true true true true true true true false true true = false := by decide

/- 原文
第四十一条　法律援助人员凭法律援助公函或者介绍信要求使用案卷材料、档案资料的，除涉及国家秘密等依法不得公开的资料外，有关机关、单位应当配合，并按照规定免收相关费用。
-/

/- 法律援助人员使用案卷材料、档案资料。持法律援助公函或者介绍信且资料可依法公开时，有关机关、单位应当配合并按规定免收相关费用。 -/
def cooperationAndFeeWaiverRequired (officialLetter introductionLetter legallyWithheld : Bool) : Bool :=
  (officialLetter || introductionLetter) && !legallyWithheld
theorem introduction_letter_suffices_for_document (withheld : Bool) :
    cooperationAndFeeWaiverRequired false true withheld = !withheld := rfl
example : cooperationAndFeeWaiverRequired true false false = true := by decide
example : cooperationAndFeeWaiverRequired true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省法律援助条例»
