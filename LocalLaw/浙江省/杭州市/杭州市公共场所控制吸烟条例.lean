import Std

/- 《杭州市公共场所控制吸烟条例》
杭州市人民代表大会常务委员会 · 索引公布日 2018-10-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市公共场所控制吸烟条例»

/- 原文
第十一条　禁止吸烟标识应当清晰，其内容包括禁止吸烟的图形警示标识、违法吸烟的法律责任、投诉举报电话号码等。
卫生行政部门负责制定禁止吸烟标识制作标准及其张贴要求。
-/

/- 禁止吸烟标识的清晰度及明列内容。标识应清晰并具备禁烟图形警示、违法吸烟法律责任及投诉举报电话号码 -/
def requiredSignDetails (clear graphic liability complaintNumber : Bool) : Bool :=
  clear && graphic && liability && complaintNumber

theorem signFailsWithoutComplaintNumber (clear graphic liability : Bool) :
    requiredSignDetails clear graphic liability false = false := by
  simp [requiredSignDetails]

example : requiredSignDetails true true true true = true := by decide
example : requiredSignDetails true false true true = false := by decide

/- 原文
第三十四条　本条例下列用语的含义是：
吸烟是指吸入、呼出烟草的烟雾或有害电子烟气雾，以及持有点燃的烟草制品的行为。
室内是指有顶部遮蔽且四周封闭总面积达百分之五十以上的建筑物、构筑物内的所有空间。
-/

/- 室内的定义。建筑物或构筑物内的空间须有顶部遮蔽，且四周封闭面积比例至少为百分之五十 -/
def indoorSpace (inBuildingOrStructure roofCover : Bool)
    (enclosedArea totalSurroundingArea : Nat) : Prop :=
  inBuildingOrStructure = true ∧ roofCover = true ∧
  0 < totalSurroundingArea ∧ enclosedArea ≤ totalSurroundingArea ∧
  totalSurroundingArea ≤ 2 * enclosedArea

theorem halfEnclosedWithRoofQualifies (enclosed total : Nat)
    (positive : 0 < total) (half : total = 2 * enclosed) :
    indoorSpace true true enclosed total := by
  unfold indoorSpace
  exact ⟨rfl, rfl, positive, by omega, by omega⟩

example : indoorSpace true true 50 100 := by unfold indoorSpace; decide
example : ¬ indoorSpace true true 49 100 := by unfold indoorSpace; decide
example : ¬ indoorSpace true false 80 100 := by unfold indoorSpace; decide

end LocalLaw.«浙江省».«杭州市».«杭州市公共场所控制吸烟条例»
