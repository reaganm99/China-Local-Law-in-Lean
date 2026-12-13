import Std

/- 《内蒙古自治区义务植树条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2009-11-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区义务植树条例»

/- 原文
第十一条　适龄公民每人每年应当义务植树三至五棵，或者义务完成相当于一至二个劳动日的与义务植树相关的活动。
铁路、公路、水利等部门除完成国家法律、法规规定的植树造林生产任务外，还应当承担旗县级以上人民政府绿化委员会办公室下达的义务植树任务。
-/

/- 适龄公民年度义务的数量标准。植树三至五棵或者参加相当于一至二个劳动日的相关活动 -/
def AnnualQuota (trees days : Nat) : Prop :=
  (3 ≤ trees ∧ trees ≤ 5) ∨ (1 ≤ days ∧ days ≤ 2)

theorem plantingRangeSuffices {trees days : Nat} (lower : 3 ≤ trees)
    (upper : trees ≤ 5) : AnnualQuota trees days := Or.inl ⟨lower, upper⟩

example : AnnualQuota 2 1 := by unfold AnnualQuota; decide
example : ¬ AnnualQuota 6 3 := by unfold AnnualQuota; decide

/- 原文
第十五条　义务植树的组织实施单位应当因地制宜，科学组织植树。旗县级人民政府绿化委员会办公室对参加义务植树的单位和个人进行技术指导。
参加义务植树的单位和个人，应当严格按照造林技术规程栽植树木，确保造林成活率。成活率未达到造林技术规程要求的，由承担义务植树任务的单位和个人进行补植。
-/

/- 参加义务植树的单位和个人。成活率未达到造林技术规程要求时负责补植 -/
def ReplantingRequired (assigned : Bool) (survival standard : Nat) : Prop :=
  assigned = true ∧ survival < standard

theorem shortfallRequiresReplanting {survival standard : Nat}
    (shortfall : survival < standard) : ReplantingRequired true survival standard :=
  ⟨rfl, shortfall⟩

example : ReplantingRequired true 79 80 := by unfold ReplantingRequired; decide
example : ¬ ReplantingRequired true 80 80 := by unfold ReplantingRequired; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区义务植树条例»
