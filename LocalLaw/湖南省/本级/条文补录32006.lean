import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_e41c11b29d9b_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_e41c11b29d9b_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e41c11b29d9b_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e41c11b29d9b_1]
example : eligibleReference_e41c11b29d9b_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e41c11b29d9b_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e41c11b29d9b_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e41c11b29d9b_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第四十条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_e41c11b29d9b_40 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_e41c11b29d9b_40 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e41c11b29d9b_40 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e41c11b29d9b_40]
example : eligibleReference_e41c11b29d9b_40 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e41c11b29d9b_40 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e41c11b29d9b_40 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e41c11b29d9b_40 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第四十一条（节选）　根据有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_e41c11b29d9b_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "根据有关" = some true)
theorem rule_e41c11b29d9b_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e41c11b29d9b_41 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "根据有关" = some true := by simp [eligibleReference_e41c11b29d9b_41]
example : eligibleReference_e41c11b29d9b_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e41c11b29d9b_41 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e41c11b29d9b_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e41c11b29d9b_41 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_99c123dc9228_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_99c123dc9228_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_99c123dc9228_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_99c123dc9228_1]
example : eligibleReference_99c123dc9228_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_99c123dc9228_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_99c123dc9228_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_99c123dc9228_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十二条（节选）　依照法律、行政法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_99c123dc9228_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "国家有关规定"] ∧ result category "依照" = some true)
theorem rule_99c123dc9228_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_99c123dc9228_12 category result = true ↔ category ∈ ["法律", "行政法规", "国家有关规定"] ∧ result category "依照" = some true := by simp [eligibleReference_99c123dc9228_12]
example : eligibleReference_99c123dc9228_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_99c123dc9228_12 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_99c123dc9228_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_99c123dc9228_12 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_22c157c3bc7f_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_22c157c3bc7f_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_22c157c3bc7f_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_22c157c3bc7f_1]
example : eligibleReference_22c157c3bc7f_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_22c157c3bc7f_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_22c157c3bc7f_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_22c157c3bc7f_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第十二条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_22c157c3bc7f_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_22c157c3bc7f_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_22c157c3bc7f_12 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_22c157c3bc7f_12]
example : eligibleReference_22c157c3bc7f_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_22c157c3bc7f_12 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_22c157c3bc7f_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_22c157c3bc7f_12 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_872ae7fb70a9_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_872ae7fb70a9_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_872ae7fb70a9_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_872ae7fb70a9_1]
example : eligibleReference_872ae7fb70a9_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_872ae7fb70a9_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_872ae7fb70a9_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_872ae7fb70a9_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第三十九条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_872ae7fb70a9_39 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_872ae7fb70a9_39 (category : String) (result : String → String → Option Bool) :
    eligibleReference_872ae7fb70a9_39 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_872ae7fb70a9_39]
example : eligibleReference_872ae7fb70a9_39 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_872ae7fb70a9_39 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_872ae7fb70a9_39 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_872ae7fb70a9_39 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第一条（节选）　根据有关法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_b68416f482f4_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "根据有关" = some true)
theorem rule_b68416f482f4_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b68416f482f4_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "根据有关" = some true := by simp [eligibleReference_b68416f482f4_1]
example : eligibleReference_b68416f482f4_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b68416f482f4_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第十四条（节选）　依照有关法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_b68416f482f4_14 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "依照有关" = some true)
theorem rule_b68416f482f4_14 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b68416f482f4_14 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_b68416f482f4_14]
example : eligibleReference_b68416f482f4_14 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_14 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_14 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b68416f482f4_14 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第十七条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_b68416f482f4_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_b68416f482f4_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b68416f482f4_17 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_b68416f482f4_17]
example : eligibleReference_b68416f482f4_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_17 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b68416f482f4_17 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第二十九条（节选）　按照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_b68416f482f4_29 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true)
theorem rule_b68416f482f4_29 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b68416f482f4_29 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true := by simp [eligibleReference_b68416f482f4_29]
example : eligibleReference_b68416f482f4_29 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_29 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b68416f482f4_29 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b68416f482f4_29 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
