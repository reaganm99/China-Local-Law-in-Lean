import Std

/- 《杭州市工会劳动法律监督条例》
杭州市人民代表大会常务委员会 · 索引公布日 2006-12-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市工会劳动法律监督条例»

/- 原文
第十七条　《工会劳动法律监督意见书》由各级工会主席或者副主席签发。
《工会劳动法律监督建议书》由县级以上工会主席或者副主席签发。
《工会劳动法律监督意见书》和《工会劳动法律监督建议书》由市总工会统一印制。
-/

/- 两类文书的签发资格。主席或副主席可签发意见书，签发建议书还须达到县级 -/
def canSignOpinion (chair viceChair : Bool) : Bool :=
  chair || viceChair

def canSignRecommendation (chair viceChair countyOrAbove : Bool) : Bool :=
  canSignOpinion chair viceChair && countyOrAbove

theorem belowCountySignsOpinionOnly (chair viceChair : Bool)
    (eligible : canSignOpinion chair viceChair = true) :
    canSignOpinion chair viceChair = true ∧
      canSignRecommendation chair viceChair false = false := by
  exact ⟨eligible, by simp [canSignRecommendation]⟩

example : canSignRecommendation false true true = true := by decide
example : canSignRecommendation true false false = false := by decide

/- 原文
第十八条　工会对有违反劳动法律、法规、规章，严重侵犯劳动者合法权益的行为拒不改正的单位和个人，可以向新闻媒体通报。
-/

/- 向新闻媒体通报的条件。违反劳动法律规范、严重侵权且拒不改正时，工会可以通报 -/
def mediaNoticeAllowed (violated seriouslyInfringed refusedCorrection : Bool) : Bool :=
  violated && seriouslyInfringed && refusedCorrection

theorem noNoticeWithoutRefusal (violated seriouslyInfringed : Bool) :
    mediaNoticeAllowed violated seriouslyInfringed false = false := by
  simp [mediaNoticeAllowed]

example : mediaNoticeAllowed true true true = true := by decide
example : mediaNoticeAllowed true false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市工会劳动法律监督条例»
