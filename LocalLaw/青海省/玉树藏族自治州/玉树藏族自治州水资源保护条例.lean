import Std

/- 《玉树藏族自治州水资源保护条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2024-10-18，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州水资源保护条例»

/- 原文
第十九条　州、县（市）人民政府水行政主管部门对取用水户实行计划用水管理，及时核定下达取用水户的年度用水计划。年度用水计划需要调整的，应当经州、县（市）人民政府水行政主管部门重新核定。
下列单位和个人应当纳入计划用水管理：
（一）使用公共供水且月用水量达到一百立方米以上的；
（二）经营性洗浴、游泳、水上娱乐、洗车等特殊用水的；
（三）其他根据法律、法规规定应当纳入计划用水管理的情形。
-/

/- 第二款。公共供水月用水量达到一百立方米，或属于特殊用水，或存在其他法定情形，任一情形即纳入计划用水管理。 -/
def plannedUse (publicSupply : Bool) (monthlyCubicMetres : Nat)
    (specialUse otherStatutoryCase : Bool) : Prop :=
  (publicSupply = true ∧ 100 ≤ monthlyCubicMetres) ∨
    specialUse = true ∨ otherStatutoryCase = true

theorem plannedUseAtThreshold (specialUse otherStatutoryCase : Bool) :
    plannedUse true 100 specialUse otherStatutoryCase := by
  exact Or.inl ⟨rfl, Nat.le_refl 100⟩

example : ¬ plannedUse true 99 false false := by
  unfold plannedUse
  decide

example : plannedUse false 10 true false := by
  unfold plannedUse
  decide

/- 原文
第二十三条　州、县（市）人民政府水行政主管部门应当加强对地下水取水情况的监督检查。
在公共供水管网覆盖范围内能够满足用水需求的地区，单位和个人原有的自备水井应当逐步关闭。
任何单位和个人不得向废弃水井排放或者倾倒污水、垃圾、废渣以及其他废弃物。废弃水井所属单位或者个人应当采取封填等措施进行处理，防止污染地下水。
-/

/- 第二款。公共供水管网覆盖且足以满足用水需求时，单位和个人原有自备水井应逐步关闭。 -/
def gradualWellClosureRequired (covered meetsDemand existingSelfSupplyWell : Bool) : Prop :=
  covered = true ∧ meetsDemand = true ∧ existingSelfSupplyWell = true

theorem insufficientSupplyBlocksClosureRule (covered existingSelfSupplyWell : Bool) :
    ¬ gradualWellClosureRequired covered false existingSelfSupplyWell := by
  simp [gradualWellClosureRequired]

example : gradualWellClosureRequired true true true := by
  unfold gradualWellClosureRequired
  decide

example : ¬ gradualWellClosureRequired false true true := by
  unfold gradualWellClosureRequired
  decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州水资源保护条例»
