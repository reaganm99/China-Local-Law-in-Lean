import Std

/- 《内蒙古自治区科学技术普及条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区科学技术普及条例»

/- 原文
第十六条　公园、商场、机场、车站、广场等各类公共场所的经营管理单位，应当在所辖范围内加强科普宣传，城镇公共广告栏、街区灯箱广告中应当有一定比例的科普宣传内容。
-/

/- 城镇公共广告栏与街区灯箱广告。以外部给定的最低比例检验两类广告的科普宣传内容。 -/
def publicityShares (requiredRate publicBoard streetLightbox : Nat) : Prop :=
  requiredRate ≤ publicBoard ∧ requiredRate ≤ streetLightbox

theorem belowShare {requiredRate publicBoard streetLightbox : Nat}
    (below : streetLightbox < requiredRate) :
    ¬ publicityShares requiredRate publicBoard streetLightbox := by
  intro meets
  exact (Nat.not_le_of_lt below) meets.2

example : publicityShares 20 25 20 := by unfold publicityShares; decide
example : ¬ publicityShares 20 25 19 := by unfold publicityShares; decide

/- 原文
第二十二条　科普经费和社会组织、个人捐赠的款物，必须用于科普事业，任何单位或者个人不得克扣、截留、挪用。
-/

/- 科普经费及捐赠款物管理。核验科普用途及有无克扣、截留、挪用。 -/
def resourceUse (forPublicScience deducted intercepted diverted : Bool) : Bool :=
  forPublicScience && !deducted && !intercepted && !diverted

theorem interceptionFails (deducted diverted : Bool) :
    resourceUse true deducted true diverted = false := by
  cases deducted <;> cases diverted <;> decide

example : resourceUse true false false false = true := by decide
example : resourceUse true false true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区科学技术普及条例»
