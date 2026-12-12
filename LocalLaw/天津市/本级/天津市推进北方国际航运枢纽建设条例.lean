import Std

/- 《天津市推进北方国际航运枢纽建设条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
-/

namespace LocalLaw.«天津市».«天津市推进北方国际航运枢纽建设条例»

/- 原文
第二十四条　港口经营人应当优先采用清洁化生产方式，优化用能结构，推动电能、风能、氢能等清洁能源应用，完善生产作业流程，提高大宗散货作业清洁化水平。
新建、改建、扩建码头工程应当同步设计、建设岸基供电设施，已建码头按照规定逐步实施岸基供电设施改造。油气化工码头除外。
本市采取措施推动靠港船舶按照规定使用岸电，提升船舶靠港岸电使用率。
-/

/- 第二款的岸基供电设施。普通码头的新建、改建及扩建工程须同步设计、建设岸基供电设施，已建码头按规定逐步改造；油气化工码头除外。 -/
inductive TerminalProject where
  | newBuild
  | reconstruction
  | expansion
  | existing

inductive ShorePowerRequirement where
  | concurrentDesignAndConstruction
  | gradualRetrofit
  deriving DecidableEq

def shorePowerRequirement (oilGasChemical : Bool) (project : TerminalProject) :
    Option ShorePowerRequirement :=
  match oilGasChemical, project with
  | true, _ => none
  | false, .existing => some .gradualRetrofit
  | false, _ => some .concurrentDesignAndConstruction

theorem specialTerminalExcepted (project : TerminalProject) :
    shorePowerRequirement true project = none := by
  cases project <;> rfl

example : shorePowerRequirement false .expansion = some .concurrentDesignAndConstruction := by
  decide
example : shorePowerRequirement false .existing ≠ some .concurrentDesignAndConstruction := by
  decide

end LocalLaw.«天津市».«天津市推进北方国际航运枢纽建设条例»
