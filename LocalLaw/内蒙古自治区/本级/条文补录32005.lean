import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_12c85ed2d521_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_12c85ed2d521_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_12c85ed2d521_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_12c85ed2d521_1]
example : eligibleReference_12c85ed2d521_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_12c85ed2d521_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_12c85ed2d521_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_12c85ed2d521_1 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_1ea174deb3c7_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_1ea174deb3c7_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1ea174deb3c7_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1ea174deb3c7_1]
example : eligibleReference_1ea174deb3c7_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1ea174deb3c7_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1ea174deb3c7_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1ea174deb3c7_1 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第三十七条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_1ea174deb3c7_37 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_1ea174deb3c7_37 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1ea174deb3c7_37 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1ea174deb3c7_37]
example : eligibleReference_1ea174deb3c7_37 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1ea174deb3c7_37 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1ea174deb3c7_37 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1ea174deb3c7_37 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_54f2369f4c56_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_54f2369f4c56_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_54f2369f4c56_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_54f2369f4c56_1]
example : eligibleReference_54f2369f4c56_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f2369f4c56_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f2369f4c56_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_54f2369f4c56_1 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第十六条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_54f2369f4c56_16 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_54f2369f4c56_16 (category : String) (result : String → String → Option Bool) :
    eligibleReference_54f2369f4c56_16 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_54f2369f4c56_16]
example : eligibleReference_54f2369f4c56_16 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f2369f4c56_16 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f2369f4c56_16 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_54f2369f4c56_16 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第十八条（节选）　依照法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_54f2369f4c56_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "依照" = some true)
theorem rule_54f2369f4c56_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_54f2369f4c56_18 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "依照" = some true := by simp [eligibleReference_54f2369f4c56_18]
example : eligibleReference_54f2369f4c56_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f2369f4c56_18 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f2369f4c56_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_54f2369f4c56_18 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第三十条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_54f2369f4c56_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_54f2369f4c56_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_54f2369f4c56_30 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_54f2369f4c56_30]
example : eligibleReference_54f2369f4c56_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f2369f4c56_30 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f2369f4c56_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_54f2369f4c56_30 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
