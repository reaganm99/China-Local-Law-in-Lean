import Std

/- 《吉林市国有土地上房屋征收与补偿条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市国有土地上房屋征收与补偿条例»

/- 原文
第十四条　市、县级人民政府作出房屋征收决定后，三日内在吉林市住房和城乡建设局网站和房屋征收范围内公告。公告应当载明下列事项：
（一）征收的目的和依据；
（二）征收的地点和范围；
（三）征收补偿方案；
（四）房屋征收实施单位名称；
（五）行政复议、行政诉讼权利；
（六）其他应当公告的事项；
-/

/- 征收决定作出后的公告时限、渠道与事项。三日内在指定网站和征收范围内公告，并载明法定事项。 -/
def completeNotice (days : Nat) (onWebsite inArea purposeAndBasis locationAndScope
    compensationPlan implementationUnit reviewAndLitigation otherRequiredItems : Bool) : Prop :=
  days ≤ 3 ∧ onWebsite = true ∧ inArea = true ∧ purposeAndBasis = true ∧
    locationAndScope = true ∧ compensationPlan = true ∧ implementationUnit = true ∧
    reviewAndLitigation = true ∧ otherRequiredItems = true

theorem notice_has_both_channels {days : Nat} {website area purpose location plan unit rights other : Bool}
    (h : completeNotice days website area purpose location plan unit rights other) :
    website = true ∧ area = true := ⟨h.2.1, h.2.2.1⟩

example : completeNotice 3 true true true true true true true true := by
  unfold completeNotice
  decide
example : ¬ completeNotice 3 true false true true true true true true := by
  unfold completeNotice
  decide

/- 原文
第三十条　新建用于产权调换的住宅房屋，设计户型的套内建筑面积，一室不得低于四十平方米，二室不得低于五十四平方米，三室不得低于六十九平方米。
-/

/- 新建产权调换住宅的一室、二室、三室设计户型。按户型确定套内建筑面积的最低值。 -/
inductive Layout where
  | oneRoom | twoRoom | threeRoom

def minimumArea : Layout → Nat
  | .oneRoom => 40
  | .twoRoom => 54
  | .threeRoom => 69

def meetsArea (layout : Layout) (squareMeters : Rat) : Prop :=
  (minimumArea layout : Rat) ≤ squareMeters

theorem two_room_minimum (area : Rat) : meetsArea .twoRoom area ↔ 54 ≤ area := by
  rfl

example : meetsArea .threeRoom 69 := by unfold meetsArea minimumArea; decide
example : ¬ meetsArea .twoRoom 53 := by unfold meetsArea minimumArea; decide

end LocalLaw.«吉林省».«吉林市».«吉林市国有土地上房屋征收与补偿条例»
