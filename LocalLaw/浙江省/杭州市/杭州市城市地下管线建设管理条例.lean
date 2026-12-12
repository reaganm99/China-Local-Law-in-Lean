import Std

/- 《杭州市城市地下管线建设管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-06-02，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市城市地下管线建设管理条例»

/- 原文
第十二条　同步实施的管线工程，可以由主体建设工程建设单位统筹安排管线综合设计等技术前期工作。
-/

/- 同步管线工程前期工作。主体工程建设单位可统筹同步实施管线的技术前期工作 -/
inductive DesignTask
  | integratedPipelineDesign
  | construction
  deriving DecidableEq

def mayCoordinateDesign (synchronous mainProjectDeveloper : Bool) (task : DesignTask) : Prop :=
  synchronous = true ∧ mainProjectDeveloper = true ∧ task = .integratedPipelineDesign

theorem synchronousPipelineDesignMayBeCoordinated
    {synchronous mainProjectDeveloper : Bool}
    (hs : synchronous = true) (hm : mainProjectDeveloper = true) :
    mayCoordinateDesign synchronous mainProjectDeveloper .integratedPipelineDesign :=
  ⟨hs, hm, rfl⟩

example : mayCoordinateDesign true true .integratedPipelineDesign := by
  unfold mayCoordinateDesign
  decide
example : ¬ mayCoordinateDesign false true .integratedPipelineDesign := by
  unfold mayCoordinateDesign
  decide

/- 原文
第二十七条　除法律、法规另有规定外，管线产权单位废弃城市地下管线的，应当采取封填管道、检查井等措施，进行无害化处理，消除环境和结构安全隐患；具备拆除条件时，应当及时予以拆除。
建设工程施工过程中，管线产权单位需要处置废弃的城市地下管线的，可以委托建设单位组织处置。
-/

/- 废弃城市地下管线拆除。法律法规无另行规定且具备拆除条件时，产权单位应及时拆除废弃管线 -/
def timelyRemovalRequired (abandoned feasible supersedingRule : Bool) : Prop :=
  abandoned = true ∧ feasible = true ∧ supersedingRule = false

theorem abandonedPipelineMustBeRemovedWhenFeasible
    {abandoned feasible supersedingRule : Bool}
    (ha : abandoned = true) (hf : feasible = true) (hr : supersedingRule = false) :
    timelyRemovalRequired abandoned feasible supersedingRule :=
  ⟨ha, hf, hr⟩

example : timelyRemovalRequired true true false := by
  unfold timelyRemovalRequired
  decide
example : ¬ timelyRemovalRequired true true true := by
  unfold timelyRemovalRequired
  decide
example : ¬ timelyRemovalRequired true false false := by
  unfold timelyRemovalRequired
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市城市地下管线建设管理条例»
