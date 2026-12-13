import Std

/- 《鄂州市人民代表大会及其常务委员会立法条例》
鄂州市人民代表大会 · 索引公布日 2026-08-07，施行日 2026-08-07
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市人民代表大会及其常务委员会立法条例»

/- 原文
第十条　常务委员会根据实际需要设立基层立法联系点，推动基层立法联系点与代表之家、代表联络站等融合建设，听取人民代表大会代表、基层群众和有关方面对法规草案和立法工作的意见和建议，并建立健全意见和建议采纳反馈机制。
常务委员会可以通过聘请立法咨询专家、与有关机构开展合作、委托省地方立法研究和人才培养基地等方式，加强立法专家库建设，发挥专家在立法论证咨询、法规征求意见、立法理论研究等方面的作用。
市人民代表大会及其常务委员会应当加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法队伍正规化、专业化、职业化。
-/

/- 基层立法联系点。听取意见建议并健全采纳反馈机制。 -/
def article10Consultation (heard feedback : Bool) : Bool :=
  heard && feedback

theorem article10_feedbackRequired (heard : Bool) :
    article10Consultation heard false = false := by
  cases heard <;> decide

example : article10Consultation true true = true := by decide
example : article10Consultation true false = false := by decide

/- 原文
第四十四条　法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议继续审议。
-/

/- 第三次审议后暂不表决。第三次审议后仍有重大问题需进一步研究，经主任会议同意可以暂不表决。 -/
def article44MayDefer (thirdReview majorIssue consent : Bool) : Bool :=
  thirdReview && majorIssue && consent

theorem article44_consentRequired (thirdReview majorIssue : Bool) :
    article44MayDefer thirdReview majorIssue false = false := by
  cases thirdReview <;> cases majorIssue <;> decide

example : article44MayDefer true true true = true := by decide
example : article44MayDefer true true false = false := by decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市人民代表大会及其常务委员会立法条例»
