import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十七条（节选）　法律、行政法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_f566009be44a_27 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true)
theorem rule_f566009be44a_27 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f566009be44a_27 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_f566009be44a_27]
example : eligibleReference_f566009be44a_27 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f566009be44a_27 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f566009be44a_27 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f566009be44a_27 "法律" (fun _ _ => none) = false := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第一条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_1a48c0d79d73_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_1a48c0d79d73_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1a48c0d79d73_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1a48c0d79d73_1]
example : eligibleReference_1a48c0d79d73_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1a48c0d79d73_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1a48c0d79d73_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1a48c0d79d73_1 "法律" (fun _ _ => none) = false := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第二十六条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_a6343aa00a7a_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_a6343aa00a7a_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a6343aa00a7a_26 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_a6343aa00a7a_26]
example : eligibleReference_a6343aa00a7a_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a6343aa00a7a_26 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a6343aa00a7a_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a6343aa00a7a_26 "法律" (fun _ _ => none) = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_cb1dedc137d1_21 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_cb1dedc137d1_21 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cb1dedc137d1_21 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_cb1dedc137d1_21]
example : eligibleReference_cb1dedc137d1_21 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cb1dedc137d1_21 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cb1dedc137d1_21 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cb1dedc137d1_21 "法律" (fun _ _ => none) = false := by decide

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第三十三条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_adcfa1acd905_33 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_adcfa1acd905_33 (category : String) (result : String → String → Option Bool) :
    eligibleReference_adcfa1acd905_33 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_adcfa1acd905_33]
example : eligibleReference_adcfa1acd905_33 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_adcfa1acd905_33 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_adcfa1acd905_33 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_adcfa1acd905_33 "法律" (fun _ _ => none) = false := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十九条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_a6764ba02342_49 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_a6764ba02342_49 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a6764ba02342_49 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a6764ba02342_49]
example : eligibleReference_a6764ba02342_49 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a6764ba02342_49 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a6764ba02342_49 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a6764ba02342_49 "法律" (fun _ _ => none) = false := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第六十三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_cfc84faa2a5f_63 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_cfc84faa2a5f_63 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cfc84faa2a5f_63 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_cfc84faa2a5f_63]
example : eligibleReference_cfc84faa2a5f_63 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cfc84faa2a5f_63 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cfc84faa2a5f_63 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cfc84faa2a5f_63 "法律" (fun _ _ => none) = false := by decide

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第三十一条（节选）　法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_96bc2f7f8a28_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_96bc2f7f8a28_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_96bc2f7f8a28_31 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_96bc2f7f8a28_31]
example : eligibleReference_96bc2f7f8a28_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_96bc2f7f8a28_31 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_96bc2f7f8a28_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_96bc2f7f8a28_31 "法律" (fun _ _ => none) = false := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第二十一条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_3111ea86d4ef_21 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_3111ea86d4ef_21 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3111ea86d4ef_21 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_3111ea86d4ef_21]
example : eligibleReference_3111ea86d4ef_21 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3111ea86d4ef_21 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3111ea86d4ef_21 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3111ea86d4ef_21 "法律" (fun _ _ => none) = false := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十六条（节选）　依据有关法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_f310a655a25c_16 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "依据有关" = some true)
theorem rule_f310a655a25c_16 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f310a655a25c_16 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "依据有关" = some true := by simp [eligibleReference_f310a655a25c_16]
example : eligibleReference_f310a655a25c_16 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f310a655a25c_16 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f310a655a25c_16 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f310a655a25c_16 "法律" (fun _ _ => none) = false := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第七十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ef8e53219b83_71 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ef8e53219b83_71 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ef8e53219b83_71 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ef8e53219b83_71]
example : eligibleReference_ef8e53219b83_71 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ef8e53219b83_71 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ef8e53219b83_71 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ef8e53219b83_71 "法律" (fun _ _ => none) = false := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十五条（节选）　符合法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_5ab1fd097ab2_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "符合" = some true)
theorem rule_5ab1fd097ab2_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5ab1fd097ab2_25 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "符合" = some true := by simp [eligibleReference_5ab1fd097ab2_25]
example : eligibleReference_5ab1fd097ab2_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5ab1fd097ab2_25 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5ab1fd097ab2_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5ab1fd097ab2_25 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
