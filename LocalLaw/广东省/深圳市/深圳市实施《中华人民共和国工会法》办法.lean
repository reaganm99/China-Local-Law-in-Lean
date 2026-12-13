import Std

/- 《深圳市实施《中华人民共和国工会法》办法》
深圳市人民代表大会常务委员会 · 索引公布日 2008-06-27
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市实施《中华人民共和国工会法》办法»

/- 原文
第四十二条　市、区总工会所属的职工文化教育和疗养、休养设施按照国家有关规定参照同类公益设施管理。
-/

/- 总工会公共福利设施管理依据。市区总工会所属职工文化教育疗养休养设施按国家规定参照同类公益设施管理 -/
def tradeUnionFacilitiesAdministration (municipalOrDistrictUnionFacility staffCultureEducation staffRecuperation : Bool) : Bool :=
  municipalOrDistrictUnionFacility && (staffCultureEducation || staffRecuperation)

theorem tradeUnionFacilitiesAdministrationBoundary :
    tradeUnionFacilitiesAdministration true true true = true ∧ tradeUnionFacilitiesAdministration false true true = false := by decide

example : tradeUnionFacilitiesAdministration true true true = true := by decide
example : tradeUnionFacilitiesAdministration false true true = false := by decide

/- 原文
第五十三条　用人单位未及时足额拨缴工会经费、建会筹备金的，除应当及时补交应缴金额外，还应当自应缴之日起按照中国人民银行规定的同期借贷逾期罚息标准支付利息。
-/

/- 用人单位拨缴经费逾期利息。未及时足额拨缴经费筹备金的用人单位须补交，并自应缴之日起按同期逾期罚息标准付息 -/
def overdueUnionContributionInterest (employer unionDues preparationFund onTime paidInFull : Bool) : Bool :=
  employer && (unionDues || preparationFund) && (!onTime || !paidInFull)

theorem overdueUnionContributionInterestBoundary :
    overdueUnionContributionInterest true true true true false = true ∧ overdueUnionContributionInterest true true true true true = false := by decide

example : overdueUnionContributionInterest true true true true false = true := by decide
example : overdueUnionContributionInterest true true true true true = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市实施《中华人民共和国工会法》办法»
