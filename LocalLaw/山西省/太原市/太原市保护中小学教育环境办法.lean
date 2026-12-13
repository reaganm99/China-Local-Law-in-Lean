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


/- 《太原市保护中小学教育环境办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612871e77e2ff4
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
-/

namespace LocalLaw.«山西省».«太原市».«太原市保护中小学教育环境办法».Extra2

/- 原文
第二条　本办法所称教育环境，主要是指直接影响中小学生健康成长的学校、社会和家庭环境。
-/

/- 教育环境定义。直接影响中小学生健康成长的学校、社会和家庭环境为主要范围。 -/
inductive Context where
  | school | social | family | other
def withinMainScope (directEffect : Bool) (context : Context) : Bool :=
  directEffect && match context with
  | .school | .social | .family => true
  | .other => false
theorem directEffectRequired (context : Context) : withinMainScope false context = false := by
  cases context <;> decide
example : withinMainScope true .family = true := by decide
example : withinMainScope true .other = false := by decide

/- 原文
第十条　学校要重视安全环境建设，建立安全教育制度，制定安全防范措施。
-/

/- 学校安全教育制度。学校应建立安全教育制度。 -/
def safetyEducationDutyMet (school hasSystem : Bool) : Bool := !school || hasSystem
theorem schoolWithoutSystemFailsDuty : safetyEducationDutyMet true false = false := by decide
example : safetyEducationDutyMet true true = true := by decide
example : safetyEducationDutyMet true false = false := by decide

/- 原文
第十六条　营业性的电子游戏机、台球、歌舞厅、卡拉ＯＫ厅及其他中小学生和未成年人不宜进入的场所，均应当在显著位置设立禁止中小学生入内的标志，并采取有效措施禁止中小学生进入。
-/

/- 营业场所义务。所列场所须在显著位置设禁止中小学生入内的标志，并有效禁止其进入。 -/
def admissionDutyMet (covered conspicuousSign effectiveRestriction : Bool) : Bool :=
  !covered || (conspicuousSign && effectiveRestriction)
theorem signAloneInsufficient : admissionDutyMet true true false = false := by decide
example : admissionDutyMet true true true = true := by decide
example : admissionDutyMet true false true = false := by decide

/- 原文
第十七条　交通主管部门要在临街学校的街道上设置禁止机动车鸣号标志。
-/

/- 临街学校道路禁鸣标志。交通主管部门在临街学校的街道设置禁止机动车鸣号标志。 -/
def hornSignDutyMet (streetFrontSchool posted : Bool) : Bool := !streetFrontSchool || posted
theorem schoolStreetRequiresSign : hornSignDutyMet true false = false := by decide
example : hornSignDutyMet true true = true := by decide
example : hornSignDutyMet true false = false := by decide

/- 原文
第二十三条　在学校附近不允许从事有严重污染和噪音的生产经营活动。
-/

/- 校旁生产经营限制。禁止在学校附近从事有严重污染和噪音的生产经营活动。 -/
def businessBarred (nearSchool business seriousPollution noise : Bool) : Bool :=
  nearSchool && business && seriousPollution && noise
theorem outsideSchoolVicinity (business seriousPollution noise : Bool) :
    businessBarred false business seriousPollution noise = false := by rfl
example : businessBarred true true true true = true := by decide
example : businessBarred false true true true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市保护中小学教育环境办法».Extra2
