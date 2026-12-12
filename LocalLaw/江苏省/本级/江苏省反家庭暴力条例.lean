import Std

/- 《江苏省反家庭暴力条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
-/

namespace LocalLaw.«江苏省».«本级».«江苏省反家庭暴力条例»

/- 原文
第三十八条　人民法院审理涉及家庭暴力的案件，应当安排具有婚姻家庭或者反家庭暴力专业知识的审判人员审理。
当事人申请或者人民法院认为必要时，人民法院可以委托家事调查员对家庭暴力案件进行调查或者签发律师调查令进行取证。
-/

/- 第二款家事调查与调查令程序。当事人提出申请或者法院认为必要，法院可以委托家事调查员调查或者签发律师调查令取证。 -/
def familyInquiryAvailable (partyRequested courtDeemsNecessary : Bool) : Bool :=
  partyRequested || courtDeemsNecessary

theorem family_inquiry_when_court_deems_necessary (partyRequested : Bool) :
    familyInquiryAvailable partyRequested true = true := by
  cases partyRequested <;> rfl

example : familyInquiryAvailable true false = true := rfl
example : familyInquiryAvailable false false = false := rfl

/- 原文
第五十二条　有关部门、单位不履行反家庭暴力工作职责，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
-/

/- 公益诉讼的职责及利益条件。有关部门或单位未履行工作职责并因此损害社会公共利益时，检察院可以依法提起公益诉讼。 -/
def publicInterestSuitConditions (dutyUnfulfilled resultingPublicHarm : Bool) : Bool :=
  dutyUnfulfilled && resultingPublicHarm

theorem public_interest_suit_requires_resulting_harm (dutyUnfulfilled : Bool) :
    publicInterestSuitConditions dutyUnfulfilled false = false := by
  cases dutyUnfulfilled <;> rfl

example : publicInterestSuitConditions true true = true := rfl
example : publicInterestSuitConditions true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省反家庭暴力条例»
