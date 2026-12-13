import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第十五条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_aa4864d0c08a_15 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_aa4864d0c08a_15 (category : String) (result : String → String → Option Bool) :
    eligibleReference_aa4864d0c08a_15 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_aa4864d0c08a_15]
example : eligibleReference_aa4864d0c08a_15 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa4864d0c08a_15 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa4864d0c08a_15 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_aa4864d0c08a_15 "法律" (fun _ _ => none) = false := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第十七条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_aa4864d0c08a_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_aa4864d0c08a_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_aa4864d0c08a_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_aa4864d0c08a_17]
example : eligibleReference_aa4864d0c08a_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa4864d0c08a_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa4864d0c08a_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_aa4864d0c08a_17 "法律" (fun _ _ => none) = false := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第十八条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_aa4864d0c08a_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_aa4864d0c08a_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_aa4864d0c08a_18 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_aa4864d0c08a_18]
example : eligibleReference_aa4864d0c08a_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa4864d0c08a_18 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa4864d0c08a_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_aa4864d0c08a_18 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
