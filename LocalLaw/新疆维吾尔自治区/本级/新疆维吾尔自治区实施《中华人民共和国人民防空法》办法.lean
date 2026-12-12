import Std

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国人民防空法》办法»

/- 原文
第七条　人民防空经费由县级以上人民政府和社会共同负担。
县级以上人民政府负担的人民防空建设经费列入同级财政预算，其比例按照国家和自治区有关规定执行。
社会负担的人民防空经费包括：
（一）修建防空地下室的经费；
（二）修建本单位人员与物资掩蔽工程的经费；
（三）依法应当由社会负担的其他人民防空经费。
-/

/- 政府负担的建设经费预算。县级以上政府负担的建设经费列入同级财政预算，比例按国家和自治区有关规定执行。 -/
def art7GovernmentBudget (sameLevelBudget lawfulProportion : Bool) : Bool :=
  sameLevelBudget && lawfulProportion

theorem governmentBudget_both (sameLevel proportion : Bool) :
    art7GovernmentBudget sameLevel proportion = true ↔
      sameLevel = true ∧ proportion = true := by
  cases sameLevel <;> cases proportion <;> decide

example : art7GovernmentBudget true true = true := by decide
example : art7GovernmentBudget false true = false := by decide

/- 原文
第十九条　除国家和自治区规定外，任何单位和个人不得批准减免防空地下室的建筑面积和人民防空工程易地建设费。
-/

/- 易地建设费减免限制。易地建设费减免的批准受国家和自治区有关规定限制。 -/
def art19FeeReductionProhibited (approved applicableProvision : Bool) : Bool :=
  approved && !applicableProvision

theorem feeReduction_prohibitedWithoutBasis (approved : Bool) :
    art19FeeReductionProhibited approved false = approved := by
  cases approved <;> decide

example : art19FeeReductionProhibited true false = true := by decide
example : art19FeeReductionProhibited true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国人民防空法》办法»
