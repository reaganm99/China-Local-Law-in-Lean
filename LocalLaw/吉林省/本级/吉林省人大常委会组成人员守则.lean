import Std

/- 《吉林省人大常委会组成人员守则》
吉林省人民代表大会常务委员会 · 索引公布日 2023-04-04，施行日 2023-04-04
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
-/

namespace LocalLaw.«吉林省».«本级».«吉林省人大常委会组成人员守则»

/- 原文
第十三条　常委会组成人员行使提案权、质询权、询问权和提出建议、批评、意见等权利要依法进行。
常委会组成人员必须参加对议案的表决，服从依法表决的结果。
-/

/- 议案表决义务。常委会组成人员必须参加议案表决，并服从依法表决的结果。 -/
def votingDutiesMet (participated lawfulResult accepted : Bool) : Bool :=
  participated && (!lawfulResult || accepted)

theorem lawfulVoteRequiresAcceptance (accepted : Bool) :
    votingDutiesMet true true accepted = accepted := by
  cases accepted <;> decide

example : votingDutiesMet true true true = true := by decide
example : votingDutiesMet true true false = false := by decide
example : votingDutiesMet false true true = false := by decide

/- 原文
第十四条　常委会组成人员要积极参加常委会组织的视察、执法检查、调研活动，在活动中深入实际，注重实效，对发现的问题，可以向被视察、检查和调研单位提出建议、批评和意见，但不直接处理问题。
-/

/- 履职活动中的意见与直接处理。在视察、执法检查或调研中发现问题，可以向被视察、检查和调研单位提出建议、批评和意见，但不得直接处理问题。 -/
def issueResponseWithinScope
    (foundIssue directlyHandled offeredFeedback : Bool) : Bool :=
  !directlyHandled && (!offeredFeedback || foundIssue)

theorem directHandlingExceedsScope (offeredFeedback : Bool) :
    issueResponseWithinScope true true offeredFeedback = false := by
  cases offeredFeedback <;> decide

example : issueResponseWithinScope true false true = true := by decide
example : issueResponseWithinScope true true true = false := by decide

end LocalLaw.«吉林省».«本级».«吉林省人大常委会组成人员守则»
