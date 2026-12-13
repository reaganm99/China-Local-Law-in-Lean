import Std

/- 《上海市反间谍安全防范条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-12-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
-/

namespace LocalLaw.«上海市».«本级».«上海市反间谍安全防范条例»

/- 原文
第一条　为了维护国家安全，规范和加强反间谍安全防范工作，防范和制止间谍行为，筑牢维护国家安全的人民防线，根据《中华人民共和国国家安全法》《中华人民共和国反间谍法》和其他有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 条文所列条件。制定依据包括国家安全法和反间谍法，并结合本市实际 -/
def ordinanceBasis (nationalLaw espionageLaw localConditions : Bool) : Bool :=
  nationalLaw && espionageLaw && localConditions

theorem ordinanceBasisCriterion (nationalLaw espionageLaw localConditions : Bool) :
    ordinanceBasis nationalLaw espionageLaw localConditions = true ↔ nationalLaw = true ∧ espionageLaw = true ∧ localConditions = true := by
  cases nationalLaw <;> cases espionageLaw <;> cases localConditions <;> decide

example : ordinanceBasis true true true = true := by decide
example : ordinanceBasis true false true = false := by decide

/- 原文
第三条　反间谍安全防范工作应当坚持党的领导，贯彻总体国家安全观，统筹传统安全和非传统安全，坚持专门工作与群众路线相结合、人防物防技防相结合、积极防范与依法惩治相结合的原则。
-/

/- 条文所列条件。工作坚持党的领导并贯彻总体国家安全观 -/
def leadershipPrinciple (partyLeadership overallSecurityView : Bool) : Bool :=
  partyLeadership && overallSecurityView

theorem leadershipPrincipleCriterion (partyLeadership overallSecurityView : Bool) :
    leadershipPrinciple partyLeadership overallSecurityView = true ↔ partyLeadership = true ∧ overallSecurityView = true := by
  cases partyLeadership <;> cases overallSecurityView <;> decide

example : leadershipPrinciple true true = true := by decide
example : leadershipPrinciple true false = false := by decide

/- 原文
第四条　国家安全机关是反间谍安全防范工作的主管机关。
公安、保密以及网信、经济信息化、商务、教育、科技、民族宗教、规划资源、住房城乡建设管理、农业农村、文化旅游、金融监管、外事、国资、海关等有关部门应当与国家安全机关密切配合，在各自职责范围内做好反间谍安全防范工作。
-/

/- 条文所列条件。有关部门在职责范围内工作并与主管机关配合 -/
def agencyCooperation (withinDuties cooperates : Bool) : Bool :=
  withinDuties && cooperates

theorem agencyCooperationCriterion (withinDuties cooperates : Bool) :
    agencyCooperation withinDuties cooperates = true ↔ withinDuties = true ∧ cooperates = true := by
  cases withinDuties <;> cases cooperates <;> decide

example : agencyCooperation true true = true := by decide
example : agencyCooperation false true = false := by decide

/- 原文
第六条　反间谍安全防范工作应当依法开展，尊重和保障人权，保护公民和组织的合法权益。
-/

/- 条文所列条件。工作同时遵守法律、保障人权和保护合法权益 -/
def rightsSafeguards (lawful respectsRights protectsInterests : Bool) : Bool :=
  lawful && respectsRights && protectsInterests

theorem rightsSafeguardsCriterion (lawful respectsRights protectsInterests : Bool) :
    rightsSafeguards lawful respectsRights protectsInterests = true ↔ lawful = true ∧ respectsRights = true ∧ protectsInterests = true := by
  cases lawful <;> cases respectsRights <;> cases protectsInterests <;> decide

example : rightsSafeguards true true true = true := by decide
example : rightsSafeguards true false true = false := by decide

/- 原文
第七条　有关部门及其工作人员对履行反间谍安全防范职责中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息等，应当严格保密。
-/

/- 条文所列条件。履职知悉的商业秘密或个人隐私触发严格保密义务 -/
def confidentialityDuty (learnedOnDuty businessSecret privateMatter : Bool) : Bool :=
  learnedOnDuty && (businessSecret || privateMatter)

theorem confidentialityDutyCriterion (learnedOnDuty businessSecret privateMatter : Bool) :
    confidentialityDuty learnedOnDuty businessSecret privateMatter = true ↔ learnedOnDuty = true ∧ (businessSecret = true ∨ privateMatter = true) := by
  cases learnedOnDuty <;> cases businessSecret <;> cases privateMatter <;> decide

example : confidentialityDuty true false true = true := by decide
example : confidentialityDuty false true false = false := by decide

/- 原文
第八条　本市加强与长江三角洲区域和国内其他省、自治区、直辖市反间谍安全防范工作的协作交流，推动实现信息互通、资源共享、处置联动，增强反间谍安全防范工作实效。
-/

/- 条文所列条件。协作对象包括本市之外的长三角地区和国内其他省级行政区 -/
def regionalExchange (yangtzeDelta otherDomesticProvince : Bool) : Bool :=
  yangtzeDelta || otherDomesticProvince

theorem regionalExchangeCriterion (yangtzeDelta otherDomesticProvince : Bool) :
    regionalExchange yangtzeDelta otherDomesticProvince = true ↔ yangtzeDelta = true ∨ otherDomesticProvince = true := by
  cases yangtzeDelta <;> cases otherDomesticProvince <;> decide

example : regionalExchange false true = true := by decide
example : regionalExchange false false = false := by decide

/- 原文
第九条　各级人民政府在党委的统一领导下，指导、推动本行政区域内的反间谍安全防范工作，保障反间谍安全防范工作有序开展。
-/

/- 条文所列条件。各级政府在党委统一领导下指导并推动本行政区域工作 -/
def localGovernmentCoordination (partyLeadership guides promotes : Bool) : Bool :=
  partyLeadership && guides && promotes

theorem localGovernmentCoordinationCriterion (partyLeadership guides promotes : Bool) :
    localGovernmentCoordination partyLeadership guides promotes = true ↔ partyLeadership = true ∧ guides = true ∧ promotes = true := by
  cases partyLeadership <;> cases guides <;> cases promotes <;> decide

example : localGovernmentCoordination true true true = true := by decide
example : localGovernmentCoordination true false true = false := by decide

/- 原文
第十二条　本市推动反间谍安全防范部门协作机制建设，加强各部门间情况通报、会商研判、风险预警、专业支持、协同指导、应对处置、联合督查、执法联动等工作。
行业主管部门应当与国家安全机关加强协作配合，及时提供反间谍安全防范工作所需的数据信息资料。
-/

/- 条文所列条件。部门协作机制加强情况通报和专业支持两方面工作 -/
def coordinationMechanism (notifies providesExpertSupport : Bool) : Bool :=
  notifies && providesExpertSupport

theorem coordinationMechanismCriterion (notifies providesExpertSupport : Bool) :
    coordinationMechanism notifies providesExpertSupport = true ↔ notifies = true ∧ providesExpertSupport = true := by
  cases notifies <;> cases providesExpertSupport <;> decide

example : coordinationMechanism true true = true := by decide
example : coordinationMechanism true false = false := by decide

/- 原文
第十三条　本市加强对经济、金融、科技、生物、网络、通信、数据等领域的反间谍安全风险防范。
国家安全机关应当会同行业主管部门定期开展反间谍安全风险评估，动态调整反间谍安全防范重点事项和重点范围。
-/

/- 条文所列条件。国家安全机关会同行业主管部门定期评估 -/
def assessmentProcedure (jointWithSectorAuthority periodic : Bool) : Bool :=
  jointWithSectorAuthority && periodic

theorem assessmentProcedureCriterion (jointWithSectorAuthority periodic : Bool) :
    assessmentProcedure jointWithSectorAuthority periodic = true ↔ jointWithSectorAuthority = true ∧ periodic = true := by
  cases jointWithSectorAuthority <;> cases periodic <;> decide

example : assessmentProcedure true true = true := by decide
example : assessmentProcedure false true = false := by decide

/- 原文
第十五条　公民应当履行下列反间谍安全防范义务：
（一）为国家安全机关等有关部门开展反间谍安全防范工作提供便利或者协助；
（二）及时报告涉及间谍行为的可疑情况及其线索；
（三）接受反间谍安全防范教育，保守所知悉的有关反间谍安全防范工作的国家秘密；
（四）配合国家安全机关调查取证工作，如实提供情况或者证据；
（五）其他依法应当履行的反间谍安全防范义务。
-/

/- 条文所列条件。第三项要求接受相关教育并保守所知悉的有关国家秘密 -/
def citizenEducationDuty (acceptsEducation keepsKnownSecrets : Bool) : Bool :=
  acceptsEducation && keepsKnownSecrets

theorem citizenEducationDutyCriterion (acceptsEducation keepsKnownSecrets : Bool) :
    citizenEducationDuty acceptsEducation keepsKnownSecrets = true ↔ acceptsEducation = true ∧ keepsKnownSecrets = true := by
  cases acceptsEducation <;> cases keepsKnownSecrets <;> decide

example : citizenEducationDuty true true = true := by decide
example : citizenEducationDuty false true = false := by decide

/- 原文
第十六条　机关、人民团体、企业事业组织和其他社会组织应当履行下列反间谍安全防范义务：
（一）开展反间谍安全防范宣传教育培训，提高本单位人员的安全防范意识和应对能力；
（二）加强本单位反间谍安全防范管理，落实安全防范措施；
（三）及时报告涉及间谍行为的可疑情况及其线索；
（四）为国家安全机关等有关部门开展反间谍安全防范工作提供便利或者协助，配合国家安全机关依法开展工作；
（五）其他依法应当履行的反间谍安全防范义务。
机关、人民团体、企业事业组织和其他社会组织的法定代表人或者主要负责人对本单位的反间谍安全防范工作负责。
-/

/- 条文所列条件。法定代表人或者主要负责人对单位工作负责 -/
def responsibleOfficer (legalRepresentative principalOfficer : Bool) : Bool :=
  legalRepresentative || principalOfficer

theorem responsibleOfficerCriterion (legalRepresentative principalOfficer : Bool) :
    responsibleOfficer legalRepresentative principalOfficer = true ↔ legalRepresentative = true ∨ principalOfficer = true := by
  cases legalRepresentative <;> cases principalOfficer <;> decide

example : responsibleOfficer true false = true := by decide
example : responsibleOfficer false false = false := by decide

/- 原文
第十七条　反间谍安全防范重点单位除遵守本条例第十六条规定外，还应当履行下列反间谍安全防范义务：
（一）建立健全本单位反间谍安全防范制度；
（二）建立健全本单位国家安全人民防线组织，明确工作机构和责任人员；
（三）加强对涉密事项、场所、载体、数据、岗位和人员的日常安全防范管理；
（四）建立健全涉密、涉外人员国家安全事项定期报告制度，做好考核和数据信息管理；
（五）按照反间谍技术安全防范标准，配备必要的设备、设施，落实有关技术安全防范措施；
（六）定期开展反间谍安全防范工作自查，及时发现和消除安全隐患；
（七）加强对外交流合作中的反间谍安全防范工作，做好出国（境）团组、人员和长期驻外人员的教育管理。
-/

/- 条文所列条件。重点单位同时遵守第十六条并建立健全本单位工作制度 -/
def additionalDuties (generalDuties internalRules : Bool) : Bool :=
  generalDuties && internalRules

theorem additionalDutiesCriterion (generalDuties internalRules : Bool) :
    additionalDuties generalDuties internalRules = true ↔ generalDuties = true ∧ internalRules = true := by
  cases generalDuties <;> cases internalRules <;> decide

example : additionalDuties true true = true := by decide
example : additionalDuties false true = false := by decide

/- 原文
第十八条　反间谍安全防范重点单位以外的涉及经济安全、科技安全、新型领域安全等重点领域的单位，除遵守本条例第十六条规定外，还应当履行下列反间谍安全防范义务：
（一）涉及国民经济命脉的重要行业和关键领域的单位，应当加强反间谍安全风险管控，定期开展资金流向、数据处理、技术应用、人才交流、货物流通等方面的反间谍安全防范工作自查；
（二）涉及科技安全的高等院校、科研机构、国防军工等单位，应当加强涉密专家、高新技术项目、试验场所等方面的反间谍安全防范管理；
（三）涉及生物、数据等新型领域安全的单位，应当在国家安全机关和有关行业主管部门的指导下，根据新的安全需要加强相应领域的反间谍安全防范工作。
-/

/- 条文所列条件。属于重点领域且不属于重点单位的单位适用所列附加义务 -/
def sectorDutyScope (keySector keyEntity : Bool) : Bool :=
  keySector && !keyEntity

theorem sectorDutyScopeCriterion (keySector keyEntity : Bool) :
    sectorDutyScope keySector keyEntity = true ↔ keySector = true ∧ keyEntity = false := by
  cases keySector <;> cases keyEntity <;> decide

example : sectorDutyScope true false = true := by decide
example : sectorDutyScope true true = false := by decide

/- 原文
第十九条　本市在每年4月15日全民国家安全教育日等重要时间节点组织开展反间谍安全防范宣传教育活动。
-/

/- 条文所列条件。每年4月15日为条文列举的宣传教育活动时间节点 -/
def educationDay (month day : Nat) : Bool :=
  month == 4 && day == 15

theorem educationDayCriterion (month day : Nat) :
    educationDay month day = true ↔ month = 4 ∧ day = 15 := by
  simp [educationDay]

example : educationDay 4 15 = true := by decide
example : educationDay 4 14 = false := by decide

/- 原文
第二十一条　教育、人力资源社会保障等部门应当将反间谍安全防范知识纳入教育培训内容。
公务员主管部门应当将反间谍安全防范知识纳入公务员教育培训体系。
司法行政部门应当将反间谍安全防范法律、法规纳入法治宣传教育规划和年度计划，推动落实反间谍安全防范普法宣传工作。
其他行业主管部门应当结合本行业特点，工会、共产主义青年团、妇女联合会等应当结合各自工作对象特点，有针对性地组织开展多种形式的反间谍安全防范宣传教育活动。
-/

/- 条文所列条件。司法行政部门将相关法律法规纳入法治宣传教育规划和年度计划 -/
def legalEducationPlanning (inEducationStrategy inAnnualPlan : Bool) : Bool :=
  inEducationStrategy && inAnnualPlan

theorem legalEducationPlanningCriterion (inEducationStrategy inAnnualPlan : Bool) :
    legalEducationPlanning inEducationStrategy inAnnualPlan = true ↔ inEducationStrategy = true ∧ inAnnualPlan = true := by
  cases inEducationStrategy <;> cases inAnnualPlan <;> decide

example : legalEducationPlanning true true = true := by decide
example : legalEducationPlanning true false = false := by decide

/- 原文
第二十三条　广播、电视、报刊、网站等媒体应当坚持正确的舆论导向，通过新闻报道、开设专栏、刊登宣传材料、播放宣传教育节目、发布公益广告等方式，提高反间谍安全防范工作的知晓度和参与度，增强全社会反间谍安全防范意识。
-/

/- 条文所列条件。新闻报道或公益广告属于条文列举的宣传方式 -/
def mediaEducationChannel (newsReport publicServiceAnnouncement : Bool) : Bool :=
  newsReport || publicServiceAnnouncement

theorem mediaEducationChannelCriterion (newsReport publicServiceAnnouncement : Bool) :
    mediaEducationChannel newsReport publicServiceAnnouncement = true ↔ newsReport = true ∨ publicServiceAnnouncement = true := by
  cases newsReport <;> cases publicServiceAnnouncement <;> decide

example : mediaEducationChannel false true = true := by decide
example : mediaEducationChannel false false = false := by decide

/- 原文
第二十四条　市、区人民政府按照职责分工将地方开展反间谍安全防范工作所需经费列入同级财政预算。
-/

/- 条文所列条件。市区政府按职责将所需经费纳入同级财政预算 -/
def budgetInclusion (withinAssignedDuties inSameLevelBudget : Bool) : Bool :=
  withinAssignedDuties && inSameLevelBudget

theorem budgetInclusionCriterion (withinAssignedDuties inSameLevelBudget : Bool) :
    budgetInclusion withinAssignedDuties inSameLevelBudget = true ↔ withinAssignedDuties = true ∧ inSameLevelBudget = true := by
  cases withinAssignedDuties <;> cases inSameLevelBudget <;> decide

example : budgetInclusion true true = true := by decide
example : budgetInclusion true false = false := by decide

/- 原文
第二十五条　本市建立完善反间谍安全防范工作表彰、奖励机制，对反间谍安全防范工作中取得显著成绩或者作出重大贡献的个人和组织，符合下列条件之一的，按照国家和本市有关规定给予表彰、奖励：
（一）提供重要情况或者线索，为国家安全机关发现、破获间谍案件，或者为有关单位防范、消除重大风险隐患或者现实危害发挥重要作用的；
（二）密切配合国家安全机关执行任务，表现突出的；
（三）防范、制止间谍行为，表现突出的；
（四）主动采取措施，及时消除本单位重大风险隐患或者现实危害，挽回重大损失的；
（五）在反间谍安全防范工作中作出其他重大贡献的。
-/

/- 条文所列条件。取得显著成绩或作出重大贡献且符合所列至少一项条件的，按规定表彰奖励 -/
def recognitionThreshold (notableResults majorContribution listedCondition : Bool) : Bool :=
  (notableResults || majorContribution) && listedCondition

theorem recognitionThresholdCriterion (notableResults majorContribution listedCondition : Bool) :
    recognitionThreshold notableResults majorContribution listedCondition = true ↔ (notableResults = true ∨ majorContribution = true) ∧ listedCondition = true := by
  cases notableResults <;> cases majorContribution <;> cases listedCondition <;> decide

example : recognitionThreshold false true true = true := by decide
example : recognitionThreshold true false false = false := by decide

/- 原文
第二十七条　本市鼓励、支持反间谍安全防范领域的科学研究和技术创新，开发研究有助于提高反间谍安全防范水平的新技术、新设备；综合利用云计算、大数据、物联网、人工智能等现代信息技术，推动反间谍安全防范数据信息的互联、互通、互享，提升反间谍安全防范工作的智能化水平。
-/

/- 条文所列条件。鼓励支持相关科学研究和技术创新 -/
def researchSupport (scientificResearch technicalInnovation : Bool) : Bool :=
  scientificResearch || technicalInnovation

theorem researchSupportCriterion (scientificResearch technicalInnovation : Bool) :
    researchSupport scientificResearch technicalInnovation = true ↔ scientificResearch = true ∨ technicalInnovation = true := by
  cases scientificResearch <;> cases technicalInnovation <;> decide

example : researchSupport true false = true := by decide
example : researchSupport false false = false := by decide

/- 原文
第三十四条　国家安全机关、公安机关履行防范、制止《中华人民共和国反间谍法》及其实施细则规定的其他危害国家安全行为的职责，依照法律、法规有关规定执行。
-/

/- 条文所列条件。两类机关履行本条所述职责遵循法律法规 -/
def statutoryProcedure (followsLaw followsRegulation : Bool) : Bool :=
  followsLaw && followsRegulation

theorem statutoryProcedureCriterion (followsLaw followsRegulation : Bool) :
    statutoryProcedure followsLaw followsRegulation = true ↔ followsLaw = true ∧ followsRegulation = true := by
  cases followsLaw <;> cases followsRegulation <;> decide

example : statutoryProcedure true true = true := by decide
example : statutoryProcedure true false = false := by decide

end LocalLaw.«上海市».«本级».«上海市反间谍安全防范条例»
