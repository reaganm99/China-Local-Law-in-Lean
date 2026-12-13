import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第八条（节选）　法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_4568229a5cfb_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_4568229a5cfb_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4568229a5cfb_8 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_4568229a5cfb_8]
example : eligibleReference_4568229a5cfb_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4568229a5cfb_8 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_4568229a5cfb_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4568229a5cfb_8 "法律" (fun _ _ => none) = false := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第十九条（节选）　法律、行政法规和国家有关规定禁止
针对授权或禁止的依据核验
-/
def eligibleReference_0ee12b4ac75d_19 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "国家有关规定"] ∧ result category "禁止" = some true)
theorem rule_0ee12b4ac75d_19 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0ee12b4ac75d_19 category result = true ↔ category ∈ ["法律", "行政法规", "国家有关规定"] ∧ result category "禁止" = some true := by simp [eligibleReference_0ee12b4ac75d_19]
example : eligibleReference_0ee12b4ac75d_19 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0ee12b4ac75d_19 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_0ee12b4ac75d_19 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0ee12b4ac75d_19 "法律" (fun _ _ => none) = false := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三十一条（节选）　依照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_f1aa2e44d4e4_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_f1aa2e44d4e4_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f1aa2e44d4e4_31 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_f1aa2e44d4e4_31]
example : eligibleReference_f1aa2e44d4e4_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f1aa2e44d4e4_31 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f1aa2e44d4e4_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f1aa2e44d4e4_31 "法律" (fun _ _ => none) = false := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第二十三条（节选）　依照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_25adf47f94ad_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_25adf47f94ad_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_25adf47f94ad_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_25adf47f94ad_23]
example : eligibleReference_25adf47f94ad_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_25adf47f94ad_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_25adf47f94ad_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_25adf47f94ad_23 "法律" (fun _ _ => none) = false := by decide

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第二十二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_f44f060c38a5_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_f44f060c38a5_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f44f060c38a5_22 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f44f060c38a5_22]
example : eligibleReference_f44f060c38a5_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f44f060c38a5_22 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f44f060c38a5_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f44f060c38a5_22 "法律" (fun _ _ => none) = false := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第二十九条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_4f44749c8740_29 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_4f44749c8740_29 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4f44749c8740_29 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_4f44749c8740_29]
example : eligibleReference_4f44749c8740_29 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4f44749c8740_29 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_4f44749c8740_29 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4f44749c8740_29 "法律" (fun _ _ => none) = false := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第四条（节选）　遵守法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_e5fa8420741b_4 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "遵守" = some true)
theorem rule_e5fa8420741b_4 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e5fa8420741b_4 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "遵守" = some true := by simp [eligibleReference_e5fa8420741b_4]
example : eligibleReference_e5fa8420741b_4 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e5fa8420741b_4 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_e5fa8420741b_4 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e5fa8420741b_4 "法律" (fun _ _ => none) = false := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第五条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_264d51e8f2ad_5 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_264d51e8f2ad_5 (category : String) (result : String → String → Option Bool) :
    eligibleReference_264d51e8f2ad_5 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_264d51e8f2ad_5]
example : eligibleReference_264d51e8f2ad_5 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_264d51e8f2ad_5 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_264d51e8f2ad_5 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_264d51e8f2ad_5 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
