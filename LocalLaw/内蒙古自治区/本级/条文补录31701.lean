import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第八条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_3f6593e7d9cb_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_3f6593e7d9cb_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3f6593e7d9cb_8 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_3f6593e7d9cb_8]
example : eligibleReference_3f6593e7d9cb_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3f6593e7d9cb_8 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3f6593e7d9cb_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3f6593e7d9cb_8 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第四十四条（节选）　违反法律、法规
所引规范类别与依据范围
-/
def eligibleReference_f2e590ff8ada_44 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_f2e590ff8ada_44 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f2e590ff8ada_44 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_f2e590ff8ada_44]
example : eligibleReference_f2e590ff8ada_44 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f2e590ff8ada_44 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f2e590ff8ada_44 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f2e590ff8ada_44 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第十七条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_d3c87271b1e8_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_d3c87271b1e8_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d3c87271b1e8_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_d3c87271b1e8_17]
example : eligibleReference_d3c87271b1e8_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d3c87271b1e8_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d3c87271b1e8_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d3c87271b1e8_17 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第五十三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_5ece0de69ede_53 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_5ece0de69ede_53 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5ece0de69ede_53 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_5ece0de69ede_53]
example : eligibleReference_5ece0de69ede_53 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5ece0de69ede_53 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5ece0de69ede_53 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5ece0de69ede_53 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第十二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_e00354ccbff2_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_e00354ccbff2_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e00354ccbff2_12 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e00354ccbff2_12]
example : eligibleReference_e00354ccbff2_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e00354ccbff2_12 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e00354ccbff2_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e00354ccbff2_12 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d307f81e550e_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d307f81e550e_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d307f81e550e_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d307f81e550e_23]
example : eligibleReference_d307f81e550e_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d307f81e550e_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d307f81e550e_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d307f81e550e_23 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第二十五条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_e5e4a3629762_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_e5e4a3629762_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e5e4a3629762_25 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e5e4a3629762_25]
example : eligibleReference_e5e4a3629762_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e5e4a3629762_25 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e5e4a3629762_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e5e4a3629762_25 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第三条（节选）　法律、法规和本条例
所引规范类别与依据范围
-/
def eligibleReference_1ff5b670963e_3 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "本条例"] ∧ result category "列举范围" = some true)
theorem rule_1ff5b670963e_3 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1ff5b670963e_3 category result = true ↔ category ∈ ["法律", "法规", "本条例"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1ff5b670963e_3]
example : eligibleReference_1ff5b670963e_3 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1ff5b670963e_3 "本条例" (fun _ _ => some true) = true := by decide
example : eligibleReference_1ff5b670963e_3 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1ff5b670963e_3 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_1ff5b670963e_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_1ff5b670963e_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1ff5b670963e_11 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1ff5b670963e_11]
example : eligibleReference_1ff5b670963e_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1ff5b670963e_11 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1ff5b670963e_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1ff5b670963e_11 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第二十七条（节选）　符合法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_8c196b277867_27 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "符合" = some true)
theorem rule_8c196b277867_27 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8c196b277867_27 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "符合" = some true := by simp [eligibleReference_8c196b277867_27]
example : eligibleReference_8c196b277867_27 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8c196b277867_27 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8c196b277867_27 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8c196b277867_27 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_460ee8a1af61_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_460ee8a1af61_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_460ee8a1af61_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_460ee8a1af61_1]
example : eligibleReference_460ee8a1af61_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_460ee8a1af61_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_460ee8a1af61_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_460ee8a1af61_1 "法律" (fun _ _ => none) = false := by decide

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第五十四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_25dcaf5699e7_54 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_25dcaf5699e7_54 (category : String) (result : String → String → Option Bool) :
    eligibleReference_25dcaf5699e7_54 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_25dcaf5699e7_54]
example : eligibleReference_25dcaf5699e7_54 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_25dcaf5699e7_54 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_25dcaf5699e7_54 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_25dcaf5699e7_54 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
