import Std

/- 《石家庄市再生资源回收利用管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-06-03，施行日 2025-06-28
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市再生资源回收利用管理条例»

/- 原文
第二条　本条例所称再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物。
再生资源包括废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料、废轻化工材料、废玻璃等。
-/

/- 再生资源定义。废弃物须产生于社会生产或生活消费，已丧失全部或部分原有使用价值，并能经回收加工恢复使用价值 -/
def isRenewableResource
    (discarded fromProduction fromConsumption lostUse recoverableUse : Bool) : Bool :=
  discarded && (fromProduction || fromConsumption) && lostUse && recoverableUse

theorem unrecoverableWasteIsExcluded
    (discarded fromProduction fromConsumption lostUse : Bool) :
    isRenewableResource discarded fromProduction fromConsumption lostUse false = false := by
  simp [isRenewableResource]

example : isRenewableResource true false true true true = true := rfl
example : isRenewableResource true true false false true = false := rfl

/- 原文
第十四条　再生资源的拆解、剪切、破碎、清洗等专业化和规模化初加工活动应当在分拣中心进行。
-/

/- 分拣中心场所要求。再生资源的专业化且规模化初加工应在分拣中心进行 -/
def meetsSortingCenterRule
    (resourcePreprocessing professional largeScale atSortingCenter : Bool) : Bool :=
  !(resourcePreprocessing && professional && largeScale) || atSortingCenter

theorem coveredProcessingOutsideFails :
    meetsSortingCenterRule true true true false = false := rfl

example : meetsSortingCenterRule true true true true = true := rfl
example : meetsSortingCenterRule true true false false = true := rfl

end LocalLaw.«河北省».«石家庄市».«石家庄市再生资源回收利用管理条例»
