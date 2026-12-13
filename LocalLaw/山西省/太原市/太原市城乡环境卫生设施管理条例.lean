import Std

/- 《太原市城乡环境卫生设施管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2020-04-02，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
-/

namespace LocalLaw.«山西省».«太原市».«太原市城乡环境卫生设施管理条例»

/- 原文
第十二条　城乡环境卫生收集设施应当满足生活垃圾的分类收集要求，生活垃圾分类收集方式应当与分类处置方式相适应。
城乡环境卫生收集设施位置应当相对固定，方便居民生活。
-/

/- 城乡环境卫生收集设施。分开核验分类收集要求、收集与处置方式的相适性、位置相对固定及居民便利四项条件 -/
def collectionRequirements (supportsSorting compatibleMethods stableSite convenientForResidents : Bool) : Bool :=
  supportsSorting && compatibleMethods && stableSite && convenientForResidents

theorem collectionFailsIfMethodsMismatch (supportsSorting stableSite convenientForResidents : Bool) :
    collectionRequirements supportsSorting false stableSite convenientForResidents = false := by
  cases supportsSorting <;> rfl

example : collectionRequirements true true true true = true := rfl
example : collectionRequirements true true true false = false := rfl

/- 原文
第十三条　城乡环境卫生转运设施应当布局在交通运输方便的场所，满足收集、分类、转运作业要求。
-/

/- 城乡环境卫生转运设施。交通便利性与收集、分类、转运三类作业能力须同时满足 -/
def transferRequirements (transportConvenient supportsCollection supportsSorting supportsTransfer : Bool) : Bool :=
  transportConvenient && supportsCollection && supportsSorting && supportsTransfer

theorem transferFailsWithoutSorting (supportsTransfer : Bool) :
    transferRequirements true true false supportsTransfer = false := rfl

example : transferRequirements true true true true = true := rfl
example : transferRequirements false true true true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市城乡环境卫生设施管理条例»
