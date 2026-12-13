import Std

/- 《太原市保护中小学教育环境办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612871e77e2ff4
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
-/

namespace LocalLaw.«山西省».«太原市».«太原市保护中小学教育环境办法»

/- 原文
第十二条　禁止在校园内摆摊设点，从事以师生为消费对象的盈利性活动。
-/

/- 校内经营活动。校园内设摊且以师生为消费对象的盈利活动落入本条禁止范围 -/
def campusStallProhibited (onCampus stall targetsSchoolCommunity forProfit : Bool) : Bool :=
  onCampus && stall && targetsSchoolCommunity && forProfit

theorem nonprofitStallOutsideProhibition (onCampus stall targetsSchoolCommunity : Bool) :
    campusStallProhibited onCampus stall targetsSchoolCommunity false = false := by
  simp [campusStallProhibited]

example : campusStallProhibited true true true true = true := by decide
example : campusStallProhibited true true false true = false := by decide

/- 原文
第二十条　任何单位或者个人不得侵占、挤占学校校舍和场地，不得任意将学校的校舍场地改作他用，个别确实需要改变用途的，需经主管的教育行政部门报同级人民政府批准。
-/

/- 校舍和场地改变用途的例外。确需改变用途的个别情形由主管教育行政部门报同级人民政府批准 -/
def schoolUseChangeException
    (individualNecessity educationAuthorityReferral peerGovernmentApproval : Bool) : Bool :=
  individualNecessity && educationAuthorityReferral && peerGovernmentApproval

theorem referralAloneInsufficient (individualNecessity : Bool) :
    schoolUseChangeException individualNecessity true false = false := by
  simp [schoolUseChangeException]

example : schoolUseChangeException true true true = true := by decide
example : schoolUseChangeException true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市保护中小学教育环境办法»
