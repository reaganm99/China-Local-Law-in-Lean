import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_d4a1151fe19d_2 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d4a1151fe19d_2 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d4a1151fe19d_2 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d4a1151fe19d_2]
example : eligibleReference_d4a1151fe19d_2 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d4a1151fe19d_2 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d4a1151fe19d_2 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d4a1151fe19d_2 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十七条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b25e711425e5_47 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b25e711425e5_47 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b25e711425e5_47 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b25e711425e5_47]
example : eligibleReference_b25e711425e5_47 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b25e711425e5_47 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b25e711425e5_47 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b25e711425e5_47 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_a762b80d8c52_21 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_a762b80d8c52_21 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a762b80d8c52_21 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a762b80d8c52_21]
example : eligibleReference_a762b80d8c52_21 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a762b80d8c52_21 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a762b80d8c52_21 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a762b80d8c52_21 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十一条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_1249672d3bd7_21 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_1249672d3bd7_21 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1249672d3bd7_21 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_1249672d3bd7_21]
example : eligibleReference_1249672d3bd7_21 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1249672d3bd7_21 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1249672d3bd7_21 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1249672d3bd7_21 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十三条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_edea94233596_13 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_edea94233596_13 (category : String) (result : String → String → Option Bool) :
    eligibleReference_edea94233596_13 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_edea94233596_13]
example : eligibleReference_edea94233596_13 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_edea94233596_13 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_edea94233596_13 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_edea94233596_13 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第七条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_a840c81e489b_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_a840c81e489b_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a840c81e489b_7 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_a840c81e489b_7]
example : eligibleReference_a840c81e489b_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a840c81e489b_7 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a840c81e489b_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a840c81e489b_7 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第十七条（节选）　法律法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_8980488282e3_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_8980488282e3_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8980488282e3_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_8980488282e3_17]
example : eligibleReference_8980488282e3_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8980488282e3_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8980488282e3_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8980488282e3_17 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_e77a4d17dba5_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_e77a4d17dba5_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e77a4d17dba5_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e77a4d17dba5_1]
example : eligibleReference_e77a4d17dba5_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e77a4d17dba5_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e77a4d17dba5_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e77a4d17dba5_1 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第八条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_43bbf5a33ccd_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_43bbf5a33ccd_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_43bbf5a33ccd_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_43bbf5a33ccd_8]
example : eligibleReference_43bbf5a33ccd_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_43bbf5a33ccd_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_43bbf5a33ccd_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_43bbf5a33ccd_8 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十三条（节选）　依照法律、法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_a57812cb04a6_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "依照" = some true)
theorem rule_a57812cb04a6_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a57812cb04a6_23 category result = true ↔ category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "依照" = some true := by simp [eligibleReference_a57812cb04a6_23]
example : eligibleReference_a57812cb04a6_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a57812cb04a6_23 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_a57812cb04a6_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a57812cb04a6_23 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十九条（节选）　法律、法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_c7b050c547da_69 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "授权" = some true)
theorem rule_c7b050c547da_69 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c7b050c547da_69 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "授权" = some true := by simp [eligibleReference_c7b050c547da_69]
example : eligibleReference_c7b050c547da_69 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c7b050c547da_69 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c7b050c547da_69 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c7b050c547da_69 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第四条（节选）　法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_7a9b32ae00ee_4 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_7a9b32ae00ee_4 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7a9b32ae00ee_4 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_7a9b32ae00ee_4]
example : eligibleReference_7a9b32ae00ee_4 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7a9b32ae00ee_4 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_7a9b32ae00ee_4 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7a9b32ae00ee_4 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十七条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_8917d8171631_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_8917d8171631_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8917d8171631_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_8917d8171631_17]
example : eligibleReference_8917d8171631_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8917d8171631_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8917d8171631_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8917d8171631_17 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_bb4dc76cee02_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_bb4dc76cee02_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_bb4dc76cee02_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_bb4dc76cee02_1]
example : eligibleReference_bb4dc76cee02_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_bb4dc76cee02_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_bb4dc76cee02_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_bb4dc76cee02_1 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十六条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_f0b12360e673_16 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_f0b12360e673_16 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f0b12360e673_16 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f0b12360e673_16]
example : eligibleReference_f0b12360e673_16 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f0b12360e673_16 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f0b12360e673_16 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f0b12360e673_16 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
