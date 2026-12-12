import Std

/- 《南通市机动车停车条例》
南通市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
-/

namespace LocalLaw.«江苏省».«南通市».«南通市机动车停车条例»

/- 原文
第十七条　政府投资建设的公共停车场的建设经费，应当按照停车场专项规划和年度建设计划，列入本级财政预算。
单独新建公共停车场的，在不改变用地性质、不减少停车泊位的前提下，可以按照规定比例合理配建洗车店、便利店等便民设施。
推行林荫停车场建设。采用地面停车形式的停车场，除管理用房、停车辅助设施、停车位及通道外的场地应当实施绿化，停车位应当采用绿化渗水铺装。
-/

/- 第二款单独新建公共停车场配建便民设施。按照规定比例合理配建时，还须维持用地性质且不减少泊位。 -/
def mayAddParkingAmenities (standaloneNewPublicLot zoningUnchanged spacesPreserved ratioMet : Bool) : Bool :=
  standaloneNewPublicLot && zoningUnchanged && spacesPreserved && ratioMet

theorem amenitiesDisallowedWhenSpacesReduced (ratioMet : Bool) :
    mayAddParkingAmenities true true false ratioMet = false := rfl

example : mayAddParkingAmenities true true true true = true := rfl
example : mayAddParkingAmenities true false true true = false := rfl

/- 原文
第四十二条　实行政府定价、政府指导价的停车场应当按照规定设置免费停放时间并向社会公示，机械式立体停车设备除外。
-/

/- 停车场免费停放时间及公示。政府定价或政府指导价的停车场须设置并公示免费停放时间，机械式立体停车设备除外。 -/
def freeTimeAndDisclosureRequired (governmentFixed governmentGuided mechanical : Bool) : Bool :=
  (governmentFixed || governmentGuided) && !mechanical

theorem mechanicalParkingExemptFromFreeTime (governmentFixed governmentGuided : Bool) :
    freeTimeAndDisclosureRequired governmentFixed governmentGuided true = false := by
  cases governmentFixed <;> cases governmentGuided <;> rfl

example : freeTimeAndDisclosureRequired false true false = true := rfl
example : freeTimeAndDisclosureRequired false false false = false := rfl

end LocalLaw.«江苏省».«南通市».«南通市机动车停车条例»
