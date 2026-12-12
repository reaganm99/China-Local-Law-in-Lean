import Std

/- 《宁夏回族自治区科学技术进步条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区科学技术进步条例»

/- 原文
第二十三条　利用财政性资金设立的科学技术研究开发机构、高等学校等获得的职务科技成果，应当依法将不低于百分之八十的转化净收入作为对完成、转化职务科技成果做出重要贡献的集体和个人的奖励和报酬，其中对研发和成果转化做出主要贡献人员的奖励份额不低于奖励总额的百分之五十。
科学技术研究开发机构、高等学校等单位的科学技术人员开展技术开发、技术咨询、技术服务等活动，可以按照科技成果转化有关规定提取奖酬金。
-/

/- 第一款关于规定范围内职务科技成果的转化奖酬比例。利用财政性资金设立的科研机构、高等学校等取得的职务科技成果，奖励报酬至少占转化净收入的百分之八十，主要贡献人员的份额至少占奖励总额的百分之五十。以同一最小货币单位计量各金额。 -/
def conversionRewardMinimums (netIncome totalRewards principalRewards : Nat) : Prop :=
  4 * netIncome ≤ 5 * totalRewards ∧ totalRewards ≤ 2 * principalRewards

theorem principalContributorsReceiveAtLeastFortyPercent
    {netIncome totalRewards principalRewards : Nat}
    (h : conversionRewardMinimums netIncome totalRewards principalRewards) :
    2 * netIncome ≤ 5 * principalRewards := by
  obtain ⟨totalMinimum, principalMinimum⟩ := h
  omega

example : conversionRewardMinimums 100 80 40 := by
  unfold conversionRewardMinimums
  decide

example : ¬ conversionRewardMinimums 100 90 44 := by
  unfold conversionRewardMinimums
  decide

/- 原文
第四十四条　县级以上人民政府应当建立科学技术人员创新创业容错免责机制。
对承担财政性资金支持的探索性强、风险高的科学技术研究开发项目的科学技术人员，原始记录等能够证明已经履行了勤勉尽责义务仍不能完成该项目的，予以免责。
-/

/- 第二款关于承担特定科研项目的科学技术人员免责。项目受到财政性资金支持且探索性强、风险高，项目仍未能完成，原始记录等能够证明承担人员已履行勤勉尽责义务时，予以免责。 -/
def researchFailureExemption
    (fiscalFunding highlyExploratory highRisk projectUncompleted evidenceOfDueDiligence : Bool) :
    Bool :=
  fiscalFunding && highlyExploratory && highRisk && projectUncompleted && evidenceOfDueDiligence

theorem exemptionRequiresEvidenceOfDueDiligence
    (funded exploratory risky uncompleted : Bool) :
    researchFailureExemption funded exploratory risky uncompleted false = false := by
  simp [researchFailureExemption]

example : researchFailureExemption true true true true true = true := by decide

example : researchFailureExemption true true false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区科学技术进步条例»
