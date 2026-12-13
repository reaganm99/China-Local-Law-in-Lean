import Std

/- 《吉林市水土保持条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市水土保持条例»

/- 原文
第一条　为预防和治理水土流失，保护和合理利用水土资源，减轻自然灾害，改善生态环境，发展生产，根据《中华人民共和国水土保持法》、《中华人民共和国水土保持法实施条例》和《吉林省水土保持条例》，结合我市实际，制定本条例。
-/

/- 立法目的。条例旨在预防治理水土流失及保护合理利用水土资源。 -/
def conservationPurpose (controlsErosion conservesResources : Bool) : Bool :=
  controlsErosion && conservesResources

theorem conservationPurposeWhen (conservesResources : Bool) : conservationPurpose true conservesResources = conservesResources := by
  simp [conservationPurpose]

example : conservationPurpose true true = true := by decide
example : conservationPurpose true false = false := by decide

/- 原文
第三条　凡在本市行政区域内的单位和个人，均须遵守本条例。
-/

/- 地域及主体范围。位于本市行政区域内的单位和个人均须遵守条例。 -/
def ordinanceApplies (inCity organizationOrIndividual : Bool) : Bool :=
  inCity && organizationOrIndividual

theorem ordinanceAppliesWhen (organizationOrIndividual : Bool) : ordinanceApplies true organizationOrIndividual = organizationOrIndividual := by
  simp [ordinanceApplies]

example : ordinanceApplies true true = true := by decide
example : ordinanceApplies true false = false := by decide

/- 原文
第八条　各级人民政府每年都应安排一定数额的水土保持资金，并要在小型农田水利补助费中提取百分之二十用于水土保持。
-/

/- 农田水利补助经费提取。小型农田水利补助费的百分之二十用于水土保持。 -/
def conservationAllocation (subsidy allocation : Nat) : Bool :=
  decide (allocation * 100 = subsidy * 20)

theorem oneHundredSubsidy (allocation : Nat) :
    conservationAllocation 100 allocation = true ↔ allocation = 20 := by
  simp [conservationAllocation]
  omega

example : conservationAllocation 200 40 = true := by decide
example : conservationAllocation 200 20 = false := by decide

/- 原文
第九条　各级人民政府应组织全民植树种草，增加植被，保持水土，涵养水源，防治水土流失。
各机关、团体、部队、学校、企事业单位和农村集体经济组织应加强水土保持的宣传和教育，增强水土保持意识，并有计划地植树种草、美化环境，防治水土流失。
农、林、牧场和农村集体经济组织，积极营造水土保持林、水源涵养林、防风固沙林、农田防护林等，防治水土流失。
-/

/- 第二款宣传教育。列明机关、团体等须加强水土保持宣传与教育。 -/
def educationOutreachCompliant (publicizesConservation strengthensEducation : Bool) : Bool :=
  publicizesConservation && strengthensEducation

theorem educationOutreachCompliantWhen (strengthensEducation : Bool) : educationOutreachCompliant true strengthensEducation = strengthensEducation := by
  simp [educationOutreachCompliant]

example : educationOutreachCompliant true true = true := by decide
example : educationOutreachCompliant true false = false := by decide

/- 原文
第十一条　在风力侵蚀地区，应营造网格林带，设置人工沙障等防风固沙体系，保护水土资源。
-/

/- 风力侵蚀防治。在风力侵蚀地区营造网格林带并设置人工沙障等设施。 -/
def windErosionMeasures (hasGridShelterbelts hasSandBarrierSystem : Bool) : Bool :=
  hasGridShelterbelts && hasSandBarrierSystem

theorem windErosionMeasuresWhen (hasSandBarrierSystem : Bool) : windErosionMeasures true hasSandBarrierSystem = hasSandBarrierSystem := by
  simp [windErosionMeasures]

example : windErosionMeasures true true = true := by decide
example : windErosionMeasures true false = false := by decide

/- 原文
第十三条　五度以上二十度以下的坡耕地，应采取修筑梯田、串植物带、挖筑环山截水沟等措施防止水土流失。
冲刷沟内须修筑谷坊，进行沟头防护。边坡应采取植物护坡或其他工程措施防治水土流失。
-/

/- 第二款冲刷沟治理。冲刷沟内须修筑谷坊并进行沟头防护。 -/
def gullyProtectionCompliant (hasCheckDam protectsGullyHead : Bool) : Bool :=
  hasCheckDam && protectsGullyHead

theorem gullyProtectionCompliantWhen (protectsGullyHead : Bool) : gullyProtectionCompliant true protectsGullyHead = protectsGullyHead := by
  simp [gullyProtectionCompliant]

example : gullyProtectionCompliant true true = true := by decide
example : gullyProtectionCompliant true false = false := by decide

/- 原文
第十五条　集体所有的土地承包给个人使用的，应将防治水土流失责任列入承包合同。
-/

/- 集体土地个人承包。集体所有的土地承包给个人时，应在合同列明防治水土流失责任。 -/
def contractClauseRequired (collectivelyOwned contractedToIndividual : Bool) : Bool :=
  collectivelyOwned && contractedToIndividual

theorem contractClauseRequiredWhen (contractedToIndividual : Bool) : contractClauseRequired true contractedToIndividual = contractedToIndividual := by
  simp [contractClauseRequired]

example : contractClauseRequired true true = true := by decide
example : contractClauseRequired true false = false := by decide

/- 原文
第三十条　水土保持监督管理人员应守职尽责，模范遵守本条例。对不认真履行职责、滥用职权、违法渎职的，视其情节，由水行政主管部门给予行政处分或经济处罚；涉嫌犯罪的，依法追究刑事责任。
-/

/- 涉嫌犯罪的责任。水土保持监督管理人员相关失职违法行为涉嫌犯罪的，依法追究刑事责任。 -/
def suspectedCrimePursued (coveredStaffMisconduct suspectedCrime : Bool) : Bool :=
  coveredStaffMisconduct && suspectedCrime

theorem suspectedCrimePursuedWhen (suspectedCrime : Bool) : suspectedCrimePursued true suspectedCrime = suspectedCrime := by
  simp [suspectedCrimePursued]

example : suspectedCrimePursued true true = true := by decide
example : suspectedCrimePursued true false = false := by decide

/- 原文
第三十一条　本条例自公告之日起施行。
-/

/- 施行日。按本地档案公告日2025年4月15日建模，条例自公告之日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced (calendarDate : Nat) : Bool :=
  decide (20250415 ≤ calendarDate)

theorem commencementBoundary : hasCommenced 20250415 = true ∧ hasCommenced 20250414 = false := by
  decide

example : hasCommenced 20250415 = true := by decide
example : hasCommenced 20250414 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市水土保持条例»
