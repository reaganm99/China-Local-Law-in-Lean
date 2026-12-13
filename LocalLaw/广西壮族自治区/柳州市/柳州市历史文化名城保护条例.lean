import Std

/- 《柳州市历史文化名城保护条例》
柳州市人民代表大会常务委员会 · 索引公布日 2021-02-03，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市历史文化名城保护条例»

/- 原文
第九条　鼓励单位和个人通过捐赠、资助、投资、成立公益性组织、提供技术支持、开展志愿者活动等多种方式，依法参与历史文化名城保护工作。
-/

/- 社会参与保护。刻画单位个人依法采取所列方式参与名城保护的鼓励。 -/
def encouragedParticipation (unitOrIndividual lawful coveredMethod : Bool) : Bool := unitOrIndividual && lawful && coveredMethod
theorem encouragedParticipationRule (unitOrIndividual lawful coveredMethod : Bool) (h₁ : unitOrIndividual = true) (h₂ : lawful = true) (h₃ : coveredMethod = true) :
    encouragedParticipation unitOrIndividual lawful coveredMethod = true := by simp [encouragedParticipation, *]
example : encouragedParticipation true true true = true := by decide
example : encouragedParticipation true false true = false := by decide

/- 原文
第十三条　未被确定公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合以下条件之一的，可以确定为历史建筑：
（一）能够反映柳州历史文化和民俗传统，具有特定时代特征和地域特色；
（二）与重要政治、经济、文化、军事等历史事件或者著名人物相关；
（三）代表性、标志性建筑物、构筑物或者著名建筑师的代表作品；
（四）建筑样式、结构、材料、施工工艺或者工程技术反映柳州地域建筑特点、民族特色或者具有科学研究价值；
（五）在柳州工业发展史上具有代表性或者典型性；
（六）建筑形体、空间、细部和装饰等具有一定艺术特色和历史文化价值；
（七）具有其他重大历史意义的建筑物、构筑物。
-/

/- 历史建筑认定。排除已确定公布为文保单位或已登记为不可移动文物的建筑物构筑物；其余须符合七项情形之一。 -/
def historicalBuildingEligibility (isBuildingOrStructure protectedUnit registeredRelic localHistory historicAssociation landmark architecture industrialHistory art otherSignificance : Bool) : Bool := isBuildingOrStructure && !protectedUnit && !registeredRelic && (localHistory || historicAssociation || landmark || architecture || industrialHistory || art || otherSignificance)
theorem historicalBuildingEligibilityRule (isBuildingOrStructure protectedUnit registeredRelic localHistory historicAssociation landmark architecture industrialHistory art otherSignificance : Bool) (h₁ : isBuildingOrStructure = true) (h₂ : protectedUnit = false) (h₃ : registeredRelic = false) (h₄ : industrialHistory = true) :
    historicalBuildingEligibility isBuildingOrStructure protectedUnit registeredRelic localHistory historicAssociation landmark architecture industrialHistory art otherSignificance = true := by simp [historicalBuildingEligibility, *]
example : historicalBuildingEligibility true false false false false false false true false false = true := by decide
example : historicalBuildingEligibility true false true false false false false true false false = false := by decide

/- 原文
第三十四条　住房和城乡建设主管部门应当对历史文化街区、历史地段、历史建筑的核心保护范围内的建筑物、构筑物结构安全进行监管，发现建筑物、构筑物有损毁危险的，应当及时通知其所有权人、使用权人或者代管人按照相关规定履行修缮义务。
-/

/- 核心保护范围结构安全。核心保护范围内建筑物构筑物发现有损毁危险时应及时通知适格人员修缮。 -/
def repairNoticeDuty (coreArea isBuildingOrStructure atRisk : Bool) : Bool := coreArea && isBuildingOrStructure && atRisk
theorem repairNoticeDutyRule (coreArea isBuildingOrStructure atRisk : Bool) (h₁ : coreArea = true) (h₂ : isBuildingOrStructure = true) (h₃ : atRisk = true) :
    repairNoticeDuty coreArea isBuildingOrStructure atRisk = true := by simp [repairNoticeDuty, *]
example : repairNoticeDuty true true true = true := by decide
example : repairNoticeDuty false true true = false := by decide

/- 原文
第四十七条　市、区人民政府鼓励和支持单位、个人以下列方式参与保护对象的传承利用：
（一）设立博物馆、陈列馆、纪念馆、主题公园、科普基地等；
（二）开设非物质文化遗产传播、展示场所；
（三）开办文化客栈、民宿；
（四）开设传统作坊、传统商铺；
（五）开展地方传统文化研究、民间艺术表演活动；
（六）其他保护性利用活动。
-/

/- 保护对象传承利用。刻画单位个人以列举方式参与保护对象传承利用时的市区政府鼓励支持。 -/
def protectedHeritageSupport (unitOrIndividual protectedObject listedProtectiveUse : Bool) : Bool := unitOrIndividual && protectedObject && listedProtectiveUse
theorem protectedHeritageSupportRule (unitOrIndividual protectedObject listedProtectiveUse : Bool) (h₁ : unitOrIndividual = true) (h₂ : protectedObject = true) (h₃ : listedProtectiveUse = true) :
    protectedHeritageSupport unitOrIndividual protectedObject listedProtectiveUse = true := by simp [protectedHeritageSupport, *]
example : protectedHeritageSupport true true true = true := by decide
example : protectedHeritageSupport true false true = false := by decide

/- 原文
第五十四条　违反本条例规定的行政处罚，属于经国务院或者自治区人民政府批准的相对集中行政处罚权范围的，由确定的行政机关实施。
-/

/- 集中处罚权实施。刻画国务院或自治区政府批准相对集中行政处罚权范围后由确定机关实施。 -/
def heritagePenaltyAuthority (stateCouncilApprovedScope regionalApprovedScope designatedAgency : Bool) : Bool := (stateCouncilApprovedScope || regionalApprovedScope) && designatedAgency
theorem heritagePenaltyAuthorityRule (stateCouncilApprovedScope regionalApprovedScope designatedAgency : Bool) (h₁ : stateCouncilApprovedScope = true) (h₂ : designatedAgency = true) :
    heritagePenaltyAuthority stateCouncilApprovedScope regionalApprovedScope designatedAgency = true := by simp [heritagePenaltyAuthority, *]
example : heritagePenaltyAuthority true false true = true := by decide
example : heritagePenaltyAuthority true true false = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市历史文化名城保护条例»
