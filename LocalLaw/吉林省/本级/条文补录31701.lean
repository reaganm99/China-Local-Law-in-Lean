import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d63fdf5fb53d_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d63fdf5fb53d_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d63fdf5fb53d_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d63fdf5fb53d_1]
example : eligibleReference_d63fdf5fb53d_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d63fdf5fb53d_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d63fdf5fb53d_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d63fdf5fb53d_1 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第二十一条（节选）　按照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_67bb7440d11e_21 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true)
theorem rule_67bb7440d11e_21 (category : String) (result : String → String → Option Bool) :
    eligibleReference_67bb7440d11e_21 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true := by simp [eligibleReference_67bb7440d11e_21]
example : eligibleReference_67bb7440d11e_21 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_67bb7440d11e_21 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_67bb7440d11e_21 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_67bb7440d11e_21 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十一条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_533c0384460f_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_533c0384460f_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_533c0384460f_11 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_533c0384460f_11]
example : eligibleReference_533c0384460f_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_533c0384460f_11 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_533c0384460f_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_533c0384460f_11 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十二条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_533c0384460f_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_533c0384460f_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_533c0384460f_12 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_533c0384460f_12]
example : eligibleReference_533c0384460f_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_533c0384460f_12 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_533c0384460f_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_533c0384460f_12 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十七条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_d64efb7df639_87 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_d64efb7df639_87 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d64efb7df639_87 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_d64efb7df639_87]
example : eligibleReference_d64efb7df639_87 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d64efb7df639_87 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d64efb7df639_87 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d64efb7df639_87 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第十三条（节选）　依据法律法规
所引规范类别与依据范围
-/
def eligibleReference_788e56ce49a4_13 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依据" = some true)
theorem rule_788e56ce49a4_13 (category : String) (result : String → String → Option Bool) :
    eligibleReference_788e56ce49a4_13 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依据" = some true := by simp [eligibleReference_788e56ce49a4_13]
example : eligibleReference_788e56ce49a4_13 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_788e56ce49a4_13 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_788e56ce49a4_13 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_788e56ce49a4_13 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十五条（节选）　依据法律法规
所引规范类别与依据范围
-/
def eligibleReference_788e56ce49a4_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依据" = some true)
theorem rule_788e56ce49a4_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_788e56ce49a4_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依据" = some true := by simp [eligibleReference_788e56ce49a4_35]
example : eligibleReference_788e56ce49a4_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_788e56ce49a4_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_788e56ce49a4_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_788e56ce49a4_35 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第四十四条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_788e56ce49a4_44 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_788e56ce49a4_44 (category : String) (result : String → String → Option Bool) :
    eligibleReference_788e56ce49a4_44 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_788e56ce49a4_44]
example : eligibleReference_788e56ce49a4_44 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_788e56ce49a4_44 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_788e56ce49a4_44 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_788e56ce49a4_44 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第二十条（节选）　法律、行政法规以及国家规定禁止
针对授权或禁止的依据核验
-/
def eligibleReference_4345d502c9a6_20 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "国家规定"] ∧ result category "禁止" = some true)
theorem rule_4345d502c9a6_20 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4345d502c9a6_20 category result = true ↔ category ∈ ["法律", "行政法规", "国家规定"] ∧ result category "禁止" = some true := by simp [eligibleReference_4345d502c9a6_20]
example : eligibleReference_4345d502c9a6_20 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4345d502c9a6_20 "国家规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_4345d502c9a6_20 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4345d502c9a6_20 "法律" (fun _ _ => none) = false := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第五十二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_5bf8b144e547_52 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_5bf8b144e547_52 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5bf8b144e547_52 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_5bf8b144e547_52]
example : eligibleReference_5bf8b144e547_52 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5bf8b144e547_52 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5bf8b144e547_52 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5bf8b144e547_52 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
