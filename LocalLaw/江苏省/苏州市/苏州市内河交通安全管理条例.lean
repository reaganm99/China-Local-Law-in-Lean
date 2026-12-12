import Std

/- 《苏州市内河交通安全管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2018-01-24，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市内河交通安全管理条例»

/- 原文
第十三条　船舶载运货物应当保证船舶稳性，不得影响驾驶视线。未经地方海事管理机构核定并采取必要安全措施的，船舶载运的货物，甲板以上高度不得超过船舶型深的二分之一，积载宽度不得超出舷外各五十厘米，长度不得超出船身。
船舶拖带、顶推应当采取单排一列编队方式，不得使用长缆、独缆、绑拖等拖带方式。使用偏缆不得超过拖船宽度的二分之一。
-/

/- 船舶载运货物的甲板以上高度、两侧外伸宽度和长度。船舶型深与各尺寸均以厘米计；地方海事管理机构核定且已采取必要安全措施的，免于本项尺寸限制。 -/
def cargoDimensions (approved precautions : Bool)
    (depth height port starboard hull cargoLength : Nat) : Prop :=
  (approved = true ∧ precautions = true) ∨
    (2 * height ≤ depth ∧ port ≤ 50 ∧ starboard ≤ 50 ∧ cargoLength ≤ hull)

theorem approval_alone_retains_cargo_limits
    {depth height port starboard hull cargoLength : Nat}
    (h : cargoDimensions true false depth height port starboard hull cargoLength) :
    2 * height ≤ depth ∧ port ≤ 50 ∧ starboard ≤ 50 ∧ cargoLength ≤ hull := by
  rcases h with exception | limits
  · cases exception.2
  · exact limits

example : cargoDimensions true false 201 100 50 50 300 300 := by unfold cargoDimensions; decide
example : ¬ cargoDimensions true false 201 101 50 50 300 300 := by unfold cargoDimensions; decide
example : cargoDimensions true true 201 101 51 50 300 300 := by unfold cargoDimensions; decide

/- 原文
第二十七条　快速船、游客自行操作的旅游船艇的活动范围，应当与浴场、游泳区边界线以及相邻航道保持十五米以上的安全距离。
快速船航行离岸距离不得超过五公里（有航线签注的除外）。
-/

/- 快速船与游客自行操作的旅游船艇活动范围。距浴场、游泳区边界线及相邻航道均应至少十五米；快速船另须满足离岸五千米上限，有航线签注的免于离岸上限。距离以米计。 -/
def vesselActivityDistances (fast endorsed : Bool)
    (bathing swimming channel offshore : Nat) : Prop :=
  15 ≤ bathing ∧ 15 ≤ swimming ∧ 15 ≤ channel ∧
    (fast = false ∨ endorsed = true ∨ offshore ≤ 5000)

theorem route_endorsement_preserves_channel_distance {bathing swimming channel offshore : Nat}
    (h : vesselActivityDistances true true bathing swimming channel offshore) :
    15 ≤ channel :=
  h.2.2.1

example : vesselActivityDistances true false 15 15 15 5000 := by unfold vesselActivityDistances; decide
example : ¬ vesselActivityDistances true false 15 15 15 5001 := by unfold vesselActivityDistances; decide
example : vesselActivityDistances true true 15 15 15 5001 := by unfold vesselActivityDistances; decide
example : ¬ vesselActivityDistances true true 15 15 14 5001 := by unfold vesselActivityDistances; decide

end LocalLaw.«江苏省».«苏州市».«苏州市内河交通安全管理条例»
