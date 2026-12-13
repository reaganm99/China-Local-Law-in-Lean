import Std

/- 《呼和浩特市建设工程招标投标管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市建设工程招标投标管理条例»

/- 原文
第二十八条　依法必须进行招标的建设工程的评标专家，应当从评标专家库中随机抽取。
技术复杂、专业性强或者国家有特殊要求的依法必须进行招标的建设工程，采取随机抽取方式确定的专家难以胜任评标工作的，招标人可以依法直接确定评标专家，并向住房和城乡建设行政主管部门报告。
-/

/- 必须招标工程评标专家的直接确定例外。三类特征之一与随机抽取难以胜任须同时成立 -/
def directExpertException (mandatory complex specialized specialRequirement inadequate : Bool) : Bool :=
  mandatory && (complex || specialized || specialRequirement) && inadequate

theorem directExpertExceptionFailsWithoutInadequacy (mandatory complex specialized specialRequirement : Bool) :
    directExpertException mandatory complex specialized specialRequirement false = false := by
  simp [directExpertException]

example : directExpertException true false true false true = true := by decide
example : directExpertException true false true false false = false := by decide

/- 原文
第四十一条　招标人要求中标人提供履约保证金或者其他形式履约担保的，招标人应当同时向中标人提供工程款支付担保，工程款支付担保金额不得低于履约担保金额。
-/

/- 要求履约担保时的工程款支付担保。须同时提供工程款支付担保，金额不得低于履约担保金额 -/
def paymentGuaranteeSatisfied (performanceRequired givenConcurrently : Bool)
    (performanceAmount paymentAmount : Nat) : Bool :=
  !performanceRequired || (givenConcurrently && decide (performanceAmount ≤ paymentAmount))

theorem equalAmountInsufficientWithoutConcurrentGuarantee (amount : Nat) :
    paymentGuaranteeSatisfied true false amount amount = false := by
  simp [paymentGuaranteeSatisfied]

example : paymentGuaranteeSatisfied true true 100 100 = true := by decide
example : paymentGuaranteeSatisfied true true 100 99 = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市建设工程招标投标管理条例»
