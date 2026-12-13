import Std

/- 《上海市推进科技创新中心建设条例》
上海市人民代表大会 · 索引公布日 2020-01-20，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
-/

namespace LocalLaw.«上海市».«上海市推进科技创新中心建设条例»

/- 原文
第二十一条　本市建立健全激励创新的项目管理机制。自由探索类研究项目，项目主管部门应当采用开放竞争方式遴选研究人员和团队；目标导向类研究项目，项目主管部门可以采用定向委托方式确定承担主体；可能产生颠覆性创新成果但意见分歧较大的非共识项目，项目主管部门可以采用定向委托的方式予以支持。
财政资金支持的科研项目，项目承担单位应当按照国家和本市有关规定提交科技报告。
-/

/- 第一款，目标导向类项目和非共识项目的定向委托。目标导向类项目可以定向委托。另一路径适用于可能产生颠覆性创新成果且意见分歧较大的非共识项目。 -/
def directCommissionPermitted
    (targetOriented nonConsensus disruptivePotential substantialDisagreement : Bool) : Bool :=
  targetOriented || (nonConsensus && disruptivePotential && substantialDisagreement)

theorem nonTargetedResearchNeedsAllConditions
    (nonConsensus disruptivePotential substantialDisagreement : Bool)
    (h : directCommissionPermitted false nonConsensus disruptivePotential
      substantialDisagreement = true) :
    nonConsensus = true ∧ disruptivePotential = true ∧ substantialDisagreement = true := by
  simp [directCommissionPermitted, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : directCommissionPermitted true false false false = true := by decide
example : directCommissionPermitted false true true true = true := by decide
example : directCommissionPermitted false true true false = false := by decide

/- 原文
第三十八条　鼓励用人单位完善收入分配机制，体现创新贡献的价值导向。科研人员的收入应当与岗位职责、工作业绩、实际贡献紧密联系。
除法律法规另有规定外，财政资金设立的竞争性科研项目的劳务费和绩效支出，经过技术合同认定登记的技术开发、技术咨询、技术服务等活动的奖酬支出，以及职务科技成果转化奖酬支出，可以不纳入当年本单位绩效工资总量。
-/

/- 第二款，绩效工资总量的除外情形。法律法规无另行规定时，第二款列明的三类支出可以不计入本单位当年绩效工资总量。 -/
def canExcludeFromAnnualPerformancePay
    (separateRule competitiveProjectExpense registeredContractReward
      serviceAchievementReward : Bool) : Bool :=
  !separateRule && (competitiveProjectExpense || registeredContractReward || serviceAchievementReward)

theorem separateRuleDisablesGeneralExclusion
    (competitiveProjectExpense registeredContractReward serviceAchievementReward : Bool) :
    canExcludeFromAnnualPerformancePay true competitiveProjectExpense
      registeredContractReward serviceAchievementReward = false := by
  rfl

example : canExcludeFromAnnualPerformancePay false false true false = true := by decide
example : canExcludeFromAnnualPerformancePay false false false false = false := by decide
example : canExcludeFromAnnualPerformancePay true true true true = false := by decide

end LocalLaw.«上海市».«上海市推进科技创新中心建设条例»


/- 《上海市推进科技创新中心建设条例》
上海市人民代表大会 · 索引公布日 2020-01-20，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
-/

namespace LocalLaw.«上海市».«本级».«上海市推进科技创新中心建设条例».Extra3

/- 原文
第三条　本市按照国家战略部署，将上海建设成为创新主体活跃、创新人才集聚、创新能力突出、创新生态优良的综合性、开放型具有全球影响力的科技创新中心，成为科技创新重要策源地、自主创新战略高地和全球创新网络重要枢纽，为我国建设世界科技强国提供重要支撑。
-/

/- 发展目标。依国家部署建设开放综合的科技创新中心，推动主体、人才、能力与生态建设。 -/
def scienceHubGoals3 (nationalStrategy activeInnovators talentConcentration innovationCapacity openEcosystem : Bool) : Bool := nationalStrategy && activeInnovators && talentConcentration && innovationCapacity && openEcosystem
theorem scienceHubGoals3Positive : scienceHubGoals3 true true true true true = true := rfl
example : scienceHubGoals3 true true true true true = true := rfl
example : scienceHubGoals3 true false true true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市推进科技创新中心建设条例».Extra3
