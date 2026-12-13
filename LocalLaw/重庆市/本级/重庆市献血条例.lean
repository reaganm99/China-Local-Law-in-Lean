import Std

/- 《重庆市献血条例》
重庆市人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
-/

namespace LocalLaw.«重庆市».«本级».«重庆市献血条例»

/- 原文
第一条　为保证医疗临床用血需要和安全，保障献血者和用血者的身体健康，发扬人道主义精神，推动和规范献血工作，根据《中华人民共和国献血法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。献血工作的发展和规范均为条例所列立法目的。 -/
def donationPolicyAims (promoteDonation regulateDonation : Bool) : Bool :=
  promoteDonation && regulateDonation

theorem donationPolicyAims_criterion (promoteDonation regulateDonation : Bool) :
    donationPolicyAims promoteDonation regulateDonation = (promoteDonation && regulateDonation) := rfl

example : donationPolicyAims true true = true := rfl
example : donationPolicyAims true false = false := rfl

/- 原文
第二条　本市行政区域内的献血、采血、供血、用血及其相关管理活动，适用本条例。
-/

/- 适用范围。献血采供用血及相关管理活动在本市行政区域内适用条例。 -/
def municipalScope (inMunicipality coveredActivity : Bool) : Bool :=
  inMunicipality && coveredActivity

theorem municipalScope_criterion (inMunicipality coveredActivity : Bool) :
    municipalScope inMunicipality coveredActivity = (inMunicipality && coveredActivity) := rfl

example : municipalScope true true = true := rfl
example : municipalScope false true = false := rfl

/- 原文
第五条　市、区县（自治县）卫生计生行政部门是本行政区域内献血工作的主管部门，负责制定献血工作计划，推动、指导和监督管理本行政区域内的献血工作。
发展改革、财政、教育、科技、交通、公安、城乡规划、城市管理、文化等部门，工会、共青团、妇联、科协等群团组织按照各自职责共同做好献血工作。
红十字会依法参与、推动献血工作。
-/

/- 献血工作主管机关。市或区县卫生计生行政部门主管本行政区域内献血工作。 -/
def competentAuthority (healthAdministration municipalOrCounty : Bool) : Bool :=
  healthAdministration && municipalOrCounty

theorem competentAuthority_criterion (healthAdministration municipalOrCounty : Bool) :
    competentAuthority healthAdministration municipalOrCounty = (healthAdministration && municipalOrCounty) := rfl

example : competentAuthority true true = true := rfl
example : competentAuthority false true = false := rfl

/- 原文
第二十二条　血站可以根据需要配置流动采血车和应急送血车，并报市卫生计生行政部门备案。
公安交通、城市管理、街道办事处、商圈管委会等部门和单位应当根据血站采血的需要，在人流集中、方便献血的区域划定流动采血车临时停放点。流动采血车采血时，应当停放在划定的临时停放点。
-/

/- 车辆备案。血站按需要配置流动采血车或应急送血车并报市卫生计生部门备案。 -/
def vehicleFiling (vehicleConfigured municipalFiling : Bool) : Bool :=
  vehicleConfigured && municipalFiling

theorem vehicleFiling_criterion (vehicleConfigured municipalFiling : Bool) :
    vehicleFiling vehicleConfigured municipalFiling = (vehicleConfigured && municipalFiling) := rfl

example : vehicleFiling true true = true := rfl
example : vehicleFiling false true = false := rfl

/- 原文
第二十五条　血站采集的血液必须用于临床，不得买卖。血站向医疗机构提供的血液，应当进行检测并符合国家规定的标准和要求。
临床用血的包装、储存、运输，应当严格执行国家规定的卫生标准和要求。
因科研或者特殊需要而进行血液调剂的，报市卫生计生行政部门确定。
-/

/- 科研或特殊调剂审批。因科研或特殊需要进行血液调剂，应报市卫生计生行政部门确定。 -/
def municipalDeterminationRequired (researchNeed specialNeed : Bool) : Bool :=
  researchNeed || specialNeed

theorem municipalDeterminationRequired_criterion (researchNeed specialNeed : Bool) :
    municipalDeterminationRequired researchNeed specialNeed = (researchNeed || specialNeed) := rfl

example : municipalDeterminationRequired false true = true := rfl
example : municipalDeterminationRequired false false = false := rfl

/- 原文
第二十八条　公民临床用血时，只交付用于血液的采集、储存、分离、检验等费用（以下称采供血成本费用）；具体收费执行国务院卫生计生行政部门会同国务院价格主管部门制定的标准。
献血者临床用血，免交前款规定的费用。献血者的配偶、父母、子女临床用血，按照献血者献血量等量免交前款规定的费用。
-/

/- 亲属费用减免范围。献血者配偶、父母及子女属于等量费用减免关系范围。 -/
def relativeEligible (spouse parent child : Bool) : Bool :=
  spouse || parent || child

theorem relativeEligible_criterion (spouse parent child : Bool) :
    relativeEligible spouse parent child = (spouse || parent || child) := rfl

example : relativeEligible true false false = true := rfl
example : relativeEligible false false false = false := rfl

/- 原文
第三十四条　血站应当建立信息公开制度，依法公开以下内容：
（一）血站及其工作人员依法执业相关信息；
（二）采血点设置、服务热线等服务信息；
（三）献血流程、费用核销流程；
（四）采供血成本费用收支等财务信息；
（五）其他依法应当公开的信息。
-/

/- 服务事项公开。应公开采血点设置与服务热线。 -/
def serviceDisclosure (collectionSiteInfo hotlineInfo : Bool) : Bool :=
  collectionSiteInfo && hotlineInfo

theorem serviceDisclosure_criterion (collectionSiteInfo hotlineInfo : Bool) :
    serviceDisclosure collectionSiteInfo hotlineInfo = (collectionSiteInfo && hotlineInfo) := rfl

example : serviceDisclosure true true = true := rfl
example : serviceDisclosure false true = false := rfl

/- 原文
第三十六条　医疗机构应当加强临床用血管理，遵守以下规定：
（一）建立并完善管理制度和工作规范；
（二）科学制定临床用血计划，将临床用血管理作为医疗质量管理的重要内容；
（三）建立临床合理用血的评价制度；
（四）法律法规的其他规定。
-/

/- 制度建设。医疗机构应建立完善管理制度和工作规范。 -/
def managementRequirements (managementSystem workStandards : Bool) : Bool :=
  managementSystem && workStandards

theorem managementRequirements_criterion (managementSystem workStandards : Bool) :
    managementRequirements managementSystem workStandards = (managementSystem && workStandards) := rfl

example : managementRequirements true true = true := rfl
example : managementRequirements false true = false := rfl

/- 原文
第四十三条　军队对献血工作另有规定的，从其规定。
-/

/- 军队特别规定。存在军队另行规定且事项属于该规定范围时适用军队规定。 -/
def militaryRuleApplies (separateMilitaryRule coveredMatter : Bool) : Bool :=
  separateMilitaryRule && coveredMatter

theorem militaryRuleApplies_criterion (separateMilitaryRule coveredMatter : Bool) :
    militaryRuleApplies separateMilitaryRule coveredMatter = (separateMilitaryRule && coveredMatter) := rfl

example : militaryRuleApplies true true = true := rfl
example : militaryRuleApplies false true = false := rfl

/- 原文
第四十四条　本条例自2018年6月1日施行。
— 14 —
— 13 —
-/

/- 施行日。2018年6月1日为施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveDateReached (calendarDate : Nat) : Bool :=
  decide (20180601 ≤ calendarDate)

theorem effectiveDate_inclusive : effectiveDateReached 20180601 = true := by decide

example : effectiveDateReached 20180601 = true := by decide
example : effectiveDateReached 20180531 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市献血条例»
