import Std

/- 《河北省城乡规划条例》
河北省人民代表大会常务委员会 · 索引公布日 2016-05-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
-/

namespace LocalLaw.«河北省».«本级».«河北省城乡规划条例»

/- 原文
第二十八条　城乡规划组织编制机关应当及时公布经依法批准的城乡规划。但是，法律、行政法规规定不得公开的内容除外。
城乡规划组织编制机关可以采用设置展馆或者通过网站、报刊等媒体宣传和公示依法批准的城乡规划。
-/

/- 依法批准规划的公布范围。组织编制机关应及时公布依法批准的规划，但法律或行政法规禁止公开的内容除外。 -/
def planPublicationRequired (approved statuteBars regulationBars : Bool) : Bool :=
  approved && !(statuteBars || regulationBars)

theorem approvedPlanWithholdIfBarred (statuteBars regulationBars : Bool)
    (barred : statuteBars = true ∨ regulationBars = true) :
    planPublicationRequired true statuteBars regulationBars = false := by
  rcases barred with h | h
  · simp [planPublicationRequired, h]
  · simp [planPublicationRequired, h]

example : planPublicationRequired true false false = true := by decide
example : planPublicationRequired true false true = false := by decide
example : planPublicationRequired false false false = false := by decide

/- 原文
第六十五条　乡规划、村庄规划有下列情形之一的，组织编制机关应当组织修改：
```{=html}
<!-- --
```
1.  上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
2.  行政区划调整确实需要修改规划的；
（三）其他法律、行政法规规定确实需要修改的。
修改乡规划、村庄规划，组织编制机关应当组织论证，依照本条例规定的审批程序报批。
-/

/- 乡规划或村庄规划的修改事由。上级城乡规划变更且提出修改要求、行政区划调整确需修改、或者其他法定事由确需修改，均触发组织修改义务。 -/
def townshipOrVillageRevision (superiorChanged superiorRequested
    boundaryAdjustmentRequires otherLegalGroundRequires : Bool) : Bool :=
  (superiorChanged && superiorRequested) ||
    boundaryAdjustmentRequires || otherLegalGroundRequires

theorem superiorChangeAloneDoesNotTrigger :
    townshipOrVillageRevision true false false false = false := by decide

example : townshipOrVillageRevision true true false false = true := by decide
example : townshipOrVillageRevision false true false false = false := by decide
example : townshipOrVillageRevision false false true false = true := by decide

end LocalLaw.«河北省».«本级».«河北省城乡规划条例»
