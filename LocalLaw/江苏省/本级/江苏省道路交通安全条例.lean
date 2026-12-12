import Std

/- 《江苏省道路交通安全条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
-/

namespace LocalLaw.«江苏省».«本级».«江苏省道路交通安全条例»

/- 原文
第二十三条　道路运输站（场）经营者应当健全和落实安全管理制度，不得允许无号牌或者无车辆行驶证、车辆营运证（依法不需要办理车辆营运证的除外）的车辆进站（场）运输旅客或者装载配载货物，并采取措施防止超限超载车辆或者未经安全检查的车辆出站。
-/

/- 运输站场进站证件。车辆进站运输旅客或装载配载货物须具备号牌和行驶证，依法无需办理营运证的车辆适用营运证例外。 -/
def stationDocumentsMet (plate registration operatingPermit permitExempt : Bool) : Bool :=
  plate && registration && (operatingPermit || permitExempt)

theorem permit_exemption_preserves_plate_and_registration
    (plate registration operatingPermit : Bool) :
    stationDocumentsMet plate registration operatingPermit true = (plate && registration) := by
  simp [stationDocumentsMet]

example : stationDocumentsMet true true false true = true := by decide
example : stationDocumentsMet true true false false = false := by decide
example : stationDocumentsMet true false false true = false := by decide

/- 原文
第四十条　道路沿线单位、居住区的机动车出入口，应当设置在交通流量相对较小的路段上，并按照有关标准设置停车让行或者减速让行的交通标志、交通标线。
在道路上增设、改造平面交叉道口、出入口，应当符合有关规定，并依法办理审批手续。
-/

/- 道路平面交叉道口和出入口审批。在道路上增设或改造平面交叉道口、出入口须符合有关规定并依法办理审批手续。 -/
inductive RoadAccessWork where
  | addIntersection | rebuildIntersection | addAccess | rebuildAccess

def roadAccessWorkMeetsRequirements (_work : RoadAccessWork)
    (meetsRegulations approvalHandled : Bool) : Bool :=
  meetsRegulations && approvalHandled

theorem access_reconstruction_requires_approval (meetsRegulations : Bool) :
    roadAccessWorkMeetsRequirements .rebuildAccess meetsRegulations false = false := by
  simp [roadAccessWorkMeetsRequirements]

example : roadAccessWorkMeetsRequirements .addIntersection true true = true := by decide
example : roadAccessWorkMeetsRequirements .rebuildAccess true false = false := by decide
example : roadAccessWorkMeetsRequirements .addAccess false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省道路交通安全条例»
