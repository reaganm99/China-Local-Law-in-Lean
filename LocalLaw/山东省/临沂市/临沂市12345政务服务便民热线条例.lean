import Std

/- 《临沂市12345政务服务便民热线条例》
临沂市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市12345政务服务便民热线条例»

/- 原文
第三十一条　经热线督办仍未解决的诉求，市、县（区）热线工作机构可以联合新闻媒体进行媒体监督。新闻媒体应当发挥舆论监督作用，将监督情况在“12345·临沂首发”客户端等进行公开。
-/

/- 媒体监督的启动。热线督办后诉求仍未解决时，热线工作机构可以联合媒体监督。 -/
def mediaSupervisionPermitted (followedUp resolved : Bool) : Bool :=
  followedUp && !resolved

theorem maySuperviseWithMediaAfterUnresolvedFollowUp (followedUp resolved : Bool)
    (followUp : followedUp = true) (unresolved : resolved = false) :
    mediaSupervisionPermitted followedUp resolved = true := by
  simp [mediaSupervisionPermitted, followUp, unresolved]

example : mediaSupervisionPermitted true false = true := by decide
example : mediaSupervisionPermitted true true = false := by decide

/- 原文
第三十三条　对下列诉求办理事项，可以邀请人大代表、政协委员进行监督：
（一）诉求反映量大、社会关注度高的；
（二）群众满意率低、造成不良社会影响的；
（三）屡次整改落实不力、反复治理未取得明显成效的；
（四）其他需要进行监督的。
-/

/- 邀请代表和委员监督。前三类各含两项条件，满足任一类或其他需要监督的情形时，可以邀请人大代表、政协委员监督。 -/
def representativeSupervisionPermitted
    (manyReports highAttention lowSatisfaction adverseImpact
      repeatedPoorRemediation repeatedIneffectiveGovernance otherNeed : Bool) : Bool :=
  (manyReports && highAttention) || (lowSatisfaction && adverseImpact) ||
    (repeatedPoorRemediation && repeatedIneffectiveGovernance) || otherNeed

theorem mayInviteAfterRepeatedIneffectiveRemediation
    (manyReports highAttention lowSatisfaction adverseImpact otherNeed : Bool) :
    representativeSupervisionPermitted manyReports highAttention lowSatisfaction
      adverseImpact true true otherNeed = true := by
  simp [representativeSupervisionPermitted]

example : representativeSupervisionPermitted true true false false false false false = true := by decide
example : representativeSupervisionPermitted true false true false true false false = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市12345政务服务便民热线条例»
