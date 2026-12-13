import Std

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
内蒙古自治区人民代表大会 · 索引公布日 2024-02-02，施行日 2024-02-04
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会及其常务委员会立法条例»

/- 原文
第四十四条　地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，可以暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
-/

/- 地方性法规案暂不付表决。经第二次或者第三次审议后仍有重大问题需进一步研究的，主任会议决定后可暂不付表决，交法定机构进一步研究 -/
def article44MayDefer (readings : Nat) (majorIssueNeedsStudy directorsDecided : Bool) : Bool :=
  (readings == 2 || readings == 3) && majorIssueNeedsStudy && directorsDecided

theorem article44_requires_directors_decision (readings : Nat) (majorIssueNeedsStudy : Bool) :
    article44MayDefer readings majorIssueNeedsStudy false = false := by
  simp [article44MayDefer]

example : article44MayDefer 3 true true = true := by decide
example : article44MayDefer 1 true true = false := by decide
example : article44MayDefer 2 false true = false := by decide

/- 原文
第五十七条　常务委员会对报请批准的地方性法规、自治条例和单行条例，一般经一次会议审查后交付表决；必要时，也可以经两次会议审查后交付表决。
-/

/- 报请批准法规的表决前审查。一般经一次会议审查后交付表决，必要时可经两次会议审查后交付表决 -/
def article57ReviewBeforeVote (reviews : Nat) (additionalReviewNecessary : Bool) : Bool :=
  (reviews == 1) || ((reviews == 2) && additionalReviewNecessary)

theorem article57_second_review_requires_necessity (necessary : Bool) :
    article57ReviewBeforeVote 2 necessary = necessary := by
  simp [article57ReviewBeforeVote]

example : article57ReviewBeforeVote 1 false = true := by decide
example : article57ReviewBeforeVote 2 true = true := by decide
example : article57ReviewBeforeVote 2 false = false := by decide
example : article57ReviewBeforeVote 3 true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会及其常务委员会立法条例»
