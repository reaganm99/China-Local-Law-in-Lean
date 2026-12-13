import Std

/- 《沈阳市城市机动车停车条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2019-04-13，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市机动车停车条例»

/- 原文
第十九条　设置道路停车泊位，应当征得公安机关交通管理部门同意，并且应当符合有关标准或者规范，不得擅自设置、损毁、撤除道路停车泊位。
设置道路停车泊位应当符合区域道路停车总量控制要求，与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应。
公安机关交通管理部门应当根据道路交通条件和道路停车需求变化，及时对道路停车泊位进行评估、调整。
-/

/- 道路停车泊位设置。合并核对交通管理部门同意、标准规范和区域适配条件。 -/
def meetsRoadSpaceConditions (consent standards quota supply traffic capacity : Bool) : Bool :=
  consent && standards && quota && supply && traffic && capacity

theorem roadSpaceFailsWithoutConsent (standards quota supply traffic capacity : Bool) :
    meetsRoadSpaceConditions false standards quota supply traffic capacity = false := rfl

example : meetsRoadSpaceConditions true true true true true true = true := rfl
example : meetsRoadSpaceConditions true true false true true true = false := rfl

/- 原文
第三十五条　机动车应当在规定地点停放，临时停放不得妨碍其他车辆、行人通行。
禁止机动车在人行道、非机动车道、盲道、公交站点、消防通道内停放，依照规定施划的道路停车泊位除外。
停车人应当将车辆停放在泊位内，并且遵守停放方向、停放时段等规定；大、中型车辆不得在小型车泊位停放；超高、超宽、超长车辆以及装载易燃、易爆、易污染、有放射性等危险物品的车辆不得使用道路停车泊位停放。
-/

/- 列举地点停车禁令。仅判断第二款列举地点的停车禁令，保留依规施划泊位例外。 -/
def triggersLocationBan (listedLocation dulyMarkedRoadSpace : Bool) : Bool :=
  listedLocation && !dulyMarkedRoadSpace

theorem markedSpaceExceptedFromLocationBan (listedLocation : Bool) :
    triggersLocationBan listedLocation true = false := by
  cases listedLocation <;> rfl

example : triggersLocationBan true false = true := rfl
example : triggersLocationBan true true = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市机动车停车条例»
