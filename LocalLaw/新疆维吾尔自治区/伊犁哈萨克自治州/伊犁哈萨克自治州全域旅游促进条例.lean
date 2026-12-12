import Std

/- 《伊犁哈萨克自治州全域旅游促进条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2020-12-29，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州全域旅游促进条例»

/- 原文
第十七条　州、地区、县(市)人民政府（行政公署）应当每年对全域旅游发展规划的实施情况组织评估，向本级人民代表大会常务委员会或者地区人大工作委员会报告，并向社会公布。
-/

/- 年度规划实施评估。州、地区、县市有关政府机关每年组织评估，向对应人大机构报告并向社会公布。 -/
def annualReviewComplete (assessed reported published : Bool) : Bool :=
  assessed && reported && published

theorem annualReviewRequiresReport (reported : Bool) :
    annualReviewComplete true reported true = reported := by
  cases reported <;> decide

example : annualReviewComplete true true true = true := by decide
example : annualReviewComplete true false true = false := by decide

/- 原文
第四十九条　利用公共资源建设的旅游景区应当按照法律、法规和有关规定对残疾人、老年人、军人、学生等特定对象实行门票免费或者优惠。
鼓励具备条件的旅游景区对前款规定的特定对象实行门票免费或者优惠。
提倡旅游景区对居民实行通票、年票或者淡季免票。
-/

/- 公共资源景区的门票优待。以适用法律法规及有关规定确定对象范围，公共资源建设的景区须对适用对象实行免票或优惠。 -/
def ticketDutyMet (publicResources eligible free discounted : Bool) : Bool :=
  !(publicResources && eligible) || free || discounted

theorem eligiblePublicTicketAlternatives (free discounted : Bool) :
    ticketDutyMet true true free discounted = (free || discounted) := by
  cases free <;> cases discounted <;> decide

example : ticketDutyMet true true false true = true := by decide
example : ticketDutyMet true true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州全域旅游促进条例»
