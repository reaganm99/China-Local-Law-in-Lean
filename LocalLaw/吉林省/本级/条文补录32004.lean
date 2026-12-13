import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第一条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_d11e8bc92dbf_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d11e8bc92dbf_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d11e8bc92dbf_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d11e8bc92dbf_1]
example : eligibleReference_d11e8bc92dbf_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d11e8bc92dbf_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d11e8bc92dbf_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d11e8bc92dbf_1 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d7341324dec9_36 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d7341324dec9_36 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d7341324dec9_36 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d7341324dec9_36]
example : eligibleReference_d7341324dec9_36 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d7341324dec9_36 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d7341324dec9_36 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d7341324dec9_36 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十七条（节选）　执行有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d7341324dec9_37 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "执行有关" = some true)
theorem rule_d7341324dec9_37 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d7341324dec9_37 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "执行有关" = some true := by simp [eligibleReference_d7341324dec9_37]
example : eligibleReference_d7341324dec9_37 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d7341324dec9_37 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d7341324dec9_37 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d7341324dec9_37 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_78b7ebe0ec96_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_78b7ebe0ec96_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_78b7ebe0ec96_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_78b7ebe0ec96_1]
example : eligibleReference_78b7ebe0ec96_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_78b7ebe0ec96_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_78b7ebe0ec96_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_78b7ebe0ec96_1 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
