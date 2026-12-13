import Std

/- 《黑河市城市供热用热办法》
黑河市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-04-03
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市城市供热用热办法»

/- 原文
第十四条　有供热设施的阁楼、地下室、半地下室、地下车库，顶板下表面与地面的净高在一点二米（不含一点二米）以下的，不计算供热面积；净高在一点二米以上，二点一米（不含二点一米）以下的，按照供热面积的二分之一计算；净高在二点一米以上的，全部计入供热面积。
-/

/- 装有供热设施的指定空间供热面积。对有供热设施的阁楼、地下室、半地下室和地下车库，按净高划分不计、半计与全计三个档次 -/
inductive HeatingAreaShare where
  | none
  | half
  | full
  deriving DecidableEq

-- 净高以毫米为单位。
def heatingAreaShare (heightMillimeters : Nat) : HeatingAreaShare :=
  if heightMillimeters < 1200 then .none
  else if heightMillimeters < 2100 then .half
  else .full

theorem fullAreaAtOrAboveUpperHeight (heightMillimeters : Nat)
    (reachesUpperHeight : 2100 ≤ heightMillimeters) :
    heatingAreaShare heightMillimeters = .full := by
  have reachesLowerHeight : 1200 ≤ heightMillimeters :=
    Nat.le_trans (by decide) reachesUpperHeight
  simp [heatingAreaShare, Nat.not_lt_of_ge reachesLowerHeight, Nat.not_lt_of_ge reachesUpperHeight]

example : heatingAreaShare 1199 = .none := by decide
example : heatingAreaShare 1200 = .half := by decide
example : heatingAreaShare 2099 = .half := by decide
example : heatingAreaShare 2100 = .full := by decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市城市供热用热办法»
