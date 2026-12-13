import Std

/- 《昭通市扬尘污染防治条例》
昭通市人民代表大会常务委员会 · 索引公布日 2022-03-28，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
-/

namespace LocalLaw.«云南省».«昭通市».«昭通市扬尘污染防治条例»

/- 原文
第十六条　矿山开采、石材生产加工企业应当采取下列扬尘污染防治措施：
（一）露天爆破、凿岩等作业过程中应当采取洒水、喷淋、吸尘等措施；
（二）易产生扬尘污染的生产加工区应当封闭，并采取洒水、喷淋、吸尘等措施；
（三）物料堆放区和场内、出口道路应当进行硬化或者铺装，并及时洒水、冲洗、清扫；
（四）堆放易产生扬尘污染的物料应当密闭；不能密闭的应当设置不低于物料高度的严密围挡，并采取覆盖或者洒水、喷淋等措施；
（五）出入口处设置车辆清洗设备以及配套的排水、泥砂沉淀设施，车辆出场前应当对车底、车轮和车身冲洗干净后方可驶离场地。
-/

/- 第（二）至（五）项的扬尘控制措施。易扬尘加工区须封闭并抑尘。堆放区及道路须硬化或铺装并及时洒水、冲洗、清扫。易扬尘物料须密闭，不能密闭时须设置严密且达到规定高度的围挡并覆盖或抑尘。出入口须有清洗设备和配套排水、沉淀设施，车辆须在离场前洗净指定部位。 -/
def processingAreaControls (dustProne enclosed dustSuppressed : Bool) : Bool :=
  !dustProne || (enclosed && dustSuppressed)

def roadAndStorageControls (hardened paved timelyWatered timelyWashed timelySwept : Bool) : Bool :=
  (hardened || paved) && timelyWatered && timelyWashed && timelySwept

def materialControls (canSeal sealed tightBarrier covered dustSuppressed : Bool)
    (materialHeight barrierHeight : Nat) : Bool :=
  if canSeal then sealed
  else tightBarrier && decide (materialHeight ≤ barrierHeight) && (covered || dustSuppressed)

def exitControls (washEquipment drainage sedimentFacilities underbodyClean wheelsClean bodyClean : Bool) : Bool :=
  washEquipment && drainage && sedimentFacilities && underbodyClean && wheelsClean && bodyClean

theorem unsealableMaterialNeedsAdequateBarrier (sealed tightBarrier covered dustSuppressed : Bool)
    (materialHeight barrierHeight : Nat) (tooLow : barrierHeight < materialHeight) :
    materialControls false sealed tightBarrier covered dustSuppressed materialHeight barrierHeight = false := by
  simp [materialControls, Nat.not_le_of_gt tooLow]

example : materialControls false false true true false 5 5 = true := by decide
example : materialControls false false true true true 5 4 = false := by decide
example : processingAreaControls true false true = false := by decide
example : roadAndStorageControls false true true true true = true := by decide
example : exitControls true true true false true true = false := by decide

end LocalLaw.«云南省».«昭通市».«昭通市扬尘污染防治条例»
