import Std

/- 《天津市轨道交通运营安全条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
-/

namespace LocalLaw.«天津市».«本级».«天津市轨道交通运营安全条例»

/- 原文
第九条　轨道交通规划中涉及公共安全、人民防空、防洪排涝等方面的设施设备和场地、用房等，应当与轨道交通工程同步规划、同步设计、同步施工、同步验收、同步投入使用，并加强运行维护管理，为安全运营提供基础条件。
-/

/- 配套设施同步义务。轨道交通所列公共配套设施和场地、用房与工程同步规划设计施工验收投用 -/
def railPlanningParallelImplementation (railProject coveredAuxiliaryProvision synchronizedPlanning synchronizedDesign synchronizedConstruction synchronizedAcceptance synchronizedUse : Bool) : Bool :=
  railProject && coveredAuxiliaryProvision && synchronizedPlanning && synchronizedDesign && synchronizedConstruction && synchronizedAcceptance && synchronizedUse

theorem railPlanningParallelImplementationBoundary :
    railPlanningParallelImplementation true true true true true true true = true ∧ railPlanningParallelImplementation true true true true true true false = false := by decide

example : railPlanningParallelImplementation true true true true true true true = true := by decide
example : railPlanningParallelImplementation true true true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市轨道交通运营安全条例»
