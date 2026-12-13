import Std

/- 《龙岩市长汀历史文化名城保护条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2020-09-29，施行日 2020-11-28
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市长汀历史文化名城保护条例»

/- 原文
第二十五条　保护长汀历史文化名城现有的古城墙格局。建设古城墙风貌保护带，在保护范围内建筑高度不得超过城墙高度，并在体量与功能上和城墙相协调。
-/

/- 古城墙风貌保护范围内的建筑。建筑高度不得超过城墙高度，体量与功能均应协调。 -/
def compliesWithWallDesign (buildingHeight wallHeight : Nat)
    (scaleCompatible functionCompatible : Bool) : Prop :=
  buildingHeight ≤ wallHeight ∧ scaleCompatible = true ∧ functionCompatible = true

theorem equal_height_permitted_with_compatible_design (height : Nat) :
    compliesWithWallDesign height height true true :=
  ⟨Nat.le_refl height, rfl, rfl⟩

example : compliesWithWallDesign 7 7 true true :=
  equal_height_permitted_with_compatible_design 7
example : ¬ compliesWithWallDesign 8 7 true true := by
  unfold compliesWithWallDesign
  decide

/- 原文
第三十二条　历史城区范围内建筑物、构筑物、道路、管线、照明和其他设施，需要修缮、改建、新建的，建设单位或者个人应当根据保护规划，向县人民政府自然资源主管部门提交实施方案，由县人民政府自然资源主管部门会同名城保护管理机构、住房和城乡建设、文化和旅游（文物）、城市管理等主管部门和所在乡（镇）人民政府组织联评联审。
-/

/- 历史城区设施修缮、改建和新建。历史城区设施的修缮、改建或新建触发向县自然资源主管部门提交实施方案的义务。 -/
def mustSubmitPlan (historicArea repair alter build : Bool) : Bool :=
  historicArea && (repair || alter || build)

theorem alteration_requires_plan_submission (repair build : Bool) :
    mustSubmitPlan true repair true build = true := by
  cases repair <;> cases build <;> decide

example : mustSubmitPlan true false true false = true := by decide
example : mustSubmitPlan false true true true = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市长汀历史文化名城保护条例»
