import Std

/- 《广西壮族自治区土地管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-09-22，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区土地管理条例»

/- 原文
第二十六条　单位和个人在国土空间规划确定的可开垦区域内，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当向土地所在地设区的市、县（市、区）人民政府自然资源主管部门提出申请，按照下列规定批准：
（一）一次性开发不超过五十公顷的，由县级人民政府批准；
（二）一次性开发超过五十公顷的，由设区的市人民政府批准。
-/

/- 符合本条适用范围的国有荒山、荒地、荒滩一次性开发的审批层级。一次性开发面积不超过五十公顷由县级人民政府批准，超过五十公顷由设区的市人民政府批准。以有理数表示公顷，保留五十公顷边界。 -/
inductive ReclamationApproval where
  | county
  | districtCity
  deriving DecidableEq

def reclamationApproval (hectares : Rat) : ReclamationApproval :=
  if hectares ≤ 50 then .county else .districtCity

theorem countyApprovalIffWithinFiftyHectares (hectares : Rat) :
    reclamationApproval hectares = .county ↔ hectares ≤ 50 := by
  unfold reclamationApproval
  split <;> simp_all

example : reclamationApproval 50 = .county := by decide +kernel
example : reclamationApproval (501 / 10) = .districtCity := by decide +kernel

/- 原文
第五十条　宅基地由乡（镇）人民政府或者有宅基地管理职责的街道办事处审核批准。涉及占用农用地的，依照国家和自治区的有关规定办理农用地转用审批手续。
宅基地面积按照如下标准执行：
（一）平原地区和城市郊区每户宅基地面积不得超过一百平方米；
（二）丘陵地区、山区每户宅基地面积不得超过一百五十平方米。
-/

/- 每户宅基地面积上限。平原地区和城市郊区上限为一百平方米，丘陵地区和山区上限为一百五十平方米。面积采用有理数，以表示不足一平方米的面积差。 -/
inductive HomesteadAreaRegion where
  | plainOrSuburb
  | hillOrMountain

def homesteadAreaLimit : HomesteadAreaRegion → Rat
  | .plainOrSuburb => 100
  | .hillOrMountain => 150

def homesteadAreaWithinLimit (region : HomesteadAreaRegion) (squareMetres : Rat) : Prop :=
  squareMetres ≤ homesteadAreaLimit region

theorem homesteadPlainLimitImpliesHillLimit (squareMetres : Rat)
    (withinPlainLimit : homesteadAreaWithinLimit .plainOrSuburb squareMetres) :
    homesteadAreaWithinLimit .hillOrMountain squareMetres := by
  change squareMetres ≤ 100 at withinPlainLimit
  change squareMetres ≤ 150
  exact Rat.le_trans withinPlainLimit (by decide +kernel)

example : homesteadAreaWithinLimit .hillOrMountain 150 := by
  unfold homesteadAreaWithinLimit homesteadAreaLimit
  decide +kernel

example : ¬ homesteadAreaWithinLimit .plainOrSuburb (1001 / 10) := by
  unfold homesteadAreaWithinLimit homesteadAreaLimit
  decide +kernel

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区土地管理条例»
