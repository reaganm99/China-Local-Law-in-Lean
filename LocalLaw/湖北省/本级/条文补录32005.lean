import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_bed2130fce79_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_bed2130fce79_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_bed2130fce79_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_bed2130fce79_1]
example : eligibleReference_bed2130fce79_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_bed2130fce79_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_bed2130fce79_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_bed2130fce79_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第七条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_bed2130fce79_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_bed2130fce79_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_bed2130fce79_7 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_bed2130fce79_7]
example : eligibleReference_bed2130fce79_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_bed2130fce79_7 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_bed2130fce79_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_bed2130fce79_7 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十四条（节选）　按照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_bed2130fce79_14 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true)
theorem rule_bed2130fce79_14 (category : String) (result : String → String → Option Bool) :
    eligibleReference_bed2130fce79_14 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true := by simp [eligibleReference_bed2130fce79_14]
example : eligibleReference_bed2130fce79_14 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_bed2130fce79_14 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_bed2130fce79_14 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_bed2130fce79_14 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_767fbe7d3fb1_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_767fbe7d3fb1_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_767fbe7d3fb1_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_767fbe7d3fb1_1]
example : eligibleReference_767fbe7d3fb1_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_767fbe7d3fb1_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_767fbe7d3fb1_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_767fbe7d3fb1_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_34a2ba448c9c_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_34a2ba448c9c_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_34a2ba448c9c_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_34a2ba448c9c_1]
example : eligibleReference_34a2ba448c9c_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_34a2ba448c9c_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_34a2ba448c9c_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_34a2ba448c9c_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_0a42eeb04ecb_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0a42eeb04ecb_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0a42eeb04ecb_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0a42eeb04ecb_1]
example : eligibleReference_0a42eeb04ecb_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0a42eeb04ecb_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0a42eeb04ecb_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0a42eeb04ecb_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第三条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_0a42eeb04ecb_3 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_0a42eeb04ecb_3 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0a42eeb04ecb_3 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_0a42eeb04ecb_3]
example : eligibleReference_0a42eeb04ecb_3 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0a42eeb04ecb_3 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0a42eeb04ecb_3 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0a42eeb04ecb_3 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
