import Std

/- 《杭州市城市供水管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-12-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市城市供水管理条例»

/- 原文
第十八条　新建、改建、扩建的工程项目，应按规定建设配套节约用水设施，节约用水设施的技术指标应符合国家规定。
城市供水行政主管部门应当参与节约用水设施的竣工验收，竣工验收不合格的，主体工程项目不得投入使用。
-/

/- 工程项目的配套节约用水设施、验收参与及投入使用限制。新建、改建、扩建项目应按规定建设配套节水设施，其技术指标应符合国家规定；供水行政主管部门应参与竣工验收；验收不合格时禁止主体项目投入使用 -/
structure WaterSavingProject where
  requiredFacilitiesBuilt : Prop
  technicalIndicatorsMeetNationalRules : Prop
  waterAuthorityParticipatesInAcceptance : Prop
  acceptanceFailed : Prop
  mainProjectInUse : Prop

def meetsWaterSavingProjectRequirements (project : WaterSavingProject) : Prop :=
  project.requiredFacilitiesBuilt ∧
    project.technicalIndicatorsMeetNationalRules ∧
    project.waterAuthorityParticipatesInAcceptance ∧
    (project.acceptanceFailed → ¬ project.mainProjectInUse)

theorem waterSavingRequirements (project : WaterSavingProject) :
    meetsWaterSavingProjectRequirements project ↔
      (project.requiredFacilitiesBuilt ∧ project.technicalIndicatorsMeetNationalRules) ∧
      project.waterAuthorityParticipatesInAcceptance ∧
      ¬ (project.acceptanceFailed ∧ project.mainProjectInUse) := by
  constructor
  · rintro ⟨built, standards, participated, restriction⟩
    exact ⟨⟨built, standards⟩, participated, fun facts => restriction facts.1 facts.2⟩
  · rintro ⟨⟨built, standards⟩, participated, restriction⟩
    exact ⟨built, standards, participated, fun failed used => restriction ⟨failed, used⟩⟩

example : meetsWaterSavingProjectRequirements ⟨True, True, True, True, False⟩ :=
  ⟨True.intro, True.intro, True.intro, fun _ used => used⟩

example : ¬ meetsWaterSavingProjectRequirements ⟨True, True, True, True, True⟩ :=
  fun requirements => requirements.2.2.2 True.intro True.intro

example : ¬ meetsWaterSavingProjectRequirements ⟨True, True, False, False, True⟩ :=
  fun requirements => requirements.2.2.1

example : ¬ meetsWaterSavingProjectRequirements ⟨False, True, True, False, False⟩ :=
  fun requirements => requirements.1

/- 原文
第四十一条　用户因拆迁等原因要求停止供水的，应及时到城市公共供水企业办理拆表销户手续，结清费用。单位因房产移交、兼并等原因需变更用户的，应在结清费用的基础上，与城市公共供水企业重签供用水合同并办理过户手续。
-/

/- 用户因拆迁等原因要求停止供水的手续及费用。用户应及时到城市公共供水企业办理拆表销户手续并结清费用 -/
structure RequestedSupplyTermination where
  timelyMeterRemovalAndAccountClosureAtSupplier : Prop
  feesSettled : Prop

def fulfillsRequestedSupplyTermination (request : RequestedSupplyTermination) : Prop :=
  request.timelyMeterRemovalAndAccountClosureAtSupplier ∧ request.feesSettled

theorem terminationRequiresFormalitiesAndSettlement
    (request : RequestedSupplyTermination) (h : fulfillsRequestedSupplyTermination request) :
    request.timelyMeterRemovalAndAccountClosureAtSupplier ∧ request.feesSettled := h

example : fulfillsRequestedSupplyTermination ⟨True, True⟩ :=
  ⟨True.intro, True.intro⟩

example : ¬ fulfillsRequestedSupplyTermination ⟨True, False⟩ := by
  intro h
  exact h.2

end LocalLaw.«浙江省».«杭州市».«杭州市城市供水管理条例»


/- 《杭州市城市供水管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-12-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市城市供水管理条例».Extra33

/- 原文
第三十三条　用户用水设施的清洗、消毒应由专业清洗单位进行。
-/

/- 用户设施清洁的承办资格。用户用水设施清洗消毒由专业清洗单位实施 -/
def professionalWaterFacilityCleaning (userWaterFacility cleaningOrDisinfection professionalCleaningProvider : Bool) : Bool :=
  userWaterFacility && cleaningOrDisinfection && professionalCleaningProvider

theorem professionalWaterFacilityCleaningBoundary :
    professionalWaterFacilityCleaning true true true = true ∧ professionalWaterFacilityCleaning true true false = false := by decide

example : professionalWaterFacilityCleaning true true true = true := by decide
example : professionalWaterFacilityCleaning true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市城市供水管理条例».Extra33
