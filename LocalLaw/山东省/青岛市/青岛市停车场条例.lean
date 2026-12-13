import Std

/- 《青岛市停车场条例》
青岛市人民代表大会常务委员会 · 索引公布日 2023-01-10，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市停车场条例»

/- 原文
第十六条　新建、改建、扩建交通客运换乘站、中小学校、医院以及其他客流集中的公共场所，应当在项目用地范围内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同时交付使用。
-/

/- 客流集中公共场所的落客区。新改扩建项目的落客区须在用地范围内并同步交付。 -/
def DropoffRequired (publicVenue buildExpandOrAlter : Bool) : Prop :=
  publicVenue = true ∧ buildExpandOrAlter = true

def DropoffCompliant (withinSite simultaneous : Bool) : Prop :=
  withinSite = true ∧ simultaneous = true

theorem dropoff_requirements (venue project withinSite simultaneous : Bool)
    (h : DropoffRequired venue project → DropoffCompliant withinSite simultaneous)
    (hv : venue = true) (hp : project = true) :
    withinSite = true ∧ simultaneous = true :=
  h ⟨hv, hp⟩

example : DropoffCompliant true true := ⟨rfl, rfl⟩
example : ¬ DropoffCompliant true false := by unfold DropoffCompliant; decide

/- 原文
第十九条　市、区（市）人民政府采用下列方式支持和鼓励社会力量投资建设停车场：
（一）新建独立公共停车场的，在不改变用地性质和用途、不减少停车泊位数量的前提下，可以配建不超过总建筑面积百分之二十的附属商业设施；
（二）在符合规划和相关标准规范的前提下，新建建筑超过配建标准建设的停车泊位建筑面积不计入容积率；在已建成的住宅小区内增加停车场建筑面积的，不增收土地使用权出让金；
（三）法律、法规规定和政府确定的其他方式。
-/

/- 第一项附属商业面积。独立公共停车场新建时，可在保持用地性质与用途及泊位数的前提下配建不超过总建筑面积百分之二十的附属商业设施。 -/
def CommercialAllowed (independentNew sameNature sameUse keepsSpaces : Bool)
    (commercial total : Nat) : Prop :=
  independentNew = true ∧ sameNature = true ∧ sameUse = true ∧
    keepsSpaces = true ∧ 5 * commercial ≤ total

theorem commercial_limit (a b c d : Bool) (commercial total : Nat)
    (h : CommercialAllowed a b c d commercial total) : 5 * commercial ≤ total :=
  h.2.2.2.2

example : CommercialAllowed true true true true 20 100 := by
  unfold CommercialAllowed; decide
example : ¬ CommercialAllowed true true true true 21 100 := by
  unfold CommercialAllowed; decide

/- 原文
第二十八条　下列路段和区域不得设置道路停车泊位：
（一）快速路主路以及其他交通流量大的城市道路；
（二）消防车通道、无障碍设施通道、医疗救护通道；
（三）已建成能够提供充足车位的公共停车场服务半径三百米以内的区域；
（四）水、电、气等地下管道工作井及其一点五米以内的路段；
（五）法律、法规禁止机动车临时停放的路段和区域。
-/

/- 第三、四项的距离禁设条件。充足公共停车场服务半径三百米内，或者地下管道工作井及其一点五米内，禁止设置道路停车泊位，距离以厘米记。 -/
def DistanceBarsParking (adequate : Bool) (lotCm wellCm : Nat) : Prop :=
  (adequate = true ∧ lotCm ≤ 30000) ∨ wellCm ≤ 150

theorem well_boundary (adequate : Bool) (lotCm : Nat) :
    DistanceBarsParking adequate lotCm 150 := Or.inr (Nat.le_refl 150)

example : DistanceBarsParking true 30000 151 := by unfold DistanceBarsParking; decide
example : ¬ DistanceBarsParking false 30000 151 := by unfold DistanceBarsParking; decide

end LocalLaw.«山东省».«青岛市».«青岛市停车场条例»
