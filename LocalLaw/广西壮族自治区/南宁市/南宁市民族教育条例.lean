import Std

/- 《南宁市民族教育条例》
南宁市人民代表大会常务委员会 · 索引公布日 2011-02-09
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市民族教育条例»

/- 原文
第二十条　市、县民族高中和民族中等职业学校、民族班主要面向民族地区招收品学兼优、家庭经济困难的少数民族应届初中毕业生。
-/

/- 全文。所列民族学校和民族班主要招收民族地区符合族属、应届、品学及经济条件的学生。 -/
def primaryAdmissionsTarget20 (listedEthnicSchool ethnicArea minority graduatingMiddleSchool academicAndConduct financialDifficulty : Bool) : Bool := listedEthnicSchool && ethnicArea && minority && graduatingMiddleSchool && academicAndConduct && financialDifficulty
theorem primaryAdmissionsTarget20Positive : primaryAdmissionsTarget20 true true true true true true = true := rfl
example : primaryAdmissionsTarget20 true true true true true true = true := rfl
example : primaryAdmissionsTarget20 true true true false true true = false := rfl

/- 原文
第二十一条　市属民族高中、民族班面向市辖各县（区）招生，各县民族高中面向本县招生。
-/

/- 全文。市属民族高中和班面向所辖各县区，县属民族高中面向本县。 -/
def admissionTerritory21 (cityEthnicHighOrClass applicantInCityCountyOrDistrict countyEthnicHigh applicantInOwnCounty : Bool) : Bool := (cityEthnicHighOrClass && applicantInCityCountyOrDistrict) || (countyEthnicHigh && applicantInOwnCounty)
theorem admissionTerritory21Positive : admissionTerritory21 true true false false = true := rfl
example : admissionTerritory21 true true false false = true := rfl
example : admissionTerritory21 false true true false = false := rfl

/- 原文
第三十四条　对贫困、边远的民族地区中小学校、各类民族学校和民族班减免学生的学杂费、课本费、寄宿费和补贴的生活费，由市、县（区）财政拨专款解决。
-/

/- 全文。市县区财政专项解决边远贫困民族地区所列学校及民族班费用减免和生活补贴。 -/
def educationFundAppropriation34 (cityOrCountyDistrictFinance eligibleSchool coversReducedFees orLivingSubsidy dedicatedFunds : Bool) : Bool := cityOrCountyDistrictFinance && eligibleSchool && (coversReducedFees || orLivingSubsidy) && dedicatedFunds
theorem educationFundAppropriation34Positive : educationFundAppropriation34 true true false true true = true := rfl
example : educationFundAppropriation34 true true false true true = true := rfl
example : educationFundAppropriation34 true true true false false = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市民族教育条例»
