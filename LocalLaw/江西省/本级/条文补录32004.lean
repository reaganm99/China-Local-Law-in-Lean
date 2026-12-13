import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_1e6ac418b375_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_1e6ac418b375_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1e6ac418b375_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1e6ac418b375_1]
example : eligibleReference_1e6ac418b375_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1e6ac418b375_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1e6ac418b375_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1e6ac418b375_1 "法律" (fun _ _ => none) = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第十一条（节选）　法律、行政法规和国家规定
所引规范类别与依据范围
-/
def eligibleReference_1e6ac418b375_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "国家规定"] ∧ result category "列举范围" = some true)
theorem rule_1e6ac418b375_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1e6ac418b375_11 category result = true ↔ category ∈ ["法律", "行政法规", "国家规定"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1e6ac418b375_11]
example : eligibleReference_1e6ac418b375_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1e6ac418b375_11 "国家规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_1e6ac418b375_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1e6ac418b375_11 "法律" (fun _ _ => none) = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第二十七条（节选）　依照有关法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_1e6ac418b375_27 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "依照有关" = some true)
theorem rule_1e6ac418b375_27 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1e6ac418b375_27 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_1e6ac418b375_27]
example : eligibleReference_1e6ac418b375_27 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1e6ac418b375_27 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1e6ac418b375_27 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1e6ac418b375_27 "法律" (fun _ _ => none) = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第三十三条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_1e6ac418b375_33 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_1e6ac418b375_33 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1e6ac418b375_33 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_1e6ac418b375_33]
example : eligibleReference_1e6ac418b375_33 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1e6ac418b375_33 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1e6ac418b375_33 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1e6ac418b375_33 "法律" (fun _ _ => none) = false := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_a2d805f53855_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_a2d805f53855_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a2d805f53855_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a2d805f53855_1]
example : eligibleReference_a2d805f53855_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a2d805f53855_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a2d805f53855_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a2d805f53855_1 "法律" (fun _ _ => none) = false := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第五十二条（节选）　依照相关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_a2d805f53855_52 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照相关" = some true)
theorem rule_a2d805f53855_52 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a2d805f53855_52 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照相关" = some true := by simp [eligibleReference_a2d805f53855_52]
example : eligibleReference_a2d805f53855_52 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a2d805f53855_52 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a2d805f53855_52 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a2d805f53855_52 "法律" (fun _ _ => none) = false := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第五十五条（节选）　依照法律、行政法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_a2d805f53855_55 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "国家有关规定"] ∧ result category "依照" = some true)
theorem rule_a2d805f53855_55 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a2d805f53855_55 category result = true ↔ category ∈ ["法律", "行政法规", "国家有关规定"] ∧ result category "依照" = some true := by simp [eligibleReference_a2d805f53855_55]
example : eligibleReference_a2d805f53855_55 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a2d805f53855_55 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_a2d805f53855_55 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a2d805f53855_55 "法律" (fun _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_313f0374b5f5_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_313f0374b5f5_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_313f0374b5f5_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_313f0374b5f5_1]
example : eligibleReference_313f0374b5f5_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_313f0374b5f5_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_313f0374b5f5_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_313f0374b5f5_1 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
