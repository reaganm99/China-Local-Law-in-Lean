import Std

/- 《大同市农村自建房屋质量管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2022-01-17，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
-/

namespace LocalLaw.«山西省».«大同市».«大同市农村自建房屋质量管理条例»

/- 原文
第十条　乡（镇）人民政府、街道办事处应当加强规划实施监督和施工过程质量安全管理，建立村民住宅建设档案。
自建房人建设房屋应当选择经过建筑技能培训、满足技能要求的建筑施工人员或者有资质的建筑施工企业。
受村民委托的建筑施工人员或者施工单位应当按照设计图、施工技术标准和操作规程施工，形成施工记录，对施工作业安全与质量安全负责。
-/

/- 第二款承建主体的选择。施工人员须同时经过技能培训并满足技能要求，具有资质的施工企业为另一选择 -/
inductive ContractorChoice where
  | worker (trained meetsSkillRequirements : Bool)
  | enterprise (qualified : Bool)

def contractorMeetsChoiceRule : ContractorChoice → Prop
  | .worker trained meetsSkillRequirements => trained = true ∧ meetsSkillRequirements = true
  | .enterprise qualified => qualified = true

theorem trainingAloneDoesNotQualifyWorker :
    ¬ contractorMeetsChoiceRule (.worker true false) := by
  unfold contractorMeetsChoiceRule
  decide

example : contractorMeetsChoiceRule (.worker true true) := by
  unfold contractorMeetsChoiceRule
  decide

example : contractorMeetsChoiceRule (.enterprise true) := by
  unfold contractorMeetsChoiceRule
  decide

example : ¬ contractorMeetsChoiceRule (.enterprise false) := by
  unfold contractorMeetsChoiceRule
  decide

/- 原文
第十五条　市场监管部门负责对生产、流通环节的建筑材料产品质量进行监督管理，加强建筑材料产品质量抽查，并将相关信息及时向社会公示。
技术服务
-/

/- 市场监管部门产品质量监督职责。分别记录对生产及流通环节的质量监督，并列纳入加强抽查和及时公示 -/
def materialsOversightMet (production distribution strongerSampling timelyDisclosure : Prop) :
    Prop :=
  production ∧ distribution ∧ strongerSampling ∧ timelyDisclosure

theorem materialsOversightAfterBothStages
    {production distribution strongerSampling timelyDisclosure : Prop}
    (overseesProduction : production) (overseesDistribution : distribution) :
    materialsOversightMet production distribution strongerSampling timelyDisclosure ↔
      strongerSampling ∧ timelyDisclosure := by
  constructor
  · intro meets
    exact meets.2.2
  · intro remaining
    exact ⟨overseesProduction, overseesDistribution, remaining⟩

example : materialsOversightMet True True True True := ⟨trivial, trivial, trivial, trivial⟩

example : ¬ materialsOversightMet True True True False := fun meets => meets.2.2.2

end LocalLaw.«山西省».«大同市».«大同市农村自建房屋质量管理条例»
