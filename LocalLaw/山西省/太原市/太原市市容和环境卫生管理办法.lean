import Std

/- 《太原市市容和环境卫生管理办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612879251c3686
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
-/

namespace LocalLaw.«山西省».«太原市».«太原市市容和环境卫生管理办法»

/- 原文
第三十三条　运输流体、散装货物和垃圾的车辆，应当装载适量、密闭苫盖，不得沿途遗撒、泄露，污染路面或者形成二次扬尘。
-/

/- 运输流体、散装货物或垃圾的车辆。装载适量与密闭苫盖分别是运输义务 -/
def transportDuties (covered properLoad sealed spilled leaked polluted dusty : Bool) : Bool :=
  !covered || (properLoad && sealed && !spilled && !leaked && !polluted && !dusty)

theorem uncoveredLoadFails (spilled leaked polluted dusty : Bool) :
    transportDuties true true false spilled leaked polluted dusty = false := by
  simp [transportDuties]

example : transportDuties true true true false false false false = true := by decide
example : transportDuties true true true true false false false = false := by decide

/- 原文
第三十七条　居民（村民）委托环境卫生专业单位承运生活垃圾的单位，应当将垃圾装袋后，按市容环境卫生行政主管部门规定的时间，投放到指定的垃圾站（桶、池）。
-/

/- 条文所述委托环境卫生专业单位承运生活垃圾的投放。生活垃圾装袋后，应在规定时间投放至指定垃圾站、桶或池 -/
def depositDuties (covered bagged prescribedTime designatedPlace : Bool) : Bool :=
  !covered || (bagged && prescribedTime && designatedPlace)

theorem depositOutsidePrescribedTimeFails (designatedPlace : Bool) :
    depositDuties true true false designatedPlace = false := by
  simp [depositDuties]

example : depositDuties true true true true = true := by decide
example : depositDuties true true true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市市容和环境卫生管理办法»
