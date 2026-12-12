import Std

/- 《广西壮族自治区红树林资源保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区红树林资源保护条例»

/- 原文
第七条　任何单位和个人都有保护红树林资源的义务，有权制止、举报或者控告破坏、侵占红树林资源的行为。接到举报或者控告的机关应当及时处理，并依法保护举报人、控告人的合法权益。
红树林资源所在地县级人民政府应当建立健全破坏、侵占红树林资源行为的举报制度，并向社会公布举报电话、网络平台等；举报经查证属实的，按照有关规定对举报人给予奖励。
-/

/- 经查证属实的举报奖励。对破坏、侵占红树林资源行为的举报，经查证属实的，按照有关规定对举报人给予奖励。 -/
def mangroveReportRewardRequired (qualifyingReport verified : Bool) : Bool :=
  qualifyingReport && verified

theorem verifiedMangroveReportTriggersReward (verified : Bool) :
    mangroveReportRewardRequired true verified = verified := by
  cases verified <;> rfl

example : mangroveReportRewardRequired true true = true := rfl
example : mangroveReportRewardRequired true false = false := rfl
example : mangroveReportRewardRequired false true = false := rfl

/- 原文
第十三条　红树林资源保护规划报送审批前，组织编制机关应当将规划草案予以公布，通过论证会、听证会等形式征求专家、当地村（居）民和社会公众意见，并在报送审批的材料中附具意见采纳情况以及理由。
-/

/- 红树林资源保护规划报批程序。编制机关在报批前公布草案并征求专家、当地村居民和公众意见，报批材料附具意见采纳情况和理由。 -/
def mangrovePlanSubmissionMeetsProcedure
    (draftPublished expertsConsulted residentsConsulted publicConsulted
      dispositionsAttached reasonsAttached : Bool) : Bool :=
  draftPublished && expertsConsulted && residentsConsulted && publicConsulted &&
    dispositionsAttached && reasonsAttached

theorem mangrovePlanNeedsDispositionAndReasons (dispositionsAttached reasonsAttached : Bool) :
    mangrovePlanSubmissionMeetsProcedure true true true true dispositionsAttached reasonsAttached =
      (dispositionsAttached && reasonsAttached) := by
  cases dispositionsAttached <;> cases reasonsAttached <;> rfl

example : mangrovePlanSubmissionMeetsProcedure true true true true true true = true := rfl
example : mangrovePlanSubmissionMeetsProcedure true true true true true false = false := rfl
example : mangrovePlanSubmissionMeetsProcedure true true false true true true = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区红树林资源保护条例»
