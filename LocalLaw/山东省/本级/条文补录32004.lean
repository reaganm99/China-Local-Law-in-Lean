import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_09fa367ed826_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_09fa367ed826_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_09fa367ed826_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_09fa367ed826_1]
example : eligibleReference_09fa367ed826_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_09fa367ed826_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_09fa367ed826_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_09fa367ed826_1 "法律" (fun _ _ => none) = false := by decide

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第十八条（节选）　执行有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_259f87002f4f_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "执行有关" = some true)
theorem rule_259f87002f4f_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_259f87002f4f_18 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "执行有关" = some true := by simp [eligibleReference_259f87002f4f_18]
example : eligibleReference_259f87002f4f_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_259f87002f4f_18 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_259f87002f4f_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_259f87002f4f_18 "法律" (fun _ _ => none) = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ff7f1656ee46_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ff7f1656ee46_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ff7f1656ee46_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ff7f1656ee46_1]
example : eligibleReference_ff7f1656ee46_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ff7f1656ee46_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ff7f1656ee46_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ff7f1656ee46_1 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
