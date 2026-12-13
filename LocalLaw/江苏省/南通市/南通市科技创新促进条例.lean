import Std

/- 《南通市科技创新促进条例》
南通市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
-/

namespace LocalLaw.«江苏省».«南通市».«南通市科技创新促进条例»

/- 原文
第四十九条　市、县（市、区）人民政府应当对在科技创新活动中做出突出贡献的单位和个人，按照规定给予奖励。
鼓励国内外的组织和个人设立科学技术奖项，对科技创新活动予以奖励。
-/

/- 第一款依规定奖励。科技创新活动中的突出贡献与规定条件共同作为奖励判断的输入。 -/
def innovationReward (outstandingContribution prescribedConditionsMet : Bool) : Bool :=
  outstandingContribution && prescribedConditionsMet

theorem rewardConditions (outstandingContribution prescribedConditionsMet : Bool) :
    innovationReward outstandingContribution prescribedConditionsMet = true ↔
      outstandingContribution = true ∧ prescribedConditionsMet = true := by
  cases outstandingContribution <;> cases prescribedConditionsMet <;> decide

example : innovationReward true true = true := by decide
example : innovationReward false true = false := by decide
example : innovationReward true false = false := by decide

/- 原文
第五十四条　科学技术人员在承担探索性强、风险度高的科技创新活动中依法履职、勤勉尽责，但由于客观原因未达到预期目标的，经立项部门组织认定，可以按照规定免除相关责任，不影响其绩效考核、评先评优、职务职级晋升、职称评聘和表彰奖励。
-/

/- 探索性、高风险科技创新活动的责任豁免。以科技人员为适用主体，判断依法履职、勤勉尽责、因客观原因未达预期目标及立项部门组织认定等条件。 -/
def eligibleForInnovationExemption
    (exploratory highRisk lawful diligent objectivelyMissedTarget recognizedByInitiatingDepartment : Bool) : Bool :=
  exploratory && highRisk && lawful && diligent &&
    objectivelyMissedTarget && recognizedByInitiatingDepartment

theorem recognitionRequired (exploratory highRisk lawful diligent objectivelyMissedTarget : Bool) :
    eligibleForInnovationExemption exploratory highRisk lawful diligent objectivelyMissedTarget false = false := by
  simp [eligibleForInnovationExemption]

example : eligibleForInnovationExemption true true true true true true = true := by decide
example : eligibleForInnovationExemption true true true true true false = false := by decide
example : eligibleForInnovationExemption true true true true false true = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市科技创新促进条例»


/- 《南通市科技创新促进条例》
南通市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
-/

namespace LocalLaw.«江苏省».«南通市».«南通市科技创新促进条例».Extra8

/- 原文
第八条　支持企业建设应用基础研究实验室，与科研机构、高等学校等开展应用基础研究合作、联合申报自然科学基金项目，以应用研究带动基础研究，促进基础研究与应用研究、成果转化融通发展。
-/

/- 企业应用基础研究支持。以企业为支持对象，列举建设应用基础研究实验室、与科研机构或高校等开展应用基础研究合作、联合申报自然科学基金项目。 -/
def listedResearchSupport (enterprise lab cooperation jointFundApplication : Bool) : Bool :=
  enterprise && (lab || cooperation || jointFundApplication)

theorem joint_application_is_supported (lab cooperation : Bool) :
    listedResearchSupport true lab cooperation true = true := by
  cases lab <;> cases cooperation <;> decide

example : listedResearchSupport true false true false = true := by decide
example : listedResearchSupport true false false false = false := by decide

/- 原文
第五十三条　利用财政性资金设立的科研机构、高等学校和企业，在推进科技管理改革、开展科学技术研究开发、实施科技成果转化活动过程中，相关负责人锐意创新探索，出现决策失误、偏差，但尽到合理注意义务和监督管理职责，未牟取非法利益的，不作负面评价，免除其决策责任。
-/

/- 科研创新探索中的决策责任。财政性资金设立的科研机构、高校和企业的相关负责人，在规定活动中创新探索发生决策失误或偏差，已尽合理注意义务和监督管理职责并未牟取非法利益的，不作负面评价并免除决策责任。 -/
def innovationDecisionProtections
    (coveredInstitution coveredActivity exploration error deviation dueCare supervision illegalBenefit : Bool) :
    Bool × Bool :=
  let qualifies := coveredInstitution && coveredActivity && exploration && (error || deviation) &&
    dueCare && supervision && !illegalBenefit
  (qualifies, qualifies)

theorem illegal_benefit_excludes_protections
    (institution activity exploration error deviation care supervision : Bool) :
    innovationDecisionProtections institution activity exploration error deviation care supervision true =
      (false, false) := by
  simp [innovationDecisionProtections]

example : innovationDecisionProtections true true true false true true true false =
    (true, true) := by decide
example : innovationDecisionProtections true true true true false true false false =
    (false, false) := by decide

end LocalLaw.«江苏省».«南通市».«南通市科技创新促进条例».Extra8
