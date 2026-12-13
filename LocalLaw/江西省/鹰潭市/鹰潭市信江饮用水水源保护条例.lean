import Std

/- 《鹰潭市信江饮用水水源保护条例》
鹰潭市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市信江饮用水水源保护条例»

/- 原文
第八条　市、区（市）人民政府（管委会）应当建设应急备用水源工程或者联网供水，建立健全应急水源保护措施，并制定城乡饮用水安全应急预案。
-/

/- 应急供水与预案。相应政府应当建设应急备用水源工程或者联网供水，并建立健全应急水源保护措施及制定城乡饮用水安全应急预案。 -/
def emergencyWaterRequirements (backup connected protection plan : Bool) : Bool :=
  (backup || connected) && protection && plan

theorem interconnectedSupplySatisfiesSupplyRequirement (backup : Bool) :
    emergencyWaterRequirements backup true true true = true := by
  cases backup <;> rfl

example : emergencyWaterRequirements false true true true = true := rfl
example : emergencyWaterRequirements true false true false = false := rfl

/- 原文
第十七条　在信江饮用水水源二级保护区内除适用本条例第十五条、第十六条的规定外，还禁止下列行为:
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）使用农药；
（四）从事水上餐饮、水上娱乐或者洲滩野炊、露营；
（五）船舶排放含油污水、生活污水，或进行危害性货物过驳作业；
（六）开垦种植蔬菜等农作物；
（七）法律、法规禁止的其他行为。
-/

/- 第二级保护区内第四项列举的活动。二级保护区内禁止从事水上餐饮、水上娱乐或者洲滩野炊、露营。 -/
def secondaryZoneActivityProhibition
    (inZone dining recreation sandbarPicnic sandbarCamping : Prop) : Prop :=
  inZone ∧ (dining ∨ recreation ∨ sandbarPicnic ∨ sandbarCamping)

theorem secondaryZoneListedActivityTriggersProhibition
    {inZone dining recreation sandbarPicnic sandbarCamping : Prop}
    (location : inZone) (activity : dining ∨ recreation ∨ sandbarPicnic ∨ sandbarCamping) :
    secondaryZoneActivityProhibition inZone dining recreation sandbarPicnic sandbarCamping :=
  ⟨location, activity⟩

example : secondaryZoneActivityProhibition True False False True False := by
  exact ⟨trivial, Or.inr (Or.inr (Or.inl trivial))⟩
example : ¬ secondaryZoneActivityProhibition False True False False False := by
  intro prohibited
  exact prohibited.1

end LocalLaw.«江西省».«鹰潭市».«鹰潭市信江饮用水水源保护条例»
