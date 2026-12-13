import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_8d91c0076f87_2 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_8d91c0076f87_2 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8d91c0076f87_2 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8d91c0076f87_2]
example : eligibleReference_8d91c0076f87_2 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8d91c0076f87_2 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8d91c0076f87_2 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8d91c0076f87_2 "法律" (fun _ _ => none) = false := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第十八条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_1cd99d1303c2_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_1cd99d1303c2_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1cd99d1303c2_18 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_1cd99d1303c2_18]
example : eligibleReference_1cd99d1303c2_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1cd99d1303c2_18 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1cd99d1303c2_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1cd99d1303c2_18 "法律" (fun _ _ => none) = false := by decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三十三条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_f0fc8ef0cdff_33 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_f0fc8ef0cdff_33 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f0fc8ef0cdff_33 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_f0fc8ef0cdff_33]
example : eligibleReference_f0fc8ef0cdff_33 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f0fc8ef0cdff_33 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f0fc8ef0cdff_33 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f0fc8ef0cdff_33 "法律" (fun _ _ => none) = false := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_8de74ae6bae2_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_8de74ae6bae2_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8de74ae6bae2_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8de74ae6bae2_1]
example : eligibleReference_8de74ae6bae2_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8de74ae6bae2_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8de74ae6bae2_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8de74ae6bae2_1 "法律" (fun _ _ => none) = false := by decide

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_79487aff9e8d_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_79487aff9e8d_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_79487aff9e8d_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_79487aff9e8d_6]
example : eligibleReference_79487aff9e8d_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_79487aff9e8d_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_79487aff9e8d_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_79487aff9e8d_6 "法律" (fun _ _ => none) = false := by decide

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三十七条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_c9dd69faef50_37 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_c9dd69faef50_37 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c9dd69faef50_37 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c9dd69faef50_37]
example : eligibleReference_c9dd69faef50_37 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c9dd69faef50_37 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c9dd69faef50_37 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c9dd69faef50_37 "法律" (fun _ _ => none) = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_7cfaf9c5b680_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_7cfaf9c5b680_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7cfaf9c5b680_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_7cfaf9c5b680_1]
example : eligibleReference_7cfaf9c5b680_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7cfaf9c5b680_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_7cfaf9c5b680_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7cfaf9c5b680_1 "法律" (fun _ _ => none) = false := by decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十条（节选）　依照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_2ff30bc3e53e_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_2ff30bc3e53e_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2ff30bc3e53e_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_2ff30bc3e53e_10]
example : eligibleReference_2ff30bc3e53e_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2ff30bc3e53e_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2ff30bc3e53e_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2ff30bc3e53e_10 "法律" (fun _ _ => none) = false := by decide

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第二十三条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_56719b7be624_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_56719b7be624_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_56719b7be624_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_56719b7be624_23]
example : eligibleReference_56719b7be624_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_56719b7be624_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_56719b7be624_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_56719b7be624_23 "法律" (fun _ _ => none) = false := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第五十条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_aaf8dcfed04b_50 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_aaf8dcfed04b_50 (category : String) (result : String → String → Option Bool) :
    eligibleReference_aaf8dcfed04b_50 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_aaf8dcfed04b_50]
example : eligibleReference_aaf8dcfed04b_50 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_aaf8dcfed04b_50 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_aaf8dcfed04b_50 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_aaf8dcfed04b_50 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
