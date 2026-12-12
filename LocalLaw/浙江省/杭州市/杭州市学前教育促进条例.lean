import Std

/- 《杭州市学前教育促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2011-12-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市学前教育促进条例»

/- 原文
第十条　在学前教育机构布点不足的区域，各级人民政府可以在符合基本办园条件的前提下，将空置楼宇、厂房和校舍等置换、改造为学前教育设施。
中小学布局调整后闲置的校舍及其附属设施应当优先用于举办学前教育机构。
-/

/- 第一款的闲置房产置换、改造条件。学前教育机构布点不足且符合基本办园条件时，可按本款利用空置楼宇、厂房、校舍等 -/
def facilityConversionEligible
    (shortage meetsBasicStandards vacantPremises : Bool) : Bool :=
  shortage && meetsBasicStandards && vacantPremises

theorem facilityConversionBlockedWithoutStandards (shortage vacantPremises : Bool) :
    facilityConversionEligible shortage false vacantPremises = false := by
  cases shortage <;> rfl

example : facilityConversionEligible true true true = true := by decide
example : facilityConversionEligible false true true = false := by decide
example : facilityConversionEligible true true false = false := by decide

/- 原文
第二十八条　市和区、县（市）人民政府应当逐步提高学前教育事业费在教育事业费中所占比例。各区学前教育事业费应当达到同级教育事业费的8%以上，各县（市）应当达到5%以上。
市本级和各区、县（市）在地方教育附加中按不低于20%比例安排学前教育专项资金。
市和区、县（市）人民政府每年从土地出让收益中计提一定比例的学前教育专项资金。
-/

/- 前两款的明确比例下限。区、县（市）事业费下限分别为同级教育事业费的8%和5%，市本级及区、县（市）的地方教育附加专项资金下限均为20% -/
inductive LocalFundingLevel where
  | city | district | county

def meetsFundingMinimums (level : LocalFundingLevel)
    (preschoolExpense totalEducationExpense earmarkedFunds educationSurcharge : Nat) : Prop :=
  (match level with
  | .city => True
  | .district => 8 * totalEducationExpense ≤ 100 * preschoolExpense
  | .county => 5 * totalEducationExpense ≤ 100 * preschoolExpense) ∧
    20 * educationSurcharge ≤ 100 * earmarkedFunds

theorem districtFundingRequiresBothMinimums
    {preschoolExpense totalEducationExpense earmarkedFunds educationSurcharge : Nat}
    (meets : meetsFundingMinimums .district preschoolExpense totalEducationExpense
      earmarkedFunds educationSurcharge) :
    8 * totalEducationExpense ≤ 100 * preschoolExpense ∧
      20 * educationSurcharge ≤ 100 * earmarkedFunds := meets

example : meetsFundingMinimums .district 8 100 20 100 := by
  unfold meetsFundingMinimums
  decide

example : ¬ meetsFundingMinimums .district 7 100 20 100 := by
  unfold meetsFundingMinimums
  decide

example : ¬ meetsFundingMinimums .county 5 100 19 100 := by
  unfold meetsFundingMinimums
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市学前教育促进条例»
