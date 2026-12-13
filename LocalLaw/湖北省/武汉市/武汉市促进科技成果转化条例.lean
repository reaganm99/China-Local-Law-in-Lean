import Std

/- 《武汉市促进科技成果转化条例》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市促进科技成果转化条例»

/- 原文
第二十一条　从事科技成果转化活动，除按照本条例的规定享受优惠外，还可以享受国家和省、市规定的其他优惠。
-/

/- 科技转化适用其他优惠。科技成果转化可以同时适用符合条件的国家、省、市其他优惠 -/
def technologyTransferSupplementaryBenefits (technologyTransfer qualifiesForSeparateBenefit national provincial municipal : Bool) : Bool :=
  technologyTransfer && qualifiesForSeparateBenefit && (national || provincial || municipal)

theorem technologyTransferSupplementaryBenefitsBoundary :
    technologyTransferSupplementaryBenefits true true true true true = true ∧ technologyTransferSupplementaryBenefits true false true true true = false := by decide

example : technologyTransferSupplementaryBenefits true true true true true = true := by decide
example : technologyTransferSupplementaryBenefits true false true true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市促进科技成果转化条例»
