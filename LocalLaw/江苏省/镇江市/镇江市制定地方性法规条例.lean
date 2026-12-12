import Std

/- 《镇江市制定地方性法规条例》
镇江市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市制定地方性法规条例»

/- 原文
第四十五条　拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经常务委员会全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议或者常务委员会工作机构进一步审查。
-/

/- 暂不付表决。拟审议通过的法规案经审议后仍有重大问题需进一步论证、协商，并经主任会议提出和全体会议同意，可以暂不付表决。 -/
def mayDeferVote (scheduledForPassage reviewed majorIssue chairProposal plenaryConsent : Bool) : Bool :=
  scheduledForPassage && reviewed && majorIssue && chairProposal && plenaryConsent

theorem cannotDeferWithoutPlenaryConsent (scheduled reviewed majorIssue chairProposal : Bool) :
    mayDeferVote scheduled reviewed majorIssue chairProposal false = false := by
  simp [mayDeferVote]

example : mayDeferVote true true true true true = true := by decide
example : mayDeferVote true true true false true = false := by decide

/- 原文
第五十五条　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，必要时应当同时提出修改或者废止其他地方性法规相关规定的议案。
法制委员会、有关专门委员会、常务委员会工作机构审议或者审查地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的，应当提出处理意见。
-/

/- 提案人处理法规草案与其他地方性法规不一致。出现不一致时，提案人应当说明并提出处理意见，必要时还应当同时提出修改或者废止议案。 -/
def inconsistencyResponseMet
    (inconsistent proposalNecessary explained opinionSubmitted proposalSubmitted : Bool) : Bool :=
  !inconsistent || (explained && opinionSubmitted && (!proposalNecessary || proposalSubmitted))

theorem necessaryAmendmentAddsProposal (explained opinionSubmitted proposalSubmitted : Bool) :
    inconsistencyResponseMet true true explained opinionSubmitted proposalSubmitted =
      (explained && opinionSubmitted && proposalSubmitted) := by
  simp [inconsistencyResponseMet]

example : inconsistencyResponseMet true false true true false = true := by decide
example : inconsistencyResponseMet true true true true false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市制定地方性法规条例»
