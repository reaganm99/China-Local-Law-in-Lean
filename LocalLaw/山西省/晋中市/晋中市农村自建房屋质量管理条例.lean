import Std

/- 《晋中市农村自建房屋质量管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2022-01-23，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市农村自建房屋质量管理条例»

/- 原文
第十二条　承揽农民自建低层住宅施工、监理业务的单位应当具备相应资质，严格执行国家有关标准、规范和操作规程等，对承揽的房屋工程质量终身负责。
承揽农民自建低层住宅施工项目的建筑工匠，应当经县级以上人民政府住房和城乡建设主管部门培训。
-/

/- 单位承揽农民自建低层住宅施工或监理。要求相应资质、执行国家有关标准规范和操作规程，并对承揽工程承担终身质量责任 -/
def contractorMeetsArt12 (qualified followsStandards followsNorms followsProcedures lifelongResponsibility : Bool) : Bool :=
  qualified && followsStandards && followsNorms && followsProcedures && lifelongResponsibility

theorem qualificationAloneIsInsufficient (standards norms responsibility : Bool) :
    contractorMeetsArt12 true standards norms false responsibility = false := by
  simp [contractorMeetsArt12]

example : contractorMeetsArt12 true true true true true = true := by decide
example : contractorMeetsArt12 true true true true false = false := by decide

/- 原文
第十八条　建房人应当在施工完成后及时组织设计、施工、监理等各方进行竣工验收。
竣工验收合格后,建房人应当报乡（镇）人民政府申请宅基地和建房规划许可验收。
-/

/- 竣工验收合格后的报验。建房人向乡镇人民政府申请宅基地和建房规划许可验收 -/
def followupAcceptanceMet (completionAccepted reportedToTownship landApplication permitApplication : Bool) : Bool :=
  !completionAccepted || (reportedToTownship && landApplication && permitApplication)

theorem planningPermitApplicationRequired (landApplication : Bool) :
    followupAcceptanceMet true true landApplication false = false := by
  simp [followupAcceptanceMet]

example : followupAcceptanceMet true true true true = true := by decide
example : followupAcceptanceMet true false true true = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市农村自建房屋质量管理条例»


/- 《晋中市农村自建房屋质量管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2022-01-23，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市农村自建房屋质量管理条例».Extra20

/- 原文
第二十条　农民自建低层住宅改建、扩建、翻建的建筑质量管理，按照新建项目执行。
-/

/- 全文。农民自建低层住宅改扩建或翻建，质量管理依新建项目执行。 -/
def newConstructionStandard20 (farmerBuilt ruralLowRiseHome remodel expand rebuild : Bool) : Bool := farmerBuilt && ruralLowRiseHome && (remodel || expand || rebuild)
theorem newConstructionStandard20Positive : newConstructionStandard20 true true false false true = true := rfl
example : newConstructionStandard20 true true false false true = true := rfl
example : newConstructionStandard20 true false true false false = false := rfl

end LocalLaw.«山西省».«晋中市».«晋中市农村自建房屋质量管理条例».Extra20
