import Std

/- 《泉州市机动车停车管理条例》
泉州市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市机动车停车管理条例»

/- 原文
第十四条　下列建筑未按照停车泊位配建标准和设计规范配建停车泊位，应当补建：
（一）机场、火车站、码头、客运站、公共交通枢纽站；
（二）医院、学校、公园、影剧院、体育场、博物馆、图书馆、海丝史迹、旅游集散中心、公务办公楼以及服务窗口单位的办公场所；
（三）金融、商场、旅馆、餐饮、娱乐等大中型经营场所。
-/

/- 列举建筑配建不足的补建义务。以列举建筑类别和未按停车泊位配建标准及设计规范配建为条件。 -/
inductive BuildingClass where
  | passengerTransport
  | listedPublicVenueOrOffice
  | mediumOrLargeCommercialVenue
  | other

def mustAddSpaces (building : BuildingClass) (compliant : Bool) : Bool :=
  match building with
  | .passengerTransport | .listedPublicVenueOrOffice | .mediumOrLargeCommercialVenue =>
      !compliant
  | .other => false

theorem listedBuildingsWithNoncompliantParkingMustAddSpaces
    (building : BuildingClass) (listed : building ≠ .other) :
    mustAddSpaces building false = true := by
  cases building <;> simp_all [mustAddSpaces]

example : mustAddSpaces .mediumOrLargeCommercialVenue false = true := by decide
example : mustAddSpaces .passengerTransport true = false := by decide

/- 原文
第十六条　道路红线外与建筑物之间的公共空间、待建土地、空闲厂区、边角空地、未投入使用的道路等场所，可以依法设置临时停车场。道路红线外与建筑物之间的公共空间，由公安机关交通管理部门会同城市管理主管部门组织设置，属于业主共有的，需经物业管理相关法律、法规规定的业主同意。其他临时停车场由城市管理主管部门组织设置。临时停车场设置和监督管理办法由市人民政府制定。
-/

/- 道路红线外与建筑物之间公共空间的临时停车场。该类公共空间由交管部门会同城管部门组织设置，业主共有时还需依法取得业主同意。 -/
def publicSpaceParkingConditions (jointlyOrganized ownersShare lawfulOwnersConsent : Bool) : Bool :=
  jointlyOrganized && (!ownersShare || lawfulOwnersConsent)

theorem sharedPublicSpaceRequiresOwnersConsent (jointlyOrganized : Bool) :
    publicSpaceParkingConditions jointlyOrganized true false = false := by
  simp [publicSpaceParkingConditions]

example : publicSpaceParkingConditions true true true = true := by decide
example : publicSpaceParkingConditions false false false = false := by decide

/- 原文
第三十四条　任何单位和个人不得有下列行为：
损坏停车设备、设施，涂改停车泊位标志、标线；
擅自设置固定或者可移动障碍物，阻碍机动车停放、通行；
在未取得所有权或者专属使用权的停车泊位上设置地桩、地锁；
在停车场内随意丢弃生活垃圾或者其他废弃物；
（五）其他影响停车场正常使用的行为。
-/

/- 停车泊位地桩地锁。第三项适用于设置地桩或地锁且未取得泊位所有权或专属使用权的情况。 -/
def parkingBarrierProhibited (post lock ownership exclusiveUse : Bool) : Bool :=
  (post || lock) && !(ownership || exclusiveUse)

theorem lockWithoutEitherRightIsProhibited (post : Bool) :
    parkingBarrierProhibited post true false false = true := by
  simp [parkingBarrierProhibited]

example : parkingBarrierProhibited true false false false = true := by decide
example : parkingBarrierProhibited false true false true = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市机动车停车管理条例»
