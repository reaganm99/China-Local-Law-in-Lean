import Std

/- 《洛阳市《文物保护法》实施细则》
洛阳市人民代表大会常务委员会 · 索引公布日 2024-04-23，施行日 2024-04-23
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市《文物保护法》实施细则»

/- 原文
第十六条　文物保护单位中属于国家所有的纪念建筑物或古建筑（含附属建筑），未经市文物行政管理部门报上一级文物行政管理部门同意，并报原公布的人民政府批准，不得改变其管理体制和隶属关系。
-/

/- 国有纪念建筑物或古建筑的管理体制和隶属关系变更。适用对象未经上级文物部门同意或未经原公布政府批准，不得变更 -/
def managementChangeBarred (covered upperConsent originalApproval : Bool) : Prop :=
  covered = true ∧ ¬ (upperConsent = true ∧ originalApproval = true)

theorem changeRequiresBothApprovals (upperConsent originalApproval : Bool)
    (notBarred : ¬ managementChangeBarred true upperConsent originalApproval) :
    upperConsent = true ∧ originalApproval = true := by
  cases upperConsent <;> cases originalApproval <;> simp_all [managementChangeBarred]

example : managementChangeBarred true true false := by unfold managementChangeBarred; decide
example : ¬ managementChangeBarred true true true := by unfold managementChangeBarred; decide

/- 原文
第二十二条　一切考古发掘单位，均应及时向市文物行政管理部门提出发掘情况的报告，并应尽快编写发掘学术报告。发掘学术报告编出后，所有出土文物应列出清单，除根据需要经市文物行政管理部门报省文物行政管理部门批准，留下少数标本外，移交市文物行政管理部门指定的单位保管，任何单位和个人不得侵占，未经发掘单位同意，任何人不得发表尚未公开发表的文物资料。
-/

/- 发掘学术报告完成后的出土文物移交。报告编出后应向市文物部门指定单位移交，按需要经市报省批准留存的少数标本除外 -/
def transferRequired (reportCompleted retentionNeeded fewSpecimens provincialApprovalViaCity : Bool) : Prop :=
  reportCompleted = true ∧
    ¬ (retentionNeeded = true ∧ fewSpecimens = true ∧ provincialApprovalViaCity = true)

theorem unapprovedSpecimensMustBeTransferred (retentionNeeded fewSpecimens : Bool) :
    transferRequired true retentionNeeded fewSpecimens false := by
  simp [transferRequired]

example : transferRequired true true true false := by unfold transferRequired; decide
example : ¬ transferRequired true true true true := by unfold transferRequired; decide

end LocalLaw.«河南省».«洛阳市».«洛阳市《文物保护法》实施细则»


/- 《洛阳市《文物保护法》实施细则》
洛阳市人民代表大会常务委员会 · 索引公布日 2024-04-23，施行日 2024-04-23
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市《文物保护法》实施细则».Extra47

/- 原文
第四十七条　非法经营（含收购、贩运、转手倒卖）文物，情节严重构成犯罪的，以投机倒把罪论处。
-/

/- 历史文本罪名适用条件。归档条文对非法经营文物、情节严重且构罪的情形列为投机倒把罪。 -/
def archivedIllegalAntiquitiesTradeRule (culturalRelic illegalTrade seriousCircumstances constitutesCrime : Bool) : Bool :=
  culturalRelic && illegalTrade && seriousCircumstances && constitutesCrime

theorem archivedIllegalAntiquitiesTradeRuleIff (culturalRelic illegalTrade seriousCircumstances constitutesCrime : Bool) :
    archivedIllegalAntiquitiesTradeRule culturalRelic illegalTrade seriousCircumstances constitutesCrime = true ↔ culturalRelic = true ∧ illegalTrade = true ∧ seriousCircumstances = true ∧ constitutesCrime = true := by
  simp [archivedIllegalAntiquitiesTradeRule, Bool.and_eq_true, and_assoc]

example : archivedIllegalAntiquitiesTradeRule true true true true = true := by decide
example : archivedIllegalAntiquitiesTradeRule false true true true = false := by decide
example : archivedIllegalAntiquitiesTradeRule true false true true = false := by decide
example : archivedIllegalAntiquitiesTradeRule true true false true = false := by decide
example : archivedIllegalAntiquitiesTradeRule true true true false = false := by decide

/- 原文
第四十九条　走私不属于珍贵文物的一般文物出口，以走私罪论处。
-/

/- 走私一般文物出口的处理。归档条文对非珍贵的一般文物走私出口以走私罪论处。 -/
def archivedGeneralRelicExportSmuggling (ordinaryNonPreciousRelic smuggled exported : Bool) : Bool :=
  ordinaryNonPreciousRelic && smuggled && exported

theorem archivedGeneralRelicExportSmugglingIff (ordinaryNonPreciousRelic smuggled exported : Bool) :
    archivedGeneralRelicExportSmuggling ordinaryNonPreciousRelic smuggled exported = true ↔ ordinaryNonPreciousRelic = true ∧ smuggled = true ∧ exported = true := by
  simp [archivedGeneralRelicExportSmuggling, Bool.and_eq_true, and_assoc]

example : archivedGeneralRelicExportSmuggling true true true = true := by decide
example : archivedGeneralRelicExportSmuggling false true true = false := by decide
example : archivedGeneralRelicExportSmuggling true false true = false := by decide
example : archivedGeneralRelicExportSmuggling true true false = false := by decide

/- 原文
第五十条　哄抢施工、生产中出土的文物，以抢夺罪论处。
-/

/- 哄抢出土文物的处理。归档条文将施工生产中出土文物被哄抢的行为以抢夺罪论处。 -/
def archivedExcavatedRelicSeizure (culturalRelic unearthedDuringConstructionOrProduction seizedByCrowd : Bool) : Bool :=
  culturalRelic && unearthedDuringConstructionOrProduction && seizedByCrowd

theorem archivedExcavatedRelicSeizureIff (culturalRelic unearthedDuringConstructionOrProduction seizedByCrowd : Bool) :
    archivedExcavatedRelicSeizure culturalRelic unearthedDuringConstructionOrProduction seizedByCrowd = true ↔ culturalRelic = true ∧ unearthedDuringConstructionOrProduction = true ∧ seizedByCrowd = true := by
  simp [archivedExcavatedRelicSeizure, Bool.and_eq_true, and_assoc]

example : archivedExcavatedRelicSeizure true true true = true := by decide
example : archivedExcavatedRelicSeizure false true true = false := by decide
example : archivedExcavatedRelicSeizure true false true = false := by decide
example : archivedExcavatedRelicSeizure true true false = false := by decide

/- 原文
第五十一条　国家工作人员玩忽职守，致使文物被盗、被毁、流失，造成重大损失的，以玩忽职守罪论处。
-/

/- 职务过失与重大损失。归档条文将国家工作人员玩忽职守致文物被盗毁或流失并造成重大损失的行为以玩忽职守罪处理。 -/
def archivedRelicNeglectLiability (governmentFunctionary neglectOfDuty causesTheftDestructionOrLoss majorLoss : Bool) : Bool :=
  governmentFunctionary && neglectOfDuty && causesTheftDestructionOrLoss && majorLoss

theorem archivedRelicNeglectLiabilityIff (governmentFunctionary neglectOfDuty causesTheftDestructionOrLoss majorLoss : Bool) :
    archivedRelicNeglectLiability governmentFunctionary neglectOfDuty causesTheftDestructionOrLoss majorLoss = true ↔ governmentFunctionary = true ∧ neglectOfDuty = true ∧ causesTheftDestructionOrLoss = true ∧ majorLoss = true := by
  simp [archivedRelicNeglectLiability, Bool.and_eq_true, and_assoc]

example : archivedRelicNeglectLiability true true true true = true := by decide
example : archivedRelicNeglectLiability false true true true = false := by decide
example : archivedRelicNeglectLiability true false true true = false := by decide
example : archivedRelicNeglectLiability true true false true = false := by decide
example : archivedRelicNeglectLiability true true true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市《文物保护法》实施细则».Extra47
