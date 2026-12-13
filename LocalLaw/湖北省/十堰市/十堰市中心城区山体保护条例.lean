import Std

/- 《十堰市中心城区山体保护条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市中心城区山体保护条例»

/- 原文
第二十条　一级保护山体为禁建区，其范围内除允许依法依规建设消防、能源、通信、气象、地震监测和生态游步道等公共基础设施以外，禁止其他建设行为。
二级保护山体为限建区，其范围内除允许依法依规建设前款规定的设施外，可以适度建设对社会开放的游园及配套服务设施，禁止其他建设行为。
-/

/- 一级、二级保护山体建设限制。依法依规建设公共基础设施属于两级例外，二级还可适度建设开放游园及配套设施 -/
def withinConstructionException
    (levelTwo lawfulPublicInfrastructure moderatePublicGarden : Bool) : Bool :=
  lawfulPublicInfrastructure || (levelTwo && moderatePublicGarden)

theorem public_garden_exception_level_two (levelTwo : Bool) :
    withinConstructionException levelTwo false true = levelTwo := by
  cases levelTwo <;> rfl

example : withinConstructionException true false true = true := rfl
example : withinConstructionException false false true = false := rfl

/- 原文
第二十八条　山体修复治理应当与项目主体建设同步规划、同步设计、同步实施、同步验收，未验收或者验收不合格的，相关部门不得办理建设项目竣工验收备案手续。
-/

/- 竣工验收备案。山体修复治理未验收或验收不合格时不得办理竣工验收备案 -/
def restorationBarsFiling (inspected passed : Bool) : Bool :=
  !inspected || !passed

theorem failed_inspection_bars_filing :
    restorationBarsFiling true false = true := rfl

example : restorationBarsFiling false false = true := rfl
example : restorationBarsFiling true true = false := rfl

end LocalLaw.«湖北省».«十堰市».«十堰市中心城区山体保护条例»
