import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_c32c259efb03_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_c32c259efb03_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c32c259efb03_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c32c259efb03_1]
example : eligibleReference_c32c259efb03_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c32c259efb03_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c32c259efb03_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c32c259efb03_1 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_e6d1aa177d08_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_e6d1aa177d08_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e6d1aa177d08_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e6d1aa177d08_1]
example : eligibleReference_e6d1aa177d08_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e6d1aa177d08_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e6d1aa177d08_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e6d1aa177d08_1 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第三十条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_e6d1aa177d08_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_e6d1aa177d08_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e6d1aa177d08_30 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_e6d1aa177d08_30]
example : eligibleReference_e6d1aa177d08_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e6d1aa177d08_30 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e6d1aa177d08_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e6d1aa177d08_30 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
