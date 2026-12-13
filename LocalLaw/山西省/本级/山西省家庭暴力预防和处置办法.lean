import Std

/- 《山西省家庭暴力预防和处置办法》
山西省人民代表大会常务委员会 · 索引公布日 2021-01-15，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
-/

namespace LocalLaw.«山西省».«本级».«山西省家庭暴力预防和处置办法»

/- 原文
第七条　用人单位应当将反家庭暴力纳入员工行为规范，发现本单位人员有家庭暴力倾向的，应当给予批评教育，并做好家庭矛盾纠纷的调解、化解工作。
-/

/- 用人单位发现本单位人员有家庭暴力倾向后的处理义务。将批评教育、调解和化解分别纳入条件义务 -/
def employerFollowUp (tendencyFound education mediation resolution : Bool) : Bool :=
  !tendencyFound || (education && mediation && resolution)

theorem educationAloneDoesNotDischargeEmployerDuties (mediation resolution : Bool) :
    employerFollowUp true true mediation resolution = (mediation && resolution) := rfl

example : employerFollowUp true true true true = true := by decide
example : employerFollowUp true true true false = false := by decide
example : employerFollowUp false false false false = true := by decide

/- 原文
第十五条　家庭暴力情节较轻,依法不给予治安管理处罚的,由公安机关对加害人给予批评教育；具有下列情形之一的,应当出具告诫书:
（一）受害人要求出具的；
（二）未能取得受害人谅解的;
（三）对未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者实施家庭暴力的;
（四）因实施家庭暴力曾经被公安机关给予批评教育的;
（五）其他依法应当出具告诫书的。
-/

/- 情节较轻且依法不给予治安管理处罚时的告诫书。将五项法定情形作为并列触发条件 -/
def writtenWarningRequired
    (minor noPublicOrderPenalty victimRequest noForgiveness
      protectedVictim previousPoliceEducation otherLegalGround : Bool) : Bool :=
  minor && noPublicOrderPenalty &&
    (victimRequest || noForgiveness || protectedVictim ||
      previousPoliceEducation || otherLegalGround)

theorem victimRequestSufficesForWrittenWarning
    (noForgiveness protectedVictim previousPoliceEducation otherLegalGround : Bool) :
    writtenWarningRequired true true true noForgiveness
      protectedVictim previousPoliceEducation otherLegalGround = true := rfl

example : writtenWarningRequired true true false false true false false = true := by decide
example : writtenWarningRequired true true false false false false false = false := by decide
example : writtenWarningRequired true false true false false false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省家庭暴力预防和处置办法»
