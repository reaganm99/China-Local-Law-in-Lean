import Std

/- 《台州府城墙保护条例》
台州市人民代表大会常务委员会 · 索引公布日 2021-10-12，施行日 2021-10-12
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
-/

namespace LocalLaw.«浙江省».«台州市».«台州府城墙保护条例»

/- 原文
第二条　台州府城墙的保护、利用和管理，适用本条例。
本条例所称台州府城墙（以下简称城墙）位于临海市古城街道，包括城墙主墙体、敌台、马面、瓮城、城门、城楼等建筑以及城墙遗址。
-/

/- 适用范围与城墙定义摘录。在临海市古城街道的城墙主墙体、敌台、马面、瓮城、城门、城楼和城墙遗址的保护、利用和管理适用本条例，模型仅判定上述明列对象。 -/
inductive ListedWallComponent
  | mainWall | defensivePlatform | projectingBastion | barbican
  | gate | gateTower | wallRemains | unlisted

inductive WallActivity
  | protection | use | management | unrelated

def inListedScope (inGucheng : Bool) (component : ListedWallComponent)
    (activity : WallActivity) : Bool :=
  inGucheng && (match component, activity with
    | .unlisted, _ | _, .unrelated => false
    | _, _ => true)

theorem wallRemainsManagementRequiresLocation (inGucheng : Bool) :
    inListedScope inGucheng .wallRemains .management = inGucheng := by
  cases inGucheng <;> rfl

example : inListedScope true .barbican .protection = true := by decide
example : inListedScope false .wallRemains .management = false := by decide

/- 原文
第十七条　城墙的景观照明应当采用安全低温、环保节能的照明方式。安装的照明设施或者智能化应用设施应当与城墙景观相协调，不得破坏城墙的结构和风貌。
-/

/- 照明方式与设施安装。景观照明应兼顾低温安全、环保节能；安装照明或智能化设施还须与城墙景观协调，且不得破坏城墙结构和风貌。 -/
def compliantLandscapeLighting (safeLowTemp ecoEfficient coordinated
    preservesStructure preservesAppearance : Bool) : Bool :=
  safeLowTemp && ecoEfficient && coordinated && preservesStructure && preservesAppearance

theorem coordinatedLightingCannotDamageStructure (preservesAppearance : Bool) :
    compliantLandscapeLighting true true true false preservesAppearance = false := by
  rfl

example : compliantLandscapeLighting true true true true true = true := by decide
example : compliantLandscapeLighting true true true true false = false := by decide

end LocalLaw.«浙江省».«台州市».«台州府城墙保护条例»
