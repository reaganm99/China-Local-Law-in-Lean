import Std

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2010-11-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
-/

namespace LocalLaw.«上海市».«上海市实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第十五条　各级人民政府应当重视发挥归侨、侨眷、华侨以及其他境外学有所长人员的人才资源优势，鼓励他们在本市创业发展，或者以其他方式为本市经济社会发展服务。
归侨在本市工作一年以上并从事专业工作的，可以参加本专业职称资格评定，其在境外的本专业工作年限和成果，可以作为本专业职称资格评定的依据。
对在本市工作的华侨以及其他境外学有所长的人员，有关部门应当在创业扶持、配偶就业、子女就读等方面提供便利。
-/

/- 第二款参加本专业职称资格评定的条件。归侨在本市工作满一年且从事专业工作，可以参加本专业职称资格评定。以完整工作月数表示该年限。 -/
def professionalTitleEligible (returnedOverseasChinese : Bool)
    (monthsWorkedInShanghai : Nat) (professionalWork : Bool) : Bool :=
  returnedOverseasChinese && decide (12 ≤ monthsWorkedInShanghai) && professionalWork

theorem eligible_for_professional_title (months : Nat) (yearWorked : 12 ≤ months) :
    professionalTitleEligible true months true = true := by
  simp [professionalTitleEligible, yearWorked]

example : professionalTitleEligible true 12 true = true := by decide
example : professionalTitleEligible true 11 true = false := by decide
example : professionalTitleEligible true 12 false = false := by decide

/- 原文
第二十九条　归侨、侨眷全家出境定居，需要保留原承租的公有居住房屋，而且按照本市有关规定允许继续保持租赁关系的，房屋管理部门应当为其办理相应的手续。
-/

/- 保留原承租公有居住房屋的手续。归侨、侨眷全家出境定居，且有保留原承租公有居住房屋的需要并符合本市继续保持租赁关系的规定时，房屋管理部门应办理手续。 -/
def mustProcessPublicHousingRetention (coveredHousehold wholeHouseholdSettlesAbroad
    needsToRetainOriginalPublicRental continuedTenancyPermitted : Bool) : Bool :=
  coveredHousehold && wholeHouseholdSettlesAbroad &&
    needsToRetainOriginalPublicRental && continuedTenancyPermitted

theorem no_processing_without_continued_tenancy (covered settles needs : Bool) :
    mustProcessPublicHousingRetention covered settles needs false = false := by
  simp [mustProcessPublicHousingRetention]

example : mustProcessPublicHousingRetention true true true true = true := by decide
example : mustProcessPublicHousingRetention true true true false = false := by decide
example : mustProcessPublicHousingRetention true false true true = false := by decide

end LocalLaw.«上海市».«上海市实施《中华人民共和国归侨侨眷权益保护法》办法»
