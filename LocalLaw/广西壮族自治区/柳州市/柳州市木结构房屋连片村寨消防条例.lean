import Std

/- 《柳州市木结构房屋连片村寨消防条例》
柳州市人民代表大会常务委员会 · 索引公布日 2024-02-05，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市木结构房屋连片村寨消防条例»

/- 原文
第十五条　村寨中的志愿消防队应当按照消防安全规范配备灭火器材、破拆器材、个人防护器材等必要的消防器材装备，并由专人负责进行保管维护，不足或者破损的，应当及时补充和更新。
-/

/- 村寨志愿消防队的器材保管维护及补充更新。器材应由专人负责保管维护。不足或破损时，应及时补充和更新。 -/
def equipmentAdministrationCompliant
    (assignedCustodian insufficient damaged timelyReplenishmentAndRenewal : Bool) : Bool :=
  assignedCustodian &&
    ((!insufficient && !damaged) || timelyReplenishmentAndRenewal)

theorem damagedEquipmentTriggersRenewal (insufficient : Bool) :
    equipmentAdministrationCompliant true insufficient true false = false := by
  cases insufficient <;> decide

example : equipmentAdministrationCompliant true false false false = true := by decide
example : equipmentAdministrationCompliant true false true true = true := by decide
example : equipmentAdministrationCompliant false false false true = false := by decide

/- 原文
第二十一条　任何单位和个人禁止有下列影响村寨消防安全的行为：
（一）损坏、挪用或者擅自拆除、停用消防水池、给水管网等消防设施、器材；
（二）在防火间距内堆放木材、柴草等可燃物；
（三）堆放可燃物未与明火保持安全距离；
（四）在未经不燃材料硬化的灶台、火塘上使用明火；
（五）使用不符合标准的电器产品、燃气用具、电气线路保险丝，或者超负荷使用电器；
（六）私拉乱接电气线路或者在电气线路上搭、挂物品；
（七）法律、法规禁止的其他行为。
-/

/- 第一项规定的消防设施、器材保护。损坏或挪用消防设施、器材，以及未经授权拆除或停用，属于禁止行为。 -/
def interferenceWithFireEquipmentProhibited
    (fireEquipment damaged diverted removed suspended authorized : Bool) : Bool :=
  fireEquipment && (damaged || diverted || ((removed || suspended) && !authorized))

theorem unauthorizedSuspensionIsProhibited (removed : Bool) :
    interferenceWithFireEquipmentProhibited true false false removed true false = true := by
  cases removed <;> decide

example : interferenceWithFireEquipmentProhibited true false true false false true = true := by decide
example : interferenceWithFireEquipmentProhibited true false false true false true = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市木结构房屋连片村寨消防条例»
