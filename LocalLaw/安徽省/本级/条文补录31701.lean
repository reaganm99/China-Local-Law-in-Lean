import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第三十四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ad99656251ee_34 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ad99656251ee_34 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ad99656251ee_34 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ad99656251ee_34]
example : eligibleReference_ad99656251ee_34 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ad99656251ee_34 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ad99656251ee_34 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ad99656251ee_34 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十五条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_13d312b14424_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_13d312b14424_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_13d312b14424_25 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_13d312b14424_25]
example : eligibleReference_13d312b14424_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_13d312b14424_25 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_13d312b14424_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_13d312b14424_25 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_5c36008aaeb7_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_5c36008aaeb7_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5c36008aaeb7_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_5c36008aaeb7_1]
example : eligibleReference_5c36008aaeb7_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5c36008aaeb7_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5c36008aaeb7_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5c36008aaeb7_1 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_207c37535c43_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_207c37535c43_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_207c37535c43_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_207c37535c43_6]
example : eligibleReference_207c37535c43_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_207c37535c43_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_207c37535c43_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_207c37535c43_6 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_62a0a78be093_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_62a0a78be093_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_62a0a78be093_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_62a0a78be093_1]
example : eligibleReference_62a0a78be093_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_62a0a78be093_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_62a0a78be093_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_62a0a78be093_1 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十八条（节选）　遵守法律、法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_ef072dd92fd9_28 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "遵守" = some true)
theorem rule_ef072dd92fd9_28 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ef072dd92fd9_28 category result = true ↔ category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "遵守" = some true := by simp [eligibleReference_ef072dd92fd9_28]
example : eligibleReference_ef072dd92fd9_28 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ef072dd92fd9_28 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_ef072dd92fd9_28 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ef072dd92fd9_28 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_e5f7a5454c9e_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_e5f7a5454c9e_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e5f7a5454c9e_31 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e5f7a5454c9e_31]
example : eligibleReference_e5f7a5454c9e_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e5f7a5454c9e_31 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e5f7a5454c9e_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e5f7a5454c9e_31 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第十条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_4e5abe519af4_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_4e5abe519af4_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4e5abe519af4_10 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_4e5abe519af4_10]
example : eligibleReference_4e5abe519af4_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4e5abe519af4_10 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_4e5abe519af4_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4e5abe519af4_10 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_e62c607305a7_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_e62c607305a7_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e62c607305a7_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e62c607305a7_1]
example : eligibleReference_e62c607305a7_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e62c607305a7_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e62c607305a7_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e62c607305a7_1 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第五十二条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_cd8f31594cfb_52 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_cd8f31594cfb_52 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cd8f31594cfb_52 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_cd8f31594cfb_52]
example : eligibleReference_cd8f31594cfb_52 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cd8f31594cfb_52 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cd8f31594cfb_52 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cd8f31594cfb_52 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十一条（节选）　依据法律、法规和规章
所引规范类别与依据范围
-/
def eligibleReference_375558b297a5_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "依据" = some true)
theorem rule_375558b297a5_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_375558b297a5_11 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "依据" = some true := by simp [eligibleReference_375558b297a5_11]
example : eligibleReference_375558b297a5_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_375558b297a5_11 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_375558b297a5_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_375558b297a5_11 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_03ed492b3fcc_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_03ed492b3fcc_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_03ed492b3fcc_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_03ed492b3fcc_1]
example : eligibleReference_03ed492b3fcc_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_03ed492b3fcc_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_03ed492b3fcc_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_03ed492b3fcc_1 "法律" (fun _ _ => none) = false := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四十八条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_fc44524b33ec_48 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_fc44524b33ec_48 (category : String) (result : String → String → Option Bool) :
    eligibleReference_fc44524b33ec_48 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_fc44524b33ec_48]
example : eligibleReference_fc44524b33ec_48 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_fc44524b33ec_48 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_fc44524b33ec_48 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_fc44524b33ec_48 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
