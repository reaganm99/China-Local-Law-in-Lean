import Std

/- 《德州市引黄干渠保护条例》
德州市人民代表大会常务委员会 · 索引公布日 2023-01-11，施行日 2023-04-01
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
-/

namespace LocalLaw.«山东省».«德州市».«德州市引黄干渠保护条例»

/- 原文
第二条　本条例适用于德州市潘庄引黄总干渠、德州市李家岸引黄总干渠、齐河县豆腐窝引黄干渠、齐河县韩刘引黄干渠等四条干渠（以下简称引黄干渠）及其附属设施的建设、管理和保护。
附属设施包括渠堤、截碱沟、水工建筑物、管理站所、量测水设施、信息化设备及标志标识等。
-/

/- 适用干渠。以编号一至四依原文顺序表示列举干渠 -/
def listedCanal (canal : Nat) : Bool := canal == 1 || canal == 2 || canal == 3 || canal == 4
theorem listedCanalCase : listedCanal 4 = true := by rfl
example : listedCanal 1 = true := by decide
example : listedCanal 5 = false := by decide

/- 原文
第十一条　在不兼作公路的渠堤上，禁止大型货车、客车、施工机械和危险化学品运输车辆等机动车辆通行；执行防汛抢险、工程管理和维护、应急救援等任务的车辆除外。
-/

/- 渠堤车辆通行例外。非公路渠堤对列举车辆设禁令并豁免执行条列任务车辆 -/
def embankmentVehicleProhibition (notRoad coveredVehicle exemptTask : Bool) : Bool := notRoad && coveredVehicle && !exemptTask
theorem embankmentVehicleProhibitionCase : embankmentVehicleProhibition true true true = false := by rfl
example : embankmentVehicleProhibition true true false = true := by decide
example : embankmentVehicleProhibition true true true = false := by decide

/- 原文
第十三条　引黄干渠的保护范围为管理范围外一百米相连地域。
-/

/- 保护范围。以米计管理范围外相连地域的边界距离 -/
def canalProtectionRange (outside adjacent : Bool) (meters : Nat) : Bool := outside && adjacent && decide (meters ≤ 100)
theorem canalProtectionRangeCase : canalProtectionRange true true 100 = true := by rfl
example : canalProtectionRange true true 100 = true := by decide
example : canalProtectionRange true true 101 = false := by decide

/- 原文
第十四条　在引黄干渠保护范围内，禁止打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。
-/

/- 保护范围内挖筑鱼塘。保护范围内禁止挖筑鱼塘 -/
def fishPondExcavationProhibited (inProtectionRange excavatingFishPond : Bool) : Bool := inProtectionRange && excavatingFishPond
theorem fishPondExcavationProhibitedCase : fishPondExcavationProhibited true true = true := by rfl
example : fishPondExcavationProhibited true true = true := by decide
example : fishPondExcavationProhibited false true = false := by decide

/- 原文
第二十二条　违反本条例第九条规定的其他行为，由水行政主管部门、农业农村主管部门、生态环境主管部门、公安机关依照《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国渔业法》等有关法律、法规的规定予以处罚。
-/

/- 处罚机关及依据。对第九条其他违法行为由列举机关依有关法律法规处罚，机关依原文顺序编号 -/
def listedEnforcementBody (body : Nat) : Bool := body == 1 || body == 2 || body == 3 || body == 4
theorem listedEnforcementBodyCase : listedEnforcementBody 3 = true := by rfl
example : listedEnforcementBody 4 = true := by decide
example : listedEnforcementBody 5 = false := by decide

end LocalLaw.«山东省».«德州市».«德州市引黄干渠保护条例»
