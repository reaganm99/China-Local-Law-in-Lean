import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_53433dbe71d5_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_53433dbe71d5_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_53433dbe71d5_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_53433dbe71d5_1]
example : eligibleReference_53433dbe71d5_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_53433dbe71d5_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_53433dbe71d5_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_53433dbe71d5_1 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第二条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_53433dbe71d5_2 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_53433dbe71d5_2 (category : String) (result : String → String → Option Bool) :
    eligibleReference_53433dbe71d5_2 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_53433dbe71d5_2]
example : eligibleReference_53433dbe71d5_2 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_53433dbe71d5_2 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_53433dbe71d5_2 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_53433dbe71d5_2 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_e68acf1bd3be_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_e68acf1bd3be_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e68acf1bd3be_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e68acf1bd3be_1]
example : eligibleReference_e68acf1bd3be_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e68acf1bd3be_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e68acf1bd3be_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e68acf1bd3be_1 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第六十三条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_e68acf1bd3be_63 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_e68acf1bd3be_63 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e68acf1bd3be_63 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_e68acf1bd3be_63]
example : eligibleReference_e68acf1bd3be_63 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e68acf1bd3be_63 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e68acf1bd3be_63 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e68acf1bd3be_63 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_b385f943b587_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_b385f943b587_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b385f943b587_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b385f943b587_1]
example : eligibleReference_b385f943b587_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b385f943b587_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b385f943b587_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b385f943b587_1 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第二十条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b385f943b587_20 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_b385f943b587_20 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b385f943b587_20 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_b385f943b587_20]
example : eligibleReference_b385f943b587_20 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b385f943b587_20 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b385f943b587_20 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b385f943b587_20 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
