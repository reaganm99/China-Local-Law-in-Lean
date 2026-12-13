import Std

/- 《鄂尔多斯市绿色矿山建设管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市绿色矿山建设管理条例»

/- 原文
第十条　露天煤矿采煤作业、排土场占地、矿坑水疏排等应当符合相关设计要求，废渣、矸石、尾矿等处置应当符合安全、环保等相关规定。
露天煤矿应当建设规范完备的水循环处理设施和矿区排水系统，循环使用矿坑水。采掘场有旧巷火区或者开采容易自燃的煤层，应当采取灭火措施并设置煤层消防设施。
-/

/- 仅核对第二款首句所列水循环、排水与矿坑水利用，露天煤矿主体和适用范围由外部核实。两类设施均须规范完备，并核实循环使用矿坑水。 -/
def waterDuties (cycleFacility drainageSystem waterReused : Bool) : Bool :=
  cycleFacility && drainageSystem && waterReused

theorem recycling_needed (cycleFacility drainageSystem : Bool) :
    waterDuties cycleFacility drainageSystem false = false := by
  simp [waterDuties]

example : waterDuties true true true = true := by rfl
example : waterDuties false true true = false := by rfl
example : waterDuties true false true = false := by rfl
example : waterDuties true true false = false := by rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市绿色矿山建设管理条例»
