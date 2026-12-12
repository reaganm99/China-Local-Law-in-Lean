import Std

/- 《甘南藏族自治州黄河文化保护条例》
甘南藏族自治州人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州黄河文化保护条例»

/- 原文
第四十六条　自治州、县（市）人民政府有关部门编制的相关规划中涉及黄河文化保护用地布局与空间管控的内容，应当纳入国土空间详细规划，并依法向社会公布。
经规划确定的黄河文化保护建设用地，未经法定程序，不得改变用途。
-/

/- 第二款建设用地用途。经规划确定的黄河文化保护建设用地，未经法定程序不得改变用途。 -/
def culturalLandUseChangeProhibited (designatedByPlan lawfulProcedure : Bool) : Bool :=
  designatedByPlan && !lawfulProcedure

theorem plannedLandChangeWithoutProcedure :
    culturalLandUseChangeProhibited true false = true := by
  decide

example : culturalLandUseChangeProhibited true false = true := by decide
example : culturalLandUseChangeProhibited true true = false := by decide
example : culturalLandUseChangeProhibited false false = false := by decide

/- 原文
第四十九条　公民、法人和其他组织通过公益性社会团体或者县级以上人民政府及其有关部门捐赠财产用于黄河文化保护传承弘扬的，依法享受税收优惠。捐赠人对捐赠的黄河文化设施可以依法留名纪念。
-/

/- 第一句捐赠税收优惠。公民、法人和其他组织通过规定渠道捐赠财产用于黄河文化保护传承弘扬的，依法享受税收优惠。 -/
def culturalDonationMeetsArticleConditions
    (throughPublicInterestBody throughCountyOrHigherGovernmentOrDepartment culturalPurpose : Bool) : Bool :=
  (throughPublicInterestBody || throughCountyOrHigherGovernmentOrDepartment) && culturalPurpose

theorem publicInterestDonationMeetsArticleConditions
    (throughGovernment : Bool) :
    culturalDonationMeetsArticleConditions true throughGovernment true = true := by
  cases throughGovernment <;> decide

example : culturalDonationMeetsArticleConditions false true true = true := by decide
example : culturalDonationMeetsArticleConditions false false true = false := by decide
example : culturalDonationMeetsArticleConditions true false false = false := by decide

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州黄河文化保护条例»
