import Std

/- 《河北省绿化条例》
河北省人民代表大会常务委员会 · 索引公布日 2017-05-26，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
-/

namespace LocalLaw.«河北省».«本级».«河北省绿化条例»

/- 原文
第十二条　植树造林应当遵守造林技术规程，实行科学造林，提高林木的成活率和保存率。
县级以上人民政府应当对本行政区域内年度造林情况组织检查验收，验收结果向社会公开。除国家特别规定的干旱、半干旱地区外，成活率不足百分之八十五的，不得计入年度造林完成面积。
-/

/- 第二款年度造林完成面积统计。非国家特别规定的干旱、半干旱地区，成活率不足百分之八十五时不得计入年度造林完成面积 -/
def excludedFromAnnualArea (survived planted : Nat) (specialArea : Bool) : Prop :=
  specialArea = false ∧ 100 * survived < 85 * planted

theorem low_survival_excludes_without_special_area {survived planted : Nat}
    (lowSurvival : 100 * survived < 85 * planted) :
    excludedFromAnnualArea survived planted false :=
  ⟨rfl, lowSurvival⟩

example : excludedFromAnnualArea 84 100 false := by
  unfold excludedFromAnnualArea
  decide

example : ¬ excludedFromAnnualArea 85 100 false := by
  unfold excludedFromAnnualArea
  decide

example : ¬ excludedFromAnnualArea 84 100 true := by
  unfold excludedFromAnnualArea
  decide

/- 原文
第六十五条　违反本条例规定，对不服从公共绿地管理单位管理的商业、服务摊点，由城市绿化行政主管部门给予警告，可以并处占地面积每日每平方米五元至十元的罚款。
-/

/- 商业、服务摊点不服从公共绿地管理的并处罚款。已触发警告时，可并处按占地面积每日每平方米五至十元计算的罚款 -/
def optionalGreenSpaceFine (ignoredManagement : Bool)
    (squareMetres days amount : Nat) : Prop :=
  ignoredManagement = true ∧
    5 * (squareMetres * days) ≤ amount ∧ amount ≤ 10 * (squareMetres * days)

theorem minimum_optional_fine_within_bounds (squareMetres days : Nat) :
    optionalGreenSpaceFine true squareMetres days (5 * (squareMetres * days)) := by
  exact ⟨rfl, Nat.le_refl _, Nat.mul_le_mul_right _ (by decide : 5 ≤ 10)⟩

example : optionalGreenSpaceFine true 3 2 42 := by
  unfold optionalGreenSpaceFine
  decide

example : ¬ optionalGreenSpaceFine true 3 2 61 := by
  unfold optionalGreenSpaceFine
  decide

example : ¬ optionalGreenSpaceFine false 3 2 42 := by
  unfold optionalGreenSpaceFine
  decide

end LocalLaw.«河北省».«本级».«河北省绿化条例»
