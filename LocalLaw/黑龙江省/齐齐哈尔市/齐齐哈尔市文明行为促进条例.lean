import Std

/- 《齐齐哈尔市文明行为促进条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2024-04-26，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市文明行为促进条例»

/- 原文
第十三条　市、县（市）区人民政府及有关部门应当科学规划，合理布局，建设完善与文明行为促进有关的设施。
公共交通工具和车站、机场、客运码头、医疗机构、大型商场、旅游景区、公园等公共场所应当设置便民设施、无障碍设施。
鼓励有条件的单位设立公益服务点，向社会免费开放厕所等设施，为有需要的人员提供便利服务。
-/

/- 公共交通工具与公共场所的设施。选取本条所列公共交通工具与公共场所的设施要求，应当设置便民设施和无障碍设施。 -/
def publicFacilitiesComply (coveredVenue convenienceFacilities accessibilityFacilities : Bool) : Bool :=
  !coveredVenue || (convenienceFacilities && accessibilityFacilities)

theorem convenienceFacilitiesDoNotReplaceAccessibility (accessibilityFacilities : Bool) :
    publicFacilitiesComply true true accessibilityFacilities = accessibilityFacilities := by
  cases accessibilityFacilities <;> decide

example : publicFacilitiesComply true true true = true := by decide
example : publicFacilitiesComply true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市文明行为促进条例»
