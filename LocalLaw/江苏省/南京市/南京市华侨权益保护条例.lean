import Std

/- 《南京市华侨权益保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2015-06-05，施行日 2015-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
-/

namespace LocalLaw.«江苏省».«南京市».«南京市华侨权益保护条例»

/- 原文
第九条　区、镇人民代表大会代表选举期间，原籍本市或者出国前居住地在本市的华侨在国内的，可以依法参加选举。
-/

/- 区、镇人大代表选举。选举期间在国内的华侨，原籍或出国前居住地有一项在本市即可满足条文所列地域条件。 -/
def electionConditions (overseasChinese electionPeriod inChina localOrigin priorLocalResidence : Bool) : Prop :=
  overseasChinese = true ∧ electionPeriod = true ∧ inChina = true ∧
    (localOrigin = true ∨ priorLocalResidence = true)

theorem election_requires_domestic_presence_and_local_tie
    {c e d o r : Bool} (h : electionConditions c e d o r) :
    d = true ∧ (o = true ∨ r = true) :=
  h.2.2

example : electionConditions true true true false true := by unfold electionConditions; decide
example : ¬ electionConditions true true false true true := by unfold electionConditions; decide

/- 原文
第十四条　华侨对合法的私有房屋享有占有、使用、收益和处分的权利。
因公共利益需要征收华侨国有土地上房屋的，依法给予补偿。征收华侨集体土地上房屋的，按照当地集体经济组织成员标准给予补偿。
征收华侨房屋应当依法公告，书面通知所有权人，并与其签订补偿安置协议。书面通知无法有效送达或者送达后无法达成协议的，依照法律规定处理。
-/

/- 华侨房屋征收。书面通知无法有效送达，或者已送达但未能达成补偿安置协议时，转入条款列明的依法处理情形。 -/
def expropriationFallback (noticeDelivered agreementReached : Bool) : Prop :=
  noticeDelivered = false ∨ (noticeDelivered = true ∧ agreementReached = false)

theorem effective_notice_and_agreement_exclude_fallback :
    ¬ expropriationFallback true true := by
  unfold expropriationFallback
  decide

example : expropriationFallback false false := by unfold expropriationFallback; decide
example : expropriationFallback true false := by unfold expropriationFallback; decide
example : ¬ expropriationFallback true true := effective_notice_and_agreement_exclude_fallback

end LocalLaw.«江苏省».«南京市».«南京市华侨权益保护条例»


/- 《南京市华侨权益保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2015-06-05，施行日 2015-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
-/

namespace LocalLaw.«江苏省».«南京市».«南京市华侨权益保护条例».Extra12

/- 原文
第十二条　华侨依法继承或者接受遗产、遗赠和赠与财产，其占有、使用、收益和处分的权利受法律保护。
-/

/- 全文。华侨依法取得遗产、遗赠、赠与财产，有权占有使用收益及处分。 -/
def overseasChinesePropertyRights12 (overseasChinese lawfulAcquisition inheritance legacy gift possession use income disposal : Bool) : Bool := overseasChinese && lawfulAcquisition && (inheritance || legacy || gift) && (possession || use || income || disposal)
theorem overseasChinesePropertyRights12Positive : overseasChinesePropertyRights12 true true false true false false false false true = true := rfl
example : overseasChinesePropertyRights12 true true false true false false false false true = true := rfl
example : overseasChinesePropertyRights12 true false false true false false false false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市华侨权益保护条例».Extra12
