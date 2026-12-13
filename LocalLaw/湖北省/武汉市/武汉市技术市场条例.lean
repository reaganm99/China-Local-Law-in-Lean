import Std

/- 《武汉市技术市场条例》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市技术市场条例»

/- 原文
第三条　技术交易当事人的合法权益受法律保护。
-/

/- 技术交易当事人的权益保护范围。法律保护技术交易当事人的合法权益 -/
def protection3 (technicalTransactionParty lawfulInterest : Bool) : Bool :=
  technicalTransactionParty && lawfulInterest
theorem unlawfulClaimOutsideProtection : protection3 true false = false := rfl
example : protection3 true true = true := rfl
example : protection3 false true = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市技术市场条例»
