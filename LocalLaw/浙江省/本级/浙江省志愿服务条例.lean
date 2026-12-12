import Std

/- 《浙江省志愿服务条例》
浙江省人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
-/

namespace LocalLaw.«浙江省».«本级».«浙江省志愿服务条例»

/- 原文
第十四条　志愿服务组织招募志愿者应当通过志愿服务信息系统或者其他适当方式，公布与志愿服务项目有关的真实、准确、完整的信息，并告知在志愿服务过程中可能出现的风险以及拟采取的保护措施。
-/

/- 志愿服务组织招募志愿者的信息公布与告知。通过志愿服务信息系统或其他适当方式公布真实、准确、完整的项目信息，并告知可能出现的风险和拟采取的保护措施 -/
def recruitmentDisclosure (system otherAppropriate truthful accurate complete risk safeguards : Bool) : Bool :=
  (system || otherAppropriate) && truthful && accurate && complete && risk && safeguards

theorem recruitmentDisclosureRequiresBothNotices
    (system otherAppropriate truthful accurate complete risk safeguards : Bool)
    (h : recruitmentDisclosure system otherAppropriate truthful accurate complete risk safeguards = true) :
    risk = true ∧ safeguards = true := by
  simp [recruitmentDisclosure, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : recruitmentDisclosure false true true true true true true = true := by decide
example : recruitmentDisclosure true false true true true true false = false := by decide

/- 原文
第三十五条　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解、仲裁等途径解决，也可以依法向人民法院提起诉讼。
-/

/- 志愿服务活动中争议的解决途径。志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以协商、调解、仲裁等，也可以依法提起诉讼 -/
inductive VolunteerDisputeRoute where
  | negotiation | mediation | arbitration | courtAction
  deriving DecidableEq

def listedVolunteerDisputeRoute (activityDispute lawfulCourtAction : Bool)
    (route : VolunteerDisputeRoute) : Bool :=
  activityDispute && (match route with
    | .negotiation | .mediation | .arbitration => true
    | .courtAction => lawfulCourtAction)

theorem lawfulCourtActionIsListedForActivityDispute (lawfulCourtAction : Bool) :
    listedVolunteerDisputeRoute true lawfulCourtAction .courtAction = lawfulCourtAction := rfl

example : listedVolunteerDisputeRoute true true .courtAction = true := by decide
example : listedVolunteerDisputeRoute true false .courtAction = false := by decide
example : listedVolunteerDisputeRoute true false .mediation = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省志愿服务条例»
