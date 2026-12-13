import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第二十二条（节选）　法律、行政法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_b68416f482f4_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true)
theorem rule_b68416f482f4_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b68416f482f4_22 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_b68416f482f4_22]
example : eligibleReference_b68416f482f4_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_22 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b68416f482f4_22 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第二十三条（节选）　法律、行政法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_b68416f482f4_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true)
theorem rule_b68416f482f4_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b68416f482f4_23 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_b68416f482f4_23]
example : eligibleReference_b68416f482f4_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_23 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b68416f482f4_23 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
