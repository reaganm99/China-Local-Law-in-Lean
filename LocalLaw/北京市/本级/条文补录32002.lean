import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_51829f9577e9_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_51829f9577e9_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_51829f9577e9_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_51829f9577e9_1]
example : eligibleReference_51829f9577e9_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_51829f9577e9_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_51829f9577e9_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_51829f9577e9_1 "法律" (fun _ _ => none) = false := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_51829f9577e9_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_51829f9577e9_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_51829f9577e9_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_51829f9577e9_6]
example : eligibleReference_51829f9577e9_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_51829f9577e9_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_51829f9577e9_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_51829f9577e9_6 "法律" (fun _ _ => none) = false := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第十六条（节选）　根据法律法规以及国家和本市有关规定
所引规范类别与依据范围
-/
def eligibleReference_51829f9577e9_16 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家和本市有关规定"] ∧ result category "根据" = some true)
theorem rule_51829f9577e9_16 (category : String) (result : String → String → Option Bool) :
    eligibleReference_51829f9577e9_16 category result = true ↔ category ∈ ["法律", "法规", "国家和本市有关规定"] ∧ result category "根据" = some true := by simp [eligibleReference_51829f9577e9_16]
example : eligibleReference_51829f9577e9_16 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_51829f9577e9_16 "国家和本市有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_51829f9577e9_16 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_51829f9577e9_16 "法律" (fun _ _ => none) = false := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_c5e5fcb31220_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_c5e5fcb31220_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c5e5fcb31220_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c5e5fcb31220_1]
example : eligibleReference_c5e5fcb31220_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c5e5fcb31220_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c5e5fcb31220_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c5e5fcb31220_1 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
