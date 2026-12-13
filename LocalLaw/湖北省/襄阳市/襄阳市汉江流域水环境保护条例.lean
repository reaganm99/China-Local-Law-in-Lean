import Std

/- 《襄阳市汉江流域水环境保护条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2016-12-19，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市汉江流域水环境保护条例»

/- 原文
第十三条　重点保护区以外的汉江干流洲滩实行原生态保护，除执行本条例第十二条规定外,不得从事畜禽养殖、放牧、餐饮经营等可能污染水环境的活动。
本条例实施前,前款规定区域内已经存在的养殖、餐饮场所，由所在地县（市、区）人民政府依法限期拆除。
-/

/- 重点保护区以外的汉江干流洲滩。该区域禁止可能污染水环境的活动，条例施行前已存在的养殖、餐饮场所由所在地县级人民政府依法限期拆除。 -/
def pollutingActivityProhibited (coveredMainstreamShoal potentiallyPolluting : Bool) :
    Bool :=
  coveredMainstreamShoal && potentiallyPolluting

def deadlineRemovalRequired (coveredMainstreamShoal preexisting farming catering : Bool) :
    Bool :=
  coveredMainstreamShoal && preexisting && (farming || catering)

theorem preexistingCateringSiteSubjectToRemoval :
    deadlineRemovalRequired true true false true = true := by decide

example : deadlineRemovalRequired true false false true = false := by decide
example : pollutingActivityProhibited true true = true := by decide
example : pollutingActivityProhibited false true = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市汉江流域水环境保护条例»
