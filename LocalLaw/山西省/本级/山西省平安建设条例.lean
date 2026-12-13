import Std

/- 《山西省平安建设条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-07-29，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
-/

namespace LocalLaw.«山西省».«本级».«山西省平安建设条例»

/- 原文
第十五条　有关国家机关应当对影响社会治安和稳定的突出问题开展专项整治，在专项整治中发现影响社会稳定的隐患和问题的，应当向相关主管部门提出书面意见和建议，相关主管部门应当及时处理并反馈。
-/

/- 第十五条专项整治书面转办及反馈。有关国家机关在专项整治中发现影响社会稳定的隐患或问题时须提出书面意见和建议，相关主管部门须及时处理并反馈 -/
def art15Triggered (relevantAgency inSpecialReview affectsStability : Bool) : Bool :=
  relevantAgency && inSpecialReview && affectsStability

def art15ReferralCompliant (triggered writtenInput timelyHandling feedback : Bool) : Bool :=
  !triggered || (writtenInput && timelyHandling && feedback)

theorem art15_feedbackRequired (writtenInput : Bool) :
    art15ReferralCompliant true writtenInput true false = false := by
  cases writtenInput <;> decide

example : art15ReferralCompliant (art15Triggered true true true) true true true = true := by
  decide
example : art15ReferralCompliant (art15Triggered true true true) false true true = false := by
  decide
example : art15ReferralCompliant (art15Triggered true false true) false false false = true := by
  decide

/- 原文
第二十九条　任何组织和个人使用网络应当遵守法律、法规，遵守公共秩序，尊重社会公德，不得利用网络从事编造、传播虚假信息扰乱经济秩序和社会秩序的活动，不得在网络上发布侮辱、诽谤、侵犯他人隐私等信息。
有关国家机关应当依法惩治利用网络侵害他人合法权益的违法犯罪行为，维护正常网络秩序。
-/

/- 第二十九条第一款禁止发布侵害权益的信息。将网络发布与侮辱、诽谤或侵犯他人隐私三类情形结合判断 -/
def art29ProhibitedPublication (onlinePublication insult defamation invadesPrivacy : Bool) : Bool :=
  onlinePublication && (insult || defamation || invadesPrivacy)

theorem art29_privacyAloneSuffices (insult defamation : Bool) :
    art29ProhibitedPublication true insult defamation true = true := by
  cases insult <;> cases defamation <;> decide

example : art29ProhibitedPublication true false true false = true := by decide
example : art29ProhibitedPublication true false false false = false := by decide
example : art29ProhibitedPublication false false false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省平安建设条例»
