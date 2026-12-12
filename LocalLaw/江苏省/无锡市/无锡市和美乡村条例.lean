import Std

/- 《无锡市和美乡村条例》
无锡市人民代表大会常务委员会 · 索引公布日 2024-01-29，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市和美乡村条例»

/- 原文
第十二条　生态环境、住房城乡建设、水利、文广旅游等部门可以根据本级人民政府和美乡村建设的目标任务，编制相关专项规划或者指导意见，细化政策举措并组织实施。
-/

/- 相关专项规划或指导意见。列举部门可依据本级政府确定的和美乡村建设目标任务，编制相关专项规划或者指导意见。对其他部门的情形留待本模型范围之外。 -/
inductive ListedVillagePlanningDepartment where
  | ecologyEnvironment
  | housingUrbanRuralDevelopment
  | waterResources
  | cultureBroadcastingTourism

inductive VillagePlanningInstrument where
  | specialPlan
  | guidanceOpinion

def article12SupportsCompilation (_department : ListedVillagePlanningDepartment)
    (_instrument : VillagePlanningInstrument) (basedOnSameLevelGovernmentTasks : Bool) :
    Bool :=
  basedOnSameLevelGovernmentTasks

theorem listedDepartmentMayChooseEitherInstrument (department : ListedVillagePlanningDepartment) :
    article12SupportsCompilation department .specialPlan true = true ∧
      article12SupportsCompilation department .guidanceOpinion true = true := by
  exact ⟨rfl, rfl⟩

example : article12SupportsCompilation .waterResources .guidanceOpinion true = true := by decide
example : article12SupportsCompilation .ecologyEnvironment .specialPlan false = false := by decide

/- 原文
第二十三条　镇人民政府、街道办事处应当推进农村公共厕所建设和户厕改造，加强农村厕所改造与生活污水处理的有效衔接，在污水管网覆盖地区建设下水道式水冲厕所，在污水管网尚未覆盖的地区设置生态厕所，保持农村无害化卫生户厕全覆盖，推进厕所污物无害化处理和资源化利用。
-/

/- 农村厕所建设方式。以污水管网是否覆盖为条件，分别选择下水道式水冲厕所和生态厕所。 -/
inductive VillageToiletType where
  | sewerConnectedFlush
  | ecological
  deriving DecidableEq

def requiredVillageToiletType (hasSewerCoverage : Bool) : VillageToiletType :=
  if hasSewerCoverage then .sewerConnectedFlush else .ecological

theorem ecologicalToiletIffNoSewerCoverage (hasSewerCoverage : Bool) :
    requiredVillageToiletType hasSewerCoverage = .ecological ↔ hasSewerCoverage = false := by
  cases hasSewerCoverage <;> decide

example : requiredVillageToiletType false = .ecological := by decide
example : requiredVillageToiletType true ≠ .ecological := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市和美乡村条例»
