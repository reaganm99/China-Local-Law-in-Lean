import Std

/- 《眉山市黑龙滩水库保护条例》
眉山市人民代表大会常务委员会 · 索引公布日 2023-05-29，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市黑龙滩水库保护条例»

/- 原文
第七条　黑龙滩水库实行河湖长制。市、县、乡三级河湖长协调推进黑龙滩水库水污染防治、水环境治理、水生态修复和相关保护管理等工作。
-/

/- 河湖长制。市、县、乡三级河湖长协调推进保护管理工作。 -/
def reservoirCoordination (municipal county township : Bool) : Bool :=
  municipal && county && township

theorem a7_countyCoordinates (m c t : Bool) (h : reservoirCoordination m c t = true) :
    c = true := by
  cases m <;> cases c <;> cases t <;> revert h <;> decide

example : reservoirCoordination true true true = true := rfl
example : reservoirCoordination true false true = false := rfl
example : reservoirCoordination true true false = false := rfl

/- 原文
第二十一条　在黑龙滩水库内行驶的船舶应当使用清洁能源动力，但执行应急抢险救援任务的除外。未使用清洁能源动力的船舶应当进行清洁能源改造，不能实现改造的，市人民政府应当组织退出并给予补偿。
-/

/- 水库船舶退出。在水库内行驶且未使用清洁能源的船舶不能改造时，由市政府组织退出并补偿。 -/
def boatExitAndCompensation (inReservoir cleanPower convertible : Bool) : Bool :=
  inReservoir && !cleanPower && !convertible
theorem a21_nonconvertibleBoat : boatExitAndCompensation true false false = true := by decide
example : boatExitAndCompensation true false true = false := by decide
example : boatExitAndCompensation true true false = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市黑龙滩水库保护条例»
