import Std

/- 《无锡市建筑垃圾管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市建筑垃圾管理条例»

/- 原文
第十二条　禁止在下列区域建设建筑垃圾填埋场所：
（一）自然保护区；
（二）饮用水水源保护区；
（三）永久基本农田保护区；
（四）河流、湖泊、水库保护范围；
（五）法律、法规规定的其他禁止建设的区域。
-/

/- 建筑垃圾填埋场所选址。拟建场所位于任一列举保护区、保护范围或其他法定禁建区域，即触发本条禁建规则。 -/
def landfillSiteProhibited (natureReserve waterSource farmland riverLakeReservoir otherProhibited : Bool) : Bool :=
  natureReserve || waterSource || farmland || riverLakeReservoir || otherProhibited

theorem drinkingWaterAreaProhibitsLandfill (natureReserve farmland riverLakeReservoir otherProhibited : Bool) :
    landfillSiteProhibited natureReserve true farmland riverLakeReservoir otherProhibited = true := by
  cases natureReserve <;> rfl

example : landfillSiteProhibited false true false false false = true := rfl
example : landfillSiteProhibited false false false false false = false := rfl

/- 原文
第十六条　工程施工单位应当加强施工现场管理，落实下列建筑垃圾污染环境防治措施：
（一）分类收集、贮存建筑垃圾，不得混入生活垃圾或者其他固体废弃物；
（二）对临时贮存的建筑垃圾采取覆盖、压实等防尘措施；
（三）按照规定设置视频监控、计量称重等设备；
（四）记录建筑垃圾的产生量与种类、贮存地点、清运时间、运输单位、清运量、终端去向等情况；
（五）法律、法规规定的其他措施。
-/

/- 施工现场分类收贮与临时贮存防尘。分类收集、贮存不得混入生活垃圾或其他固体废弃物，临时贮存还须采取防尘措施。仅模型化第一项和第二项。 -/
def sortingAndDustControlMet (sortedCollectionAndStorage mixedHousehold mixedOtherSolid temporary dustControl : Bool) : Bool :=
  sortedCollectionAndStorage && !mixedHousehold && !mixedOtherSolid && (!temporary || dustControl)

theorem temporaryStorageWithoutDustControlFails (sortedCollectionAndStorage mixedHousehold mixedOtherSolid : Bool) :
    sortingAndDustControlMet sortedCollectionAndStorage mixedHousehold mixedOtherSolid true false = false := by
  cases sortedCollectionAndStorage <;> cases mixedHousehold <;> cases mixedOtherSolid <;> rfl

example : sortingAndDustControlMet true false false true true = true := rfl
example : sortingAndDustControlMet true true false true true = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市建筑垃圾管理条例»
