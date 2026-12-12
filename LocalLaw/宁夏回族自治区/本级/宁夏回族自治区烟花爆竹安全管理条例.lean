import Std

/- 《宁夏回族自治区烟花爆竹安全管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-11-04，施行日 2022-11-04
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区烟花爆竹安全管理条例»

/- 原文
第七条　任何单位或者个人有权对违法生产、经营、运输、储存、邮寄、燃放烟花爆竹的行为进行举报，各级人民政府及其有关部门应当对有功人员予以表彰或者奖励。

-/

/- 举报表彰与奖励。对举报有功人员应予表彰或奖励。 -/
def reporterTreatmentCompliant (meritorious recognition reward : Bool) : Bool :=
  !meritorious || recognition || reward

theorem meritoriousReporterReceivesRecognitionOrReward (recognition reward : Bool)
    (h : reporterTreatmentCompliant true recognition reward = true) :
    recognition = true ∨ reward = true := by
  cases recognition <;> cases reward <;> simp_all [reporterTreatmentCompliant]

example : reporterTreatmentCompliant true false true = true := by decide
example : reporterTreatmentCompliant true false false = false := by decide

/- 原文
第三十条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
-/

/- 行政处罚救济。当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。 -/
inductive PenaltyRemedy where
  | reconsideration
  | litigation

def article30RemedyListed (isPenaltyDecision disputedByParty lawful : Bool)
    (_remedy : PenaltyRemedy) : Bool :=
  isPenaltyDecision && disputedByParty && lawful

theorem disputedPenaltyHasBothListedRemedies :
    article30RemedyListed true true true .reconsideration = true ∧
    article30RemedyListed true true true .litigation = true := by decide

example : article30RemedyListed true true true .litigation = true := by decide
example : article30RemedyListed true false true .reconsideration = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区烟花爆竹安全管理条例»
