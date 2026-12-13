import Std

/- 《鸡西市城市市容和环境卫生管理条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市城市市容和环境卫生管理条例»

/- 原文
第十二条　责任人应当履行市容环境卫生管理责任，保证责任区符合下列要求：
（一）保持市容整洁，无乱摆摊、乱堆放、乱停放、乱张贴、乱涂画、乱开挖、乱搭建、乱吊挂、违规架设管线、违法设置广告等情形；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
（三）设置环境卫生设施，并保持安全、整洁、完好；
（四）法律、法规规定的其他市容环境卫生要求。
-/

/- 第十二条第三项，责任区环境卫生设施。责任人应设置环境卫生设施并保持安全、整洁、完好 -/
def sanitationFacilitiesCompliant (provided safe clean intact : Bool) : Bool :=
  provided && safe && clean && intact

theorem sanitationFacilitiesFailWhenMissing (safe clean intact : Bool) :
    sanitationFacilitiesCompliant false safe clean intact = false := by
  rfl

example : sanitationFacilitiesCompliant true true true true = true := rfl
example : sanitationFacilitiesCompliant true true true false = false := rfl

/- 原文
第三十一条　举行各类庆典活动燃放烟花爆竹的，活动组织者应当即时清除燃放废弃物。
-/

/- 燃放废弃物的即时清除义务。举行庆典活动并燃放烟花爆竹时，组织者须即时清除废弃物 -/
def organizerImmediateCleanupRequired (celebration fireworksUsed : Bool) : Bool :=
  celebration && fireworksUsed

theorem celebrationCleanupDependsOnFireworks (fireworksUsed : Bool) :
    organizerImmediateCleanupRequired true fireworksUsed = fireworksUsed := by
  rfl

example : organizerImmediateCleanupRequired true true = true := rfl
example : organizerImmediateCleanupRequired true false = false := rfl

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市城市市容和环境卫生管理条例»
