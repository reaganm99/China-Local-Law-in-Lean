import Std

/- 《果洛藏族自治州促进藏医药发展条例》
果洛藏族自治州人民代表大会常务委员会 · 索引公布日 2024-08-15，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
-/

namespace LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州促进藏医药发展条例»

/- 原文
第四条　州、县人民政府应当将藏医药事业纳入国民经济和社会发展规划、国土空间规划，统筹藏医药区域发展布局，建立健全藏医药管理体系、服务体系、产业体系和保障体系，推进藏医药与经济社会协调发展。
-/

/- 州县政府的规划编制。州、县人民政府应将藏医药事业同时纳入国民经济和社会发展规划、国土空间规划。 -/
def includedInBothDevelopmentPlans (inSocioeconomicPlan inSpatialPlan : Bool) : Prop :=
  inSocioeconomicPlan = true ∧ inSpatialPlan = true

theorem sectorIncludedInSpatialPlan {inSocioeconomicPlan inSpatialPlan : Bool}
    (h : includedInBothDevelopmentPlans inSocioeconomicPlan inSpatialPlan) :
    inSpatialPlan = true :=
  h.2

example : includedInBothDevelopmentPlans true true := by unfold includedInBothDevelopmentPlans; decide
example : ¬ includedInBothDevelopmentPlans true false := by unfold includedInBothDevelopmentPlans; decide

/- 原文
第四十三条　州、县人民政府应当为藏医药传承创新发展提供政策支持和条件保障，将藏医药发展经费纳入本级财政预算，设立藏医药传承创新发展专项资金，重点用于藏药材种植养殖、资源保护、良种繁育、藏医药服务、传承创新、机构发展、教育科研、成果转化、文化及产业发展。
-/

/- 州县政府的预算与专项资金。州、县政府应将发展经费纳入本级财政预算，并设立传承创新发展专项资金。 -/
def meetsBudgetAndFundDuties (inOwnLevelBudget hasDedicatedFund : Bool) : Prop :=
  inOwnLevelBudget = true ∧ hasDedicatedFund = true

theorem dedicatedFundRequiresBudgetInclusion :
    ¬ meetsBudgetAndFundDuties false true := by unfold meetsBudgetAndFundDuties; decide

example : meetsBudgetAndFundDuties true true := by unfold meetsBudgetAndFundDuties; decide
example : ¬ meetsBudgetAndFundDuties true false := by unfold meetsBudgetAndFundDuties; decide

end LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州促进藏医药发展条例»


/- 《果洛藏族自治州促进藏医药发展条例》
果洛藏族自治州人民代表大会常务委员会 · 索引公布日 2024-08-15，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
-/

namespace LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州促进藏医药发展条例».Extra3

/- 原文
第三条　发展藏医药事业应当遵循藏医药发展规律，坚持继承、保护、发展和创新相结合，实行藏医西医并重的方针，保持和发挥藏医药在治未病、疾病治疗、传染病防治、疾病康复等方面的特色和优势，运用现代科学技术，促进藏医药理论和实践的发展。
-/

/- 藏医药事业发展方针。坚持继承保护发展创新相结合，藏医与西医并重 -/
def tibetanMedicineDevelopmentPrinciples (inheritanceAndProtection developmentAndInnovation equalEmphasisOnTibetanAndWesternMedicine : Bool) : Bool :=
  inheritanceAndProtection && developmentAndInnovation && equalEmphasisOnTibetanAndWesternMedicine

theorem tibetanMedicineDevelopmentPrinciplesBoundary :
    tibetanMedicineDevelopmentPrinciples true true true = true ∧ tibetanMedicineDevelopmentPrinciples true true false = false := by decide

example : tibetanMedicineDevelopmentPrinciples true true true = true := by decide
example : tibetanMedicineDevelopmentPrinciples true true false = false := by decide

/- 原文
第十三条　州、县人民政府卫生健康和医疗保障部门应当建立藏医优势病种临床诊疗方案库，依据临床诊疗评价及用药特点，研究形成医保支付规范、疗效确切、用药合理实用、便于推广的诊疗方案，推动诊疗方案规范化建设。
-/

/- 机构职责和医保支付规范。州县卫健和医保部门建立藏医优势病种方案库并推动医保支付规范化 -/
def tibetanMedicineProgramGovernance (prefectureCountyHealthAndInsuranceAuthorities programRepository standardizedInsurancePayment : Bool) : Bool :=
  prefectureCountyHealthAndInsuranceAuthorities && programRepository && standardizedInsurancePayment

theorem tibetanMedicineProgramGovernanceBoundary :
    tibetanMedicineProgramGovernance true true true = true ∧ tibetanMedicineProgramGovernance true true false = false := by decide

example : tibetanMedicineProgramGovernance true true true = true := by decide
example : tibetanMedicineProgramGovernance true true false = false := by decide

end LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州促进藏医药发展条例».Extra3
