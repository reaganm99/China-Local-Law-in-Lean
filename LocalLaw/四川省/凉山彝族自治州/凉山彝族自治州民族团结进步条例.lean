import Std

/- 《凉山彝族自治州民族团结进步条例》
凉山彝族自治州人民代表大会 · 索引公布日 2020-10-14，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州民族团结进步条例»

/- 原文
第三条　民族团结进步事业是新时代中国特色社会主义事业的重要组成部分，是贯彻落实党和国家的民族法律法规和政策，调整民族关系，促进经济社会发展，改善生产生活条件，维护社会和谐稳定，共建美丽幸福文明和谐新凉山，实现各民族共同团结奋斗、共同繁荣发展的系统工程。
-/

/- 事业性质和目的。民族团结进步事业贯彻民族法律法规和政策、促进经济社会发展，推动各民族共同团结奋斗及共同繁荣发展。 -/
def ethnicUnityObjectives (implementPolicyAndPromoteDevelopment: Bool) (sharedStrivingAndProsperity: Bool) : Prop :=
  (implementPolicyAndPromoteDevelopment = true) ∧ (sharedStrivingAndProsperity = true)

theorem ethnicUnityObjectivesRequiresConsequence (implementPolicyAndPromoteDevelopment: Bool) (sharedStrivingAndProsperity: Bool)
    (h : ethnicUnityObjectives implementPolicyAndPromoteDevelopment sharedStrivingAndProsperity) : sharedStrivingAndProsperity = true :=
  h.2

example : ethnicUnityObjectives true true := by unfold ethnicUnityObjectives; decide
example : ¬ ethnicUnityObjectives true false := by unfold ethnicUnityObjectives; decide

/- 原文
第十条　促进民族团结进步是自治州行政区域内国家机关、企事业单位、社会团体、城乡基层自治组织以及其他组织和个人的权利和义务。
-/

/- 机关组织及个人。自治州行政区域内机关、组织和个人有促进民族团结进步的权利，也有相应义务。 -/
def ethnicUnityParticipation (hasRight: Bool) (hasDuty: Bool) : Prop :=
  (hasRight = true) ∧ (hasDuty = true)

theorem ethnicUnityParticipationRequiresConsequence (hasRight: Bool) (hasDuty: Bool)
    (h : ethnicUnityParticipation hasRight hasDuty) : hasDuty = true :=
  h.2

example : ethnicUnityParticipation true true := by unfold ethnicUnityParticipation; decide
example : ¬ ethnicUnityParticipation true false := by unfold ethnicUnityParticipation; decide

/- 原文
第十二条　自治州内的各民族公民享有平等的政治权利，依法参与管理本地区政治、经济、文化及其他社会事务。
-/

/- 各民族公民。各民族公民享有平等的政治权利，依法参与管理本地区社会事务。 -/
def equalPoliticalParticipation (equalPoliticalRights: Bool) (lawfulParticipation: Bool) : Prop :=
  (equalPoliticalRights = true) ∧ (lawfulParticipation = true)

theorem equalPoliticalParticipationRequiresConsequence (equalPoliticalRights: Bool) (lawfulParticipation: Bool)
    (h : equalPoliticalParticipation equalPoliticalRights lawfulParticipation) : lawfulParticipation = true :=
  h.2

example : equalPoliticalParticipation true true := by unfold equalPoliticalParticipation; decide
example : ¬ equalPoliticalParticipation true false := by unfold equalPoliticalParticipation; decide

/- 原文
第十三条　自治州内的各民族公民享有平等的经济生活权利，依法平等参与市场竞争，平等享受经济社会发展成果和政府提供的基本公共服务。
-/

/- 各民族公民。依法平等参与市场竞争，平等享受经济社会发展成果和政府基本公共服务。 -/
def equalEconomicParticipation (equalMarketAccess: Bool) (equalDevelopmentAndPublicServices: Bool) : Prop :=
  (equalMarketAccess = true) ∧ (equalDevelopmentAndPublicServices = true)

theorem equalEconomicParticipationRequiresConsequence (equalMarketAccess: Bool) (equalDevelopmentAndPublicServices: Bool)
    (h : equalEconomicParticipation equalMarketAccess equalDevelopmentAndPublicServices) : equalDevelopmentAndPublicServices = true :=
  h.2

example : equalEconomicParticipation true true := by unfold equalEconomicParticipation; decide
example : ¬ equalEconomicParticipation true false := by unfold equalEconomicParticipation; decide

/- 原文
第十五条　自治州内的各民族公民都有维护、传承、弘扬本民族优秀传统文化和改革本民族落后风俗习惯或者杜绝新陋习的权利，都有学习、使用国家通用语言文字和学习、使用、发展本民族语言文字的权利，都有参加本民族和其他民族传统节日活动的权利。
-/

/- 语言文字与传统节日。各民族公民有学习使用国家通用语言文字及学习、使用、发展本民族语言文字的权利，也有参加本民族和其他民族传统节日的权利。 -/
def languageAndFestivalRights (languageRights: Bool) (festivalParticipation: Bool) : Prop :=
  (languageRights = true) ∧ (festivalParticipation = true)

theorem languageAndFestivalRightsRequiresConsequence (languageRights: Bool) (festivalParticipation: Bool)
    (h : languageAndFestivalRights languageRights festivalParticipation) : festivalParticipation = true :=
  h.2

example : languageAndFestivalRights true true := by unfold languageAndFestivalRights; decide
example : ¬ languageAndFestivalRights true false := by unfold languageAndFestivalRights; decide

/- 原文
第十九条　自治州、县（市）人民政府是民族团结进步工作的责任主体。其主要职责是：
（一）全面贯彻落实党和国家的民族法律法规和政策，研究解决推进民族团[结进步工作的重要问题；]{.mark}
[（二）研究制定民族团结进步事业发展规划及地方政策，确定民族团结进步工作目标和责任，建立并完善长效工作机制；]{.mark}
[（三）安排部署民族团结进步工作，指导、监督和检查下一级人民政府开展民族团结进步工作；]{.mark}
[（四）发展民族经济，促进民族教育和卫生健康事业，保障和改善民生，提高各民族公民生产生活水平；]{.mark}
[（五）依法加强和改进社会综合治理，推动社会治理创新，调解处理涉及民族因素的矛盾纠纷，维护社会和谐稳定；]{.mark}
[（六）为各民族公民平等获得就业机会和平等参与市场竞争营造公平环境、提供保障；]{.mark}
[（七）加强各民族文化交流，加强国家通用语言文字普及教育，依法保障各民族使用和发展自己语言文字的自由。开展少数民族语言文字收集、整理、编译、出版和研究工作，弘扬和传承优秀民族文化。]{.mark}
[（八）根据工作需要，可以在国家机关服务性窗口配备通晓国家通用语言文字和少数民族语言文字的工作人员，为群众提供国家通用语言文字和少数民族语言文字服务；]{.mark}
[（九）加强城镇少数民族流动人员的服务和管理，保障少数民族流动人员在劳动就业、子女入学、医疗救助、法律援助等方面的合法权益；]{.mark}
（十）其他应当承担的民族团结进步工作职责。
-/

/- 州、县（市）政府的规划及督查。制定事业发展规划及地方政策、明确目标和责任，指导监督检查下一级人民政府开展工作。 -/
def countyGovernmentUnityDuties (planningAndTargets: Bool) (lowerGovernmentOversight: Bool) : Prop :=
  (planningAndTargets = true) ∧ (lowerGovernmentOversight = true)

theorem countyGovernmentUnityDutiesRequiresConsequence (planningAndTargets: Bool) (lowerGovernmentOversight: Bool)
    (h : countyGovernmentUnityDuties planningAndTargets lowerGovernmentOversight) : lowerGovernmentOversight = true :=
  h.2

example : countyGovernmentUnityDuties true true := by unfold countyGovernmentUnityDuties; decide
example : ¬ countyGovernmentUnityDuties true false := by unfold countyGovernmentUnityDuties; decide

/- 原文
第二十一条　自治州、县（市）人民法院、人民检察院、公安机关、司法行政部门应当依法维护各民族的合法权益，依法惩处制造民族分裂、挑拨和破坏民族关系、煽动民族歧视和仇恨、破坏民族团结和社会稳定、危害国家统一的违法犯罪行为，为民族团结进步事业提供法治保障。
-/

/- 法院、检察院、公安和司法行政部门。依法维护各民族合法权益，依法惩处条文所列破坏民族团结等违法犯罪行为。 -/
def safeguardEthnicRights (protectLawfulRights: Bool) (addressViolationsLawfully: Bool) : Prop :=
  (protectLawfulRights = true) ∧ (addressViolationsLawfully = true)

theorem safeguardEthnicRightsRequiresConsequence (protectLawfulRights: Bool) (addressViolationsLawfully: Bool)
    (h : safeguardEthnicRights protectLawfulRights addressViolationsLawfully) : addressViolationsLawfully = true :=
  h.2

example : safeguardEthnicRights true true := by unfold safeguardEthnicRights; decide
example : ¬ safeguardEthnicRights true false := by unfold safeguardEthnicRights; decide

/- 原文
第二十四条　自治州、县（市）人民政府财政部门按照批准的财政预算，按时足额划拨民族团结进步工作专项经费，保障民族团结进步事业健康持续发展。
-/

/- 专项资金划拨。财政部门按批准的预算按时足额划拨民族团结进步工作专项经费。 -/
def approvedAllocation (approvedAmount: Nat) (allocated: Nat) (onTime: Bool) : Prop :=
  (onTime = true) ∧ (approvedAmount = allocated)

theorem approvedAllocationRequiresConsequence (approvedAmount: Nat) (allocated: Nat) (onTime: Bool)
    (h : approvedAllocation approvedAmount allocated onTime) : approvedAmount = allocated :=
  h.2

example : approvedAllocation 5 5 true := by unfold approvedAllocation; decide
example : ¬ approvedAllocation 5 4 true := by unfold approvedAllocation; decide

/- 原文
第二十七条　自治州行政区域内各级各类国家机关、企事业单位、社会团体以及其他组[织，应当履行以下职责：]{.mark}
[（一）贯彻落实自治州、县（市）党委、人民政府关于开展民族团结进步事业的决策部署；]{.mark}
[（二）贯彻落实党的民族政策和国家、省、自治州有关法律法规；]{.mark}
[（三）在本单位、行业和行政区域内开展民族团结进步宣传、教育、创建等活动，争创民族团结进步模范集体，不断增进民族团结；]{.mark}
[（四）配合有关部门调处化解各类涉及民族因素的矛盾纠纷，维护社会稳定和民族团结；]{.mark}
（五）其他应当承担的民族团结进步工作职责。
-/

/- 州内机关、企事业单位、社会团体等。组织开展民族团结宣传教育和创建，配合有关部门调处涉及民族因素的纠纷。 -/
def organizationUnityDuties (organizeEducationAndInitiatives: Bool) (assistDisputeResolution: Bool) : Prop :=
  (organizeEducationAndInitiatives = true) ∧ (assistDisputeResolution = true)

theorem organizationUnityDutiesRequiresConsequence (organizeEducationAndInitiatives: Bool) (assistDisputeResolution: Bool)
    (h : organizationUnityDuties organizeEducationAndInitiatives assistDisputeResolution) : assistDisputeResolution = true :=
  h.2

example : organizationUnityDuties true true := by unfold organizationUnityDuties; decide
example : ¬ organizationUnityDuties true false := by unfold organizationUnityDuties; decide

/- 原文
第二十八条　[自治州行政区域内乡镇人民政府、街道办事处负责本辖区内的民族团结进步工作。其主要职责是：]{.mark}
[（一）开展民族政策、法律法规和民族团结进步宣传教育活动，组织各民族公民参与民族团结进步创建活动；]{.mark}
[（二）反映各民族公民共同意愿和利益诉求，及时化解和妥善处理矛盾纠纷；]{.mark}
[（三）建设乡镇、街道民族团结进步活动场所，充分利用民族传统节日，组织各民族公民开展特色鲜明、形式多样、健康向上的文化娱乐活动；]{.mark}
[（四）加强与辖区内民族宗教界人士的联系，引导和发挥其在民族团结进步中的积极作用；]{.mark}
[（五）创新民族团结进步方式，引导村(社区)将民族团结进步纳入村规民约（居民公约），有针对性地加强本辖区内村(居)民和流动人口的民族团结进步教育工作，组织开展民族团结进步示范村（社区）创建活动；]{.mark}
（六）其他应当承担的民族团结进步工作职责。
-/

/- 乡镇和街道工作职责。开展宣传教育及组织群众参与创建，反映群众共同意愿及利益诉求并妥善处理纠纷。 -/
def townshipAndStreetUnityDuties (educationAndPublicParticipation: Bool) (representConcernsAndResolveDisputes: Bool) : Prop :=
  (educationAndPublicParticipation = true) ∧ (representConcernsAndResolveDisputes = true)

theorem townshipAndStreetUnityDutiesRequiresConsequence (educationAndPublicParticipation: Bool) (representConcernsAndResolveDisputes: Bool)
    (h : townshipAndStreetUnityDuties educationAndPublicParticipation representConcernsAndResolveDisputes) : representConcernsAndResolveDisputes = true :=
  h.2

example : townshipAndStreetUnityDuties true true := by unfold townshipAndStreetUnityDuties; decide
example : ¬ townshipAndStreetUnityDuties true false := by unfold townshipAndStreetUnityDuties; decide

/- 原文
第三十条　国家机关工作人员违反本条例规定的，由其所在单位或者上级主管部门给予批评教育，责令改正;情节严重的，依法给予处分。
-/

/- 国家机关工作人员违规。违规时由所在单位或上级主管部门批评教育并责令改正；情节严重时依法给予处分。 -/
def officialDisciplineForSeriousViolations (violation: Bool) (serious: Bool) (correctiveAction: Bool) (disciplined: Bool) : Prop :=
  (violation = true → correctiveAction = true) ∧ (violation = true ∧ serious = true → disciplined = true)

theorem officialDisciplineForSeriousViolationsRequiresConsequence (violation: Bool) (serious: Bool) (correctiveAction: Bool) (disciplined: Bool)
    (h : officialDisciplineForSeriousViolations violation serious correctiveAction disciplined) : violation = true ∧ serious = true → disciplined = true :=
  h.2

example : officialDisciplineForSeriousViolations true false true false := by unfold officialDisciplineForSeriousViolations; decide
example : ¬ officialDisciplineForSeriousViolations true true true false := by unfold officialDisciplineForSeriousViolations; decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州民族团结进步条例»
