import Std

/- 《南京市授予荣誉市民称号条例》
南京市人民代表大会常务委员会 · 索引公布日 2019-05-31，施行日 2019-06-05
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
-/

namespace LocalLaw.«江苏省».«南京市».«南京市授予荣誉市民称号条例»

/- 原文
第三条　授予荣誉市民称号，应当注重实效、尊重当事人意愿。
-/

/- 荣誉市民称号的授予原则。授予荣誉市民称号应同时注重实效、尊重当事人意愿。 -/
def awardPrinciplesMet (focusesOnPracticalResults respectsWishes : Bool) : Bool :=
  focusesOnPracticalResults && respectsWishes

theorem practicalResultsAloneInsufficient :
    awardPrinciplesMet true false = false := by decide

example : awardPrinciplesMet true true = true := by decide
example : awardPrinciplesMet false true = false := by decide

/- 原文
第九条　对决定授予荣誉市民称号的，市人民政府应当举行授予荣誉市民仪式，邀请荣誉市民本人参加，颁发荣誉市民证书和证章。荣誉市民证书由市人民政府市长签署。
-/

/- 作出授予决定后的仪式与证书。作出授予决定后，市政府应举行仪式、邀请本人参加并颁发证书和证章，证书由市长签署。 -/
def awardFormalitiesMet
    (awardDecided ceremonyHeld recipientInvited certificateIssued badgeIssued mayorSigned : Bool) :
    Bool :=
  !awardDecided ||
    (ceremonyHeld && recipientInvited && certificateIssued && badgeIssued && mayorSigned)

theorem mayorSignatureRequiredAfterDecision :
    awardFormalitiesMet true true true true true false = false := by decide

example : awardFormalitiesMet true true true true true true = true := by decide
example : awardFormalitiesMet true true false true true true = false := by decide
example : awardFormalitiesMet false false false false false false = true := by decide

end LocalLaw.«江苏省».«南京市».«南京市授予荣誉市民称号条例»
