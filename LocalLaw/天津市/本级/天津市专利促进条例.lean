import Std

/- 《天津市专利促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2025-09-24，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
-/

namespace LocalLaw.«天津市».«天津市专利促进条例»

/- 原文
第十八条　本市建立专利合规性承诺制度。单位或者个人申请政府资金、参评政府奖项等活动涉及专利的，应当以书面形式作出相关产品、服务或者项目不侵犯他人专利权的承诺，并约定违背承诺的责任。
鼓励市场主体在交易、投资、合作等市场活动中作出不侵犯他人专利权的承诺。
-/

/- 第一款政府资金申请与政府奖项参评。活动涉及专利时，需提交书面不侵权承诺并约定违约责任 -/
def commitmentCheck (funding award patent written liability : Bool) : Bool :=
  !((funding || award) && patent) || (written && liability)

theorem missingLiabilityFails (funding award : Bool)
    (covered : (funding || award) = true) :
    commitmentCheck funding award true true false = false := by
  simp [commitmentCheck, covered]

example : commitmentCheck true false true true true = true := by decide
example : commitmentCheck false true true true false = false := by decide
example : commitmentCheck false true false false false = true := by decide

end LocalLaw.«天津市».«天津市专利促进条例»
