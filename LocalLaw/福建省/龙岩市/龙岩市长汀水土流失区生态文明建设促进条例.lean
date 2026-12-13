import Std

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2020-07-28，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市长汀水土流失区生态文明建设促进条例»

/- 原文
第十八条　开办生产建设项目和从事集中连片的农业开发生产活动，除从事以植树造林为主的林业活动外，应当依法编制水土保持方案报告书、报告表或者填报水土保持登记表，并按照规定程序报请县级以上水行政主管部门批准或者备案。
-/

/- 水土保持方案或登记及报请批准或备案。生产建设项目或集中连片农业开发生产活动触发水土保持文书和报送义务，以植树造林为主的林业活动除外。 -/
def requiresConservationFiling (construction contiguousAgriculturalDevelopment
    mainlyAfforestationForestry : Bool) : Bool :=
  (construction || contiguousAgriculturalDevelopment) && !mainlyAfforestationForestry

theorem afforestation_exception_overrides_activity_trigger
    (construction contiguousAgriculturalDevelopment : Bool) :
    requiresConservationFiling construction contiguousAgriculturalDevelopment true = false := by
  cases construction <;> cases contiguousAgriculturalDevelopment <;> decide

example : requiresConservationFiling false true false = true := by decide
example : requiresConservationFiling true true true = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市长汀水土流失区生态文明建设促进条例»
