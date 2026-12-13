import Std

/- 《杭州市志愿服务条例》
杭州市人民代表大会常务委员会 · 索引公布日 2003-11-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市志愿服务条例»

/- 原文
第五条　志愿服务组织成立后，应当到所在地志愿服务工作委员会备案，由志愿服务工作委员会向社会公告。
-/

/- 志愿服务组织备案与公告。成立后须向所在地志愿服务工作委员会备案，由该委员会向社会公告 -/
def filingAndNoticeSatisfied (formed filedLocally committeeAnnounced : Bool) : Bool :=
  !formed || (filedLocally && committeeAnnounced)

theorem local_filing_of_formed_compliant_org (filedLocally committeeAnnounced : Bool)
    (h : filingAndNoticeSatisfied true filedLocally committeeAnnounced = true) :
    filedLocally = true := by
  cases filedLocally <;> simp [filingAndNoticeSatisfied] at *

example : filingAndNoticeSatisfied true true true = true := by decide
example : filingAndNoticeSatisfied true true false = false := by decide

/- 原文
第十五条　志愿服务组织根据服务对象的申请或者实际需要，提供力所能及的志愿服务。需要志愿服务的单位和个人均可向志愿服务组织提出服务申请。
志愿服务组织有权对申请事项进行审查，对不符合条件的可以不予提供志愿服务。
-/

/- 志愿服务申请的审查与拒绝。组织可审查申请，对不符合条件的可不予提供服务 -/
def mayDeclineUnderArticle15 (reviewed meetsConditions : Bool) : Bool :=
  reviewed && !meetsConditions

theorem reviewed_ineligible_application_may_be_declined (reviewed meetsConditions : Bool)
    (hr : reviewed = true) (hc : meetsConditions = false) :
    mayDeclineUnderArticle15 reviewed meetsConditions = true := by
  simp [mayDeclineUnderArticle15, hr, hc]

example : mayDeclineUnderArticle15 true false = true := by decide
example : mayDeclineUnderArticle15 true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市志愿服务条例»


/- 《杭州市志愿服务条例》
杭州市人民代表大会常务委员会 · 索引公布日 2003-11-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市志愿服务条例».Extra13

/- 原文
第十三条　志愿服务的重点是社会公益活动和残疾人、老年人、优抚对象等有特殊困难需要帮助的社会成员。
-/

/- 志愿服务的重点范围。社会公益活动及条列有特殊困难需要帮助的成员为重点 -/
def volunteerServicePriority (socialPublicInterestActivity listedPriorityGroup needsHelpForSpecialDifficulty : Bool) : Bool :=
  socialPublicInterestActivity || (listedPriorityGroup && needsHelpForSpecialDifficulty)

theorem volunteerServicePriorityBoundary :
    volunteerServicePriority true true true = true ∧ volunteerServicePriority false true false = false := by decide

example : volunteerServicePriority true true true = true := by decide
example : volunteerServicePriority false true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市志愿服务条例».Extra13
