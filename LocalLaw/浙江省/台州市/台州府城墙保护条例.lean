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


/- 《台州府城墙保护条例》
台州市人民代表大会常务委员会 · 索引公布日 2021-10-12，施行日 2021-10-12
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
-/

namespace LocalLaw.«浙江省».«台州市».«台州府城墙保护条例».Extra10

/- 原文
第十条　城墙保护范围内禁止下列行为：
（一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（二）存储、堆放易燃易爆物品；
（三）从事可能造成城墙潮湿、高温、腐蚀等危害城墙安全的活动；
（四）在城墙上架设、安装与城墙保护、合理利用无关的设备、装置；
（五）在城墙上取砖、石以及其他构件；
（六）擅自在城墙上打桩、挂线、凿孔；
在城墙或者城墙保护标志上刻划、涂污、张贴、悬挂；
（八）乱倒垃圾，乱扔废弃物；
（九）法律、法规规定的其他禁止行为。
-/

/- 城墙保护范围内可独立形式化的行为禁令。城墙保护范围内禁止未经授权的普通建设工程。另禁止可能造成潮湿、高温或腐蚀等的活动、在城墙上安装无关设备或取走构件、在城墙或保护标志上刻划涂污张贴悬挂、乱倒垃圾或乱扔废弃物，以及其他法定禁止行为。 -/
def protectedWallConductProhibited
    (inProtectedArea harmfulToFabric unrelatedInstallation removal
      markingOrPosting littering otherwiseProhibited : Bool) : Bool :=
  inProtectedArea && (harmfulToFabric || unrelatedInstallation || removal ||
    markingOrPosting || littering || otherwiseProhibited)

theorem protectedWallConductProhibited_iff (inProtectedArea harmfulToFabric unrelatedInstallation
    removal markingOrPosting littering otherwiseProhibited : Bool) :
    protectedWallConductProhibited inProtectedArea harmfulToFabric unrelatedInstallation removal
      markingOrPosting littering otherwiseProhibited = true ↔
    inProtectedArea = true ∧ (harmfulToFabric = true ∨ unrelatedInstallation = true ∨
      removal = true ∨ markingOrPosting = true ∨ littering = true ∨ otherwiseProhibited = true) := by
  simp [protectedWallConductProhibited, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : protectedWallConductProhibited true false false true false false false = true := by decide
example : protectedWallConductProhibited false false false true false false false = false := by decide
example : protectedWallConductProhibited true false false false false false false = false := by decide

def ordinaryWallConstructionProhibited (inProtectedArea projectWithoutAuthorization : Bool) : Bool :=
  inProtectedArea && projectWithoutAuthorization

theorem ordinaryWallConstructionProhibited_iff (inProtectedArea projectWithoutAuthorization : Bool) :
    ordinaryWallConstructionProhibited inProtectedArea projectWithoutAuthorization = true ↔
      inProtectedArea = true ∧ projectWithoutAuthorization = true := by
  simp [ordinaryWallConstructionProhibited, Bool.and_eq_true]

example : ordinaryWallConstructionProhibited true true = true := by decide
example : ordinaryWallConstructionProhibited true false = false := by decide

/- 原文
第十一条　因城墙保护、防洪等特殊情况需要在城墙保护范围内进行工程建设或者爆破、钻探、挖掘等作业的，必须保证城墙的安全，符合文物保护和防洪要求，并严格按照法律、法规和国家有关规定办理审批手续。
-/

/- 保护范围内特殊需要项目的行政条件。保护范围内因特殊情况需要的项目应同时保证城墙安全、符合文物保护及防洪要求并依法办理审批手续。 -/
def specialWorkConditions
    (eligibleNeed wallSafe heritageCompliant floodCompliant approvalComplete : Bool) : Bool :=
  eligibleNeed && wallSafe && heritageCompliant && floodCompliant && approvalComplete

theorem noApprovalFailsSpecialWorkConditions (eligibleNeed wallSafe heritageCompliant
    floodCompliant : Bool) :
    specialWorkConditions eligibleNeed wallSafe heritageCompliant floodCompliant false = false := by
  simp [specialWorkConditions]

example : specialWorkConditions true true true true true = true := by decide
example : specialWorkConditions true true true false true = false := by decide

end LocalLaw.«浙江省».«台州市».«台州府城墙保护条例».Extra10
