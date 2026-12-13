import Std

/- 《金华市物业管理条例》
金华市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
-/

namespace LocalLaw.«浙江省».«金华市».«金华市物业管理条例»

/- 原文
第十一条　业主大会筹备组应当做好以下筹备工作，并自成立之日起三个月内组织召开首次业主大会会议：
（一）确认业主身份、业主人数以及所拥有的专有部分面积；
（二）确定首次业主大会会议召开的时间、地点、形式和内容；
（三）草拟管理规约、业主大会议事规则；
（四）依法确定首次业主大会计票规则、表决方式等；
（五）制定业主委员会委员、候选人产生办法；
（六）制定业主委员会选举办法；
（七）完成召开首次业主大会会议的其他准备工作。
-/

/- 首次业主大会会议。按成立后经过的月数与七项筹备事项完成情况检验会议筹备 -/
structure FirstMeetingPreparation where
  ownersConfirmed : Bool
  meetingArrangementsSet : Bool
  governingDocumentsDrafted : Bool
  votingProcedureSet : Bool
  candidateSelectionSet : Bool
  electionProcedureSet : Bool
  remainingPreparationsComplete : Bool

def firstMeetingPrepared (elapsedMonths : Nat) (p : FirstMeetingPreparation) : Bool :=
  decide (elapsedMonths ≤ 3) && p.ownersConfirmed && p.meetingArrangementsSet &&
    p.governingDocumentsDrafted && p.votingProcedureSet && p.candidateSelectionSet &&
    p.electionProcedureSet && p.remainingPreparationsComplete

theorem firstMeetingMissingOwnerConfirmation (months : Nat) (p : FirstMeetingPreparation)
    (h : p.ownersConfirmed = false) : firstMeetingPrepared months p = false := by
  simp [firstMeetingPrepared, h]

example : firstMeetingPrepared 3 ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : firstMeetingPrepared 4 ⟨true, true, true, true, true, true, true⟩ = false := by decide
example : firstMeetingPrepared 2 ⟨false, true, true, true, true, true, true⟩ = false := by decide

/- 原文
第五十二条　本条例规定的公示、公告，应当在物业服务区域内显著位置公开张贴，也可以通过微信等信息平台予以发布。
-/

/- 公示和公告。区域内显著位置张贴属于必行方式，信息平台发布属于可选方式 -/
structure PropertyNotice where
  postedProminentlyInServiceArea : Bool
  publishedOnInformationPlatform : Bool

def noticePostingSatisfied (notice : PropertyNotice) : Bool :=
  notice.postedProminentlyInServiceArea

theorem onlinePublicationAloneInsufficient :
    noticePostingSatisfied ⟨false, true⟩ = false := by decide

example : noticePostingSatisfied ⟨true, false⟩ = true := by decide
example : noticePostingSatisfied ⟨false, false⟩ = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市物业管理条例»


/- 《金华市物业管理条例》
金华市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
-/

namespace LocalLaw.«浙江省».«金华市».«金华市物业管理条例».Extra8

/- 原文
第八条　房屋所有权人为业主。
-/

/- 业主身份。房屋所有权人具有业主身份。 -/
structure PropertyRelation where
  holdsTitle : Bool
  occupiesAsTenant : Bool

def qualifiesAsOwner (person : PropertyRelation) : Bool := person.holdsTitle

theorem ownershipDeterminesOwnerStatusForTenants (holdsTitle : Bool) :
    qualifiesAsOwner ⟨holdsTitle, true⟩ = holdsTitle := rfl

example : qualifiesAsOwner ⟨true, false⟩ = true := by decide
example : qualifiesAsOwner ⟨false, true⟩ = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市物业管理条例».Extra8
