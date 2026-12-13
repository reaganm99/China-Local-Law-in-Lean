import Std

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2024-08-31，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州伊犁马保护与利用条例»

/- 原文
第五条　伊犁哈萨克自治州人民政府（以下简称自治州人民政府），塔城、阿勒泰地区行政公署（以下简称地区行政公署），伊犁马优势产区县（市）人民政府（以下简称优势产区县（市）人民政府）统筹伊犁马保护与利用，组织编制伊犁马产业发展专项规划，纳入国民经济和社会发展规划，将伊犁马保护与利用经费列入本级财政预算。
-/

/- 规划与预算。有关政府和地区行政公署应编制产业专项规划、纳入国民经济和社会发展规划，并将相关经费列入本级财政预算。 -/
def Article5PlanningBudget (responsible prepared integrated budgeted : Bool) : Bool :=
  !responsible || (prepared && integrated && budgeted)

theorem article5_budgetRequired (prepared integrated : Bool) :
    Article5PlanningBudget true prepared integrated false = false := by
  cases prepared <;> cases integrated <;> rfl

example : Article5PlanningBudget true true true true = true := by decide
example : Article5PlanningBudget true true false true = false := by decide

/- 原文
第二十二条　自治州人民政府，地区行政公署，优势产区县（市）人民政府应当制定优惠政策，在资金安排、人才引进、项目扶持、土地使用、品牌宣传等方面给予支持。
鼓励金融、保险机构提供支持伊犁马产业发展的信贷和保险产品。
-/

/- 产业优惠政策。有关政府和地区行政公署应制定优惠政策并给予资金、人才、项目、用地及品牌宣传等支持。 -/
def Article22Support
    (responsible policy funds talent projects land publicity : Bool) : Bool :=
  !responsible || (policy && funds && talent && projects && land && publicity)

theorem article22_policyRequired (funds talent projects land publicity : Bool)
    (h : Article22Support true false funds talent projects land publicity = true) :
    False := by
  simp [Article22Support] at h

example : Article22Support true true true true true true true = true := by decide
example : Article22Support true true true true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州伊犁马保护与利用条例»


/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2024-08-31，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州伊犁马保护与利用条例».Extra2

/- 原文
第二条　本条例所称伊犁马是指原产于伊犁哈萨克自治州，以哈萨克马母马为基础，经长期培育、遗传改良，符合国家农业行业伊犁马标准的马。
-/

/- 认定范围。法定伊犁马须原产自治州、以哈萨克母马为基础并符合国家农业行业标准。 -/
def yiliHorseDefinition2 (nativeToPrefecture kazakhMareLine meetsNationalIndustryStandard : Bool) : Bool := nativeToPrefecture && kazakhMareLine && meetsNationalIndustryStandard
theorem yiliHorseDefinition2Positive : yiliHorseDefinition2 true true true = true := rfl
example : yiliHorseDefinition2 true true true = true := rfl
example : yiliHorseDefinition2 true true false = false := rfl

/- 原文
第四条　伊犁马保护与利用坚持种质特性保护优先、政府引领、市场主导、社会参与、高效利用的原则。
-/

/- 全文。保护利用坚持种质保护优先、政府引领、市场主导、社会参与及高效利用。 -/
def yiliHorseGovernance4 (germplasmPriority governmentGuidance marketLead broadParticipation efficientUse : Bool) : Bool := germplasmPriority && governmentGuidance && marketLead && broadParticipation && efficientUse
theorem yiliHorseGovernance4Positive : yiliHorseGovernance4 true true true true true = true := rfl
example : yiliHorseGovernance4 true true true true true = true := rfl
example : yiliHorseGovernance4 true true false true true = false := rfl

/- 原文
第九条　伊犁马遗传改良坚持杂交改良与本品种选育结合，品种登记与性能测定协同，巩固伊犁马种质特性，提升专项性能，培育满足市场需求的多元化、专门化伊犁马新类型。
-/

/- 登记监管原则。伊犁马遗传改良的品种登记与性能测定须协同。 -/
def yiliHorseRegistration9 (yiliHorseImprovement breedRegistration performanceEvaluation coordinated : Bool) : Bool := yiliHorseImprovement && breedRegistration && performanceEvaluation && coordinated
theorem yiliHorseRegistration9Positive : yiliHorseRegistration9 true true true true = true := rfl
example : yiliHorseRegistration9 true true true true = true := rfl
example : yiliHorseRegistration9 true false true true = false := rfl

/- 原文
第十二条　鼓励支持伊犁马核心育种场建设。伊犁马核心育种场应当制定育种方案，引进的种马须符合方案要求。
核心育种场应当采取分类培育、分区管理、分群饲养、分级定等措施，开展伊犁马杂交改良与本品种选育，对达到育种目标的群体实施横交固定与选育，引领和示范伊犁马专门化新类型培育。
-/

/- 第一款准入。核心育种场应制定方案，所引入种马须符合方案。 -/
def coreFarmAdmission12 (coreFarm formalBreedingPlan introducedHorse conformsToPlan : Bool) : Bool := coreFarm && formalBreedingPlan && introducedHorse && conformsToPlan
theorem coreFarmAdmission12Positive : coreFarmAdmission12 true true true true = true := rfl
example : coreFarmAdmission12 true true true true = true := rfl
example : coreFarmAdmission12 true true true false = false := rfl

/- 原文
第二十六条　本条例自2024年10月1日起施行。
-/

/- 施行日。自2024年10月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencedFrom26 (date : Nat) : Bool := decide (20241001 ≤ date)
theorem horseOrdinanceStarts26 : commencedFrom26 20241001 = true := by decide
example : commencedFrom26 20241002 = true := by decide
example : commencedFrom26 20240930 = false := by decide

/- 原文
第二十七条　本条例所称种质特性是指生物体遗传物质（种质）中所固有并能稳定遗传的一系列特性。
本条例所称遗传物质保护是对DNA、RNA、染色体以及其他生物体遗传信息载体的保护措施。
-/

/- 第一款法律定义。种质特性为固有且能稳定遗传的特性。 -/
def germplasmTraitDefinition27 (inherentInGeneticMaterial consistentlyInherited : Bool) : Bool := inherentInGeneticMaterial && consistentlyInherited
theorem germplasmTraitDefinition27Positive : germplasmTraitDefinition27 true true = true := rfl
example : germplasmTraitDefinition27 true true = true := rfl
example : germplasmTraitDefinition27 true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州伊犁马保护与利用条例».Extra2
