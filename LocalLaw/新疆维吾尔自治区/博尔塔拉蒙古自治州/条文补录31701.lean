import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_eb6ce32262eb_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_eb6ce32262eb_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_eb6ce32262eb_30 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_eb6ce32262eb_30]
example : eligibleReference_eb6ce32262eb_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_eb6ce32262eb_30 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_eb6ce32262eb_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_eb6ce32262eb_30 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
