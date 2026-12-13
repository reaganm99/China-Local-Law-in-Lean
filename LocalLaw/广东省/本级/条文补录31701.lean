import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十一条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_15853e7aa7af_71 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_15853e7aa7af_71 (category : String) (result : String → String → Option Bool) :
    eligibleReference_15853e7aa7af_71 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_15853e7aa7af_71]
example : eligibleReference_15853e7aa7af_71 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_15853e7aa7af_71 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_15853e7aa7af_71 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_15853e7aa7af_71 "法律" (fun _ _ => none) = false := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_6697d04bee62_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_6697d04bee62_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6697d04bee62_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_6697d04bee62_1]
example : eligibleReference_6697d04bee62_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6697d04bee62_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6697d04bee62_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6697d04bee62_1 "法律" (fun _ _ => none) = false := by decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第二十条（节选）　依照有关法律法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_2ea226a6781a_20 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "依照有关" = some true)
theorem rule_2ea226a6781a_20 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2ea226a6781a_20 category result = true ↔ category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "依照有关" = some true := by simp [eligibleReference_2ea226a6781a_20]
example : eligibleReference_2ea226a6781a_20 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2ea226a6781a_20 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_2ea226a6781a_20 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2ea226a6781a_20 "法律" (fun _ _ => none) = false := by decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第三十三条（节选）　依照有关法律法规和本条例
所引规范类别与依据范围
-/
def eligibleReference_2ea226a6781a_33 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "本条例"] ∧ result category "依照有关" = some true)
theorem rule_2ea226a6781a_33 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2ea226a6781a_33 category result = true ↔ category ∈ ["法律", "法规", "本条例"] ∧ result category "依照有关" = some true := by simp [eligibleReference_2ea226a6781a_33]
example : eligibleReference_2ea226a6781a_33 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2ea226a6781a_33 "本条例" (fun _ _ => some true) = true := by decide
example : eligibleReference_2ea226a6781a_33 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2ea226a6781a_33 "法律" (fun _ _ => none) = false := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第五十条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_a286ee24b324_50 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_a286ee24b324_50 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a286ee24b324_50 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a286ee24b324_50]
example : eligibleReference_a286ee24b324_50 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a286ee24b324_50 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a286ee24b324_50 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a286ee24b324_50 "法律" (fun _ _ => none) = false := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第二十二条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_2445601d2c54_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_2445601d2c54_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2445601d2c54_22 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_2445601d2c54_22]
example : eligibleReference_2445601d2c54_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2445601d2c54_22 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2445601d2c54_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2445601d2c54_22 "法律" (fun _ _ => none) = false := by decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_0450a1482a92_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0450a1482a92_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0450a1482a92_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0450a1482a92_1]
example : eligibleReference_0450a1482a92_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0450a1482a92_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0450a1482a92_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0450a1482a92_1 "法律" (fun _ _ => none) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十八条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_ffc39548f648_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ffc39548f648_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ffc39548f648_18 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ffc39548f648_18]
example : eligibleReference_ffc39548f648_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ffc39548f648_18 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ffc39548f648_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ffc39548f648_18 "法律" (fun _ _ => none) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十五条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_ffc39548f648_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ffc39548f648_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ffc39548f648_25 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ffc39548f648_25]
example : eligibleReference_ffc39548f648_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ffc39548f648_25 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ffc39548f648_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ffc39548f648_25 "法律" (fun _ _ => none) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第四十六条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_ffc39548f648_46 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ffc39548f648_46 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ffc39548f648_46 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ffc39548f648_46]
example : eligibleReference_ffc39548f648_46 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ffc39548f648_46 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ffc39548f648_46 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ffc39548f648_46 "法律" (fun _ _ => none) = false := by decide

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第四十七条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b7f049e921a7_47 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b7f049e921a7_47 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b7f049e921a7_47 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b7f049e921a7_47]
example : eligibleReference_b7f049e921a7_47 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b7f049e921a7_47 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b7f049e921a7_47 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b7f049e921a7_47 "法律" (fun _ _ => none) = false := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_ed8512bba398_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_ed8512bba398_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ed8512bba398_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_ed8512bba398_10]
example : eligibleReference_ed8512bba398_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ed8512bba398_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ed8512bba398_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ed8512bba398_10 "法律" (fun _ _ => none) = false := by decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第十五条（节选）　法律、法规和国家规定
所引规范类别与依据范围
-/
def eligibleReference_f33edbcd2fa9_15 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家规定"] ∧ result category "列举范围" = some true)
theorem rule_f33edbcd2fa9_15 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f33edbcd2fa9_15 category result = true ↔ category ∈ ["法律", "法规", "国家规定"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f33edbcd2fa9_15]
example : eligibleReference_f33edbcd2fa9_15 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f33edbcd2fa9_15 "国家规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_f33edbcd2fa9_15 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f33edbcd2fa9_15 "法律" (fun _ _ => none) = false := by decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十一条（节选）　法律、法规和国家规定
所引规范类别与依据范围
-/
def eligibleReference_f33edbcd2fa9_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家规定"] ∧ result category "列举范围" = some true)
theorem rule_f33edbcd2fa9_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f33edbcd2fa9_31 category result = true ↔ category ∈ ["法律", "法规", "国家规定"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f33edbcd2fa9_31]
example : eligibleReference_f33edbcd2fa9_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f33edbcd2fa9_31 "国家规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_f33edbcd2fa9_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f33edbcd2fa9_31 "法律" (fun _ _ => none) = false := by decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十二条（节选）　法律、法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_f33edbcd2fa9_32 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "授权" = some true)
theorem rule_f33edbcd2fa9_32 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f33edbcd2fa9_32 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "授权" = some true := by simp [eligibleReference_f33edbcd2fa9_32]
example : eligibleReference_f33edbcd2fa9_32 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f33edbcd2fa9_32 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f33edbcd2fa9_32 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f33edbcd2fa9_32 "法律" (fun _ _ => none) = false := by decide

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第四十六条（节选）　法律、法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_dcb392ab084b_46 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "授权" = some true)
theorem rule_dcb392ab084b_46 (category : String) (result : String → String → Option Bool) :
    eligibleReference_dcb392ab084b_46 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "授权" = some true := by simp [eligibleReference_dcb392ab084b_46]
example : eligibleReference_dcb392ab084b_46 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_dcb392ab084b_46 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_dcb392ab084b_46 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_dcb392ab084b_46 "法律" (fun _ _ => none) = false := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第十九条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_325032f06bc0_19 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_325032f06bc0_19 (category : String) (result : String → String → Option Bool) :
    eligibleReference_325032f06bc0_19 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_325032f06bc0_19]
example : eligibleReference_325032f06bc0_19 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_325032f06bc0_19 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_325032f06bc0_19 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_325032f06bc0_19 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
