import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_2dcc2e042df1_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_2dcc2e042df1_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2dcc2e042df1_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_2dcc2e042df1_1]
example : eligibleReference_2dcc2e042df1_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2dcc2e042df1_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2dcc2e042df1_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2dcc2e042df1_1 "法律" (fun _ _ => none) = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_491f1fac0240_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_491f1fac0240_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_491f1fac0240_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_491f1fac0240_1]
example : eligibleReference_491f1fac0240_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_491f1fac0240_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_491f1fac0240_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_491f1fac0240_1 "法律" (fun _ _ => none) = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第二十三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_491f1fac0240_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_491f1fac0240_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_491f1fac0240_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_491f1fac0240_23]
example : eligibleReference_491f1fac0240_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_491f1fac0240_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_491f1fac0240_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_491f1fac0240_23 "法律" (fun _ _ => none) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_d97fede34703_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_d97fede34703_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d97fede34703_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d97fede34703_1]
example : eligibleReference_d97fede34703_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d97fede34703_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d97fede34703_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d97fede34703_1 "法律" (fun _ _ => none) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第十条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_d97fede34703_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_d97fede34703_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d97fede34703_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_d97fede34703_10]
example : eligibleReference_d97fede34703_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d97fede34703_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d97fede34703_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d97fede34703_10 "法律" (fun _ _ => none) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十八条（节选）　法律、法规、部门规章规定
所引规范类别与依据范围
-/
def eligibleReference_d97fede34703_38 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "部门规章"] ∧ result category "规定" = some true)
theorem rule_d97fede34703_38 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d97fede34703_38 category result = true ↔ category ∈ ["法律", "法规", "部门规章"] ∧ result category "规定" = some true := by simp [eligibleReference_d97fede34703_38]
example : eligibleReference_d97fede34703_38 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d97fede34703_38 "部门规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_d97fede34703_38 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d97fede34703_38 "法律" (fun _ _ => none) = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d3a595e3c30e_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d3a595e3c30e_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d3a595e3c30e_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d3a595e3c30e_1]
example : eligibleReference_d3a595e3c30e_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d3a595e3c30e_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d3a595e3c30e_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d3a595e3c30e_1 "法律" (fun _ _ => none) = false := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第九条（节选）　依照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_05f9d2d1a38a_9 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_05f9d2d1a38a_9 (category : String) (result : String → String → Option Bool) :
    eligibleReference_05f9d2d1a38a_9 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_05f9d2d1a38a_9]
example : eligibleReference_05f9d2d1a38a_9 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_05f9d2d1a38a_9 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_05f9d2d1a38a_9 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_05f9d2d1a38a_9 "法律" (fun _ _ => none) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_9a3a72d2880f_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_9a3a72d2880f_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9a3a72d2880f_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_9a3a72d2880f_1]
example : eligibleReference_9a3a72d2880f_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a3a72d2880f_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a3a72d2880f_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9a3a72d2880f_1 "法律" (fun _ _ => none) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第十一条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_9a3a72d2880f_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_9a3a72d2880f_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9a3a72d2880f_11 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_9a3a72d2880f_11]
example : eligibleReference_9a3a72d2880f_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a3a72d2880f_11 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a3a72d2880f_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9a3a72d2880f_11 "法律" (fun _ _ => none) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第二十六条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_9a3a72d2880f_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_9a3a72d2880f_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9a3a72d2880f_26 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_9a3a72d2880f_26]
example : eligibleReference_9a3a72d2880f_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a3a72d2880f_26 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a3a72d2880f_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9a3a72d2880f_26 "法律" (fun _ _ => none) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四十八条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_9a3a72d2880f_48 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_9a3a72d2880f_48 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9a3a72d2880f_48 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_9a3a72d2880f_48]
example : eligibleReference_9a3a72d2880f_48 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a3a72d2880f_48 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a3a72d2880f_48 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9a3a72d2880f_48 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
