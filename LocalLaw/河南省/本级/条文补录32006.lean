import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_0534e4eb8b9b_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_0534e4eb8b9b_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0534e4eb8b9b_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0534e4eb8b9b_1]
example : eligibleReference_0534e4eb8b9b_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0534e4eb8b9b_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0534e4eb8b9b_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0534e4eb8b9b_1 "法律" (fun _ _ => none) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_01a0511e2fc0_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_01a0511e2fc0_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_01a0511e2fc0_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_01a0511e2fc0_1]
example : eligibleReference_01a0511e2fc0_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_01a0511e2fc0_1 "法律" (fun _ _ => none) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第七条（节选）　遵守法律、法规
所引规范类别与依据范围
-/
def eligibleReference_01a0511e2fc0_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "遵守" = some true)
theorem rule_01a0511e2fc0_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_01a0511e2fc0_7 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "遵守" = some true := by simp [eligibleReference_01a0511e2fc0_7]
example : eligibleReference_01a0511e2fc0_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_7 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_01a0511e2fc0_7 "法律" (fun _ _ => none) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第二十六条（节选）　违反法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_01a0511e2fc0_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "违反" = some true)
theorem rule_01a0511e2fc0_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_01a0511e2fc0_26 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "违反" = some true := by simp [eligibleReference_01a0511e2fc0_26]
example : eligibleReference_01a0511e2fc0_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_26 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_01a0511e2fc0_26 "法律" (fun _ _ => none) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第二十八条（节选）　遵守法律法规
所引规范类别与依据范围
-/
def eligibleReference_01a0511e2fc0_28 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "遵守" = some true)
theorem rule_01a0511e2fc0_28 (category : String) (result : String → String → Option Bool) :
    eligibleReference_01a0511e2fc0_28 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "遵守" = some true := by simp [eligibleReference_01a0511e2fc0_28]
example : eligibleReference_01a0511e2fc0_28 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_28 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_28 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_01a0511e2fc0_28 "法律" (fun _ _ => none) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十条（节选）　符合法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_01a0511e2fc0_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "符合" = some true)
theorem rule_01a0511e2fc0_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_01a0511e2fc0_30 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "符合" = some true := by simp [eligibleReference_01a0511e2fc0_30]
example : eligibleReference_01a0511e2fc0_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_30 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_01a0511e2fc0_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_01a0511e2fc0_30 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
