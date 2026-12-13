import Std

/- 《宁波市余姚江水污染防治条例》
宁波市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市余姚江水污染防治条例»

/- 原文
第九条　禁止新建、扩建向余姚江排放含有国家污水综合排放标准中第一类污染物（总汞、烷基汞、总镉、总铬、六价铬、总砷、总铅、总镍、苯并芘等）的建设项目，以及化学制浆、制革、氰化物生产等严重污染水体的建设项目。
-/

/- 余姚江水污染防治。新建或扩建项目触及两类水污染禁建情形之一时，适用本条禁止规定。 -/
def projectProhibited (newBuild expansion dischargeFirstClassToRiver severeWaterPollution : Bool) : Bool :=
  (newBuild || expansion) && (dischargeFirstClassToRiver || severeWaterPollution)

theorem expansionWithSeverePollutionProhibited (newBuild discharge : Bool) :
    projectProhibited newBuild true discharge true = true := by
  cases newBuild <;> cases discharge <;> decide

example : projectProhibited true false true false = true := by decide
example : projectProhibited false false true true = false := by decide

/- 原文
第二十二条　建设项目的水污染防治设施必须与主体工程同时设计、同时施工、同时投产使用。与建设项目有关的原有污染应当同时治理。
依法需环境影响评价审批的建设项目竣工后，其水污染防治设施应当按照国家规定的标准和程序验收合格后，方可投入生产或者使用。
-/

/- 建设项目水污染防治设施验收。依法需环境影响评价审批的项目竣工后，防治设施须按国家规定的标准和程序验收合格，方可投入生产或者使用。 -/
def acceptanceRequirementMet (completed needsApproval acceptedUnderNationalRules : Bool) : Bool :=
  !(completed && needsApproval) || acceptedUnderNationalRules

theorem requiredAcceptanceMissing :
    acceptanceRequirementMet true true false = false := by decide

example : acceptanceRequirementMet true true true = true := by decide
example : acceptanceRequirementMet true true false = false := by decide
example : acceptanceRequirementMet true false false = true := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市余姚江水污染防治条例»


/- 《宁波市余姚江水污染防治条例》
宁波市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市余姚江水污染防治条例».Extra10

/- 原文
第十条　严格控制新建、扩建向余姚江排污的造纸、漂染、粘胶纤维、生物发酵、麻类加工、合成化工、有色金属冶炼等建设项目。
-/

/- 建设项目行政管控。新建扩建且向余姚江排污的明列或相类项目须严格控制。 -/
def yuyaoDischargingProjectControl (newOrExpanded dischargesToYuyaoRiver coveredIndustry strictlyControlled : Bool) : Bool :=
  !(newOrExpanded && dischargesToYuyaoRiver && coveredIndustry) || (strictlyControlled)
theorem yuyaoDischargingProjectControlRequired (strictlyControlled : Bool) :
    yuyaoDischargingProjectControl true true true strictlyControlled = true ↔ strictlyControlled = true := by
  simp [yuyaoDischargingProjectControl]
example : yuyaoDischargingProjectControl true true true true = true := by decide
example : yuyaoDischargingProjectControl true true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市余姚江水污染防治条例».Extra10
