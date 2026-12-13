import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十二条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_908c937e56f6_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_908c937e56f6_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_908c937e56f6_22 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_908c937e56f6_22]
example : eligibleReference_908c937e56f6_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_908c937e56f6_22 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_908c937e56f6_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_908c937e56f6_22 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第十五条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_9254a041d75b_15 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_9254a041d75b_15 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9254a041d75b_15 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_9254a041d75b_15]
example : eligibleReference_9254a041d75b_15 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9254a041d75b_15 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9254a041d75b_15 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9254a041d75b_15 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_52971fd3a364_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_52971fd3a364_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_52971fd3a364_12 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_52971fd3a364_12]
example : eligibleReference_52971fd3a364_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_52971fd3a364_12 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_52971fd3a364_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_52971fd3a364_12 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十七条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_60cad60d0f0b_27 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_60cad60d0f0b_27 (category : String) (result : String → String → Option Bool) :
    eligibleReference_60cad60d0f0b_27 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_60cad60d0f0b_27]
example : eligibleReference_60cad60d0f0b_27 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_60cad60d0f0b_27 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_60cad60d0f0b_27 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_60cad60d0f0b_27 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第四十六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ae19cd47572f_46 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ae19cd47572f_46 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ae19cd47572f_46 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ae19cd47572f_46]
example : eligibleReference_ae19cd47572f_46 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ae19cd47572f_46 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ae19cd47572f_46 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ae19cd47572f_46 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第五十四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_54f0da2e9810_54 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_54f0da2e9810_54 (category : String) (result : String → String → Option Bool) :
    eligibleReference_54f0da2e9810_54 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_54f0da2e9810_54]
example : eligibleReference_54f0da2e9810_54 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f0da2e9810_54 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_54f0da2e9810_54 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_54f0da2e9810_54 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第六条（节选）　法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_368ae3638870_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_368ae3638870_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_368ae3638870_6 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_368ae3638870_6]
example : eligibleReference_368ae3638870_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_368ae3638870_6 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_368ae3638870_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_368ae3638870_6 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第十九条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_8874c67ea657_19 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_8874c67ea657_19 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8874c67ea657_19 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8874c67ea657_19]
example : eligibleReference_8874c67ea657_19 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8874c67ea657_19 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8874c67ea657_19 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8874c67ea657_19 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_0a37f9b61e1a_4 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0a37f9b61e1a_4 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0a37f9b61e1a_4 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0a37f9b61e1a_4]
example : eligibleReference_0a37f9b61e1a_4 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0a37f9b61e1a_4 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0a37f9b61e1a_4 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0a37f9b61e1a_4 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十八条（节选）　法律、法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_8c7969bfd8c5_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "列举范围" = some true)
theorem rule_8c7969bfd8c5_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8c7969bfd8c5_18 category result = true ↔ category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8c7969bfd8c5_18]
example : eligibleReference_8c7969bfd8c5_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8c7969bfd8c5_18 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_8c7969bfd8c5_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8c7969bfd8c5_18 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第三十条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_8c7969bfd8c5_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_8c7969bfd8c5_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8c7969bfd8c5_30 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8c7969bfd8c5_30]
example : eligibleReference_8c7969bfd8c5_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8c7969bfd8c5_30 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8c7969bfd8c5_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8c7969bfd8c5_30 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第十七条（节选）　法律、行政法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_1c112990b7c6_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true)
theorem rule_1c112990b7c6_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1c112990b7c6_17 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_1c112990b7c6_17]
example : eligibleReference_1c112990b7c6_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1c112990b7c6_17 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1c112990b7c6_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1c112990b7c6_17 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三十五条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_f8c3d578aea2_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_f8c3d578aea2_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f8c3d578aea2_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_f8c3d578aea2_35]
example : eligibleReference_f8c3d578aea2_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f8c3d578aea2_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f8c3d578aea2_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f8c3d578aea2_35 "法律" (fun _ _ => none) = false := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第十五条（节选）　法律、法规和国家规定
所引规范类别与依据范围
-/
def eligibleReference_c1d8ab18291e_15 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家规定"] ∧ result category "列举范围" = some true)
theorem rule_c1d8ab18291e_15 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c1d8ab18291e_15 category result = true ↔ category ∈ ["法律", "法规", "国家规定"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c1d8ab18291e_15]
example : eligibleReference_c1d8ab18291e_15 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c1d8ab18291e_15 "国家规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_c1d8ab18291e_15 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c1d8ab18291e_15 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
