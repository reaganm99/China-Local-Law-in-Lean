import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第四条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_e58606bd90ad_4 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_e58606bd90ad_4 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e58606bd90ad_4 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_e58606bd90ad_4]
example : eligibleReference_e58606bd90ad_4 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e58606bd90ad_4 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e58606bd90ad_4 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e58606bd90ad_4 "法律" (fun _ _ => none) = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第二十九条（节选）　遵守有关法律、法规和本条例
所引规范类别与依据范围
-/
def eligibleReference_d16edf810fe1_29 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "本条例"] ∧ result category "遵守有关" = some true)
theorem rule_d16edf810fe1_29 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d16edf810fe1_29 category result = true ↔ category ∈ ["法律", "法规", "本条例"] ∧ result category "遵守有关" = some true := by simp [eligibleReference_d16edf810fe1_29]
example : eligibleReference_d16edf810fe1_29 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d16edf810fe1_29 "本条例" (fun _ _ => some true) = true := by decide
example : eligibleReference_d16edf810fe1_29 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d16edf810fe1_29 "法律" (fun _ _ => none) = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第三十一条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d16edf810fe1_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_d16edf810fe1_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d16edf810fe1_31 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_d16edf810fe1_31]
example : eligibleReference_d16edf810fe1_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d16edf810fe1_31 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d16edf810fe1_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d16edf810fe1_31 "法律" (fun _ _ => none) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_476f89d34f92_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_476f89d34f92_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_476f89d34f92_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_476f89d34f92_1]
example : eligibleReference_476f89d34f92_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_476f89d34f92_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_476f89d34f92_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_476f89d34f92_1 "法律" (fun _ _ => none) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第二十三条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_476f89d34f92_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_476f89d34f92_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_476f89d34f92_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_476f89d34f92_23]
example : eligibleReference_476f89d34f92_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_476f89d34f92_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_476f89d34f92_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_476f89d34f92_23 "法律" (fun _ _ => none) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第五十三条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_476f89d34f92_53 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_476f89d34f92_53 (category : String) (result : String → String → Option Bool) :
    eligibleReference_476f89d34f92_53 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_476f89d34f92_53]
example : eligibleReference_476f89d34f92_53 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_476f89d34f92_53 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_476f89d34f92_53 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_476f89d34f92_53 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
