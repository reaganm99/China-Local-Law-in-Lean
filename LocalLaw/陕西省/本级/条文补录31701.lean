import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第三十一条（节选）　违反法律、法规
所引规范类别与依据范围
-/
def eligibleReference_0d5e7ec4a0ea_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_0d5e7ec4a0ea_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0d5e7ec4a0ea_31 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_0d5e7ec4a0ea_31]
example : eligibleReference_0d5e7ec4a0ea_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0d5e7ec4a0ea_31 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0d5e7ec4a0ea_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0d5e7ec4a0ea_31 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第六十三条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_1a4f310e09fc_63 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_1a4f310e09fc_63 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1a4f310e09fc_63 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1a4f310e09fc_63]
example : eligibleReference_1a4f310e09fc_63 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1a4f310e09fc_63 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1a4f310e09fc_63 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1a4f310e09fc_63 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第四十二条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_0abbfd823baa_42 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0abbfd823baa_42 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0abbfd823baa_42 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0abbfd823baa_42]
example : eligibleReference_0abbfd823baa_42 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0abbfd823baa_42 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0abbfd823baa_42 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0abbfd823baa_42 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十条（节选）　符合法律、法规
所引规范类别与依据范围
-/
def eligibleReference_550fe6edd2e0_20 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "符合" = some true)
theorem rule_550fe6edd2e0_20 (category : String) (result : String → String → Option Bool) :
    eligibleReference_550fe6edd2e0_20 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "符合" = some true := by simp [eligibleReference_550fe6edd2e0_20]
example : eligibleReference_550fe6edd2e0_20 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_550fe6edd2e0_20 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_550fe6edd2e0_20 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_550fe6edd2e0_20 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第六十八条（节选）　依照有关法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_81c10b79a073_68 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "依照有关" = some true)
theorem rule_81c10b79a073_68 (category : String) (result : String → String → Option Bool) :
    eligibleReference_81c10b79a073_68 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_81c10b79a073_68]
example : eligibleReference_81c10b79a073_68 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_81c10b79a073_68 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_81c10b79a073_68 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_81c10b79a073_68 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第七条（节选）　依照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_9820746e7b81_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_9820746e7b81_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9820746e7b81_7 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_9820746e7b81_7]
example : eligibleReference_9820746e7b81_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9820746e7b81_7 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9820746e7b81_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9820746e7b81_7 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_8aee92e0b832_58 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_8aee92e0b832_58 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8aee92e0b832_58 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8aee92e0b832_58]
example : eligibleReference_8aee92e0b832_58 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8aee92e0b832_58 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8aee92e0b832_58 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8aee92e0b832_58 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第三十五条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b330a62c6896_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b330a62c6896_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b330a62c6896_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b330a62c6896_35]
example : eligibleReference_b330a62c6896_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b330a62c6896_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b330a62c6896_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b330a62c6896_35 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第十八条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_561be661a124_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_561be661a124_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_561be661a124_18 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_561be661a124_18]
example : eligibleReference_561be661a124_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_561be661a124_18 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_561be661a124_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_561be661a124_18 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第二十一条（节选）　按照相关法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_66410aa3f088_21 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "按照相关" = some true)
theorem rule_66410aa3f088_21 (category : String) (result : String → String → Option Bool) :
    eligibleReference_66410aa3f088_21 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "按照相关" = some true := by simp [eligibleReference_66410aa3f088_21]
example : eligibleReference_66410aa3f088_21 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_66410aa3f088_21 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_66410aa3f088_21 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_66410aa3f088_21 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第四十二条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_11747e6df200_42 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_11747e6df200_42 (category : String) (result : String → String → Option Bool) :
    eligibleReference_11747e6df200_42 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_11747e6df200_42]
example : eligibleReference_11747e6df200_42 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_11747e6df200_42 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_11747e6df200_42 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_11747e6df200_42 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第五十八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_e5abfe534a05_58 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_e5abfe534a05_58 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e5abfe534a05_58 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e5abfe534a05_58]
example : eligibleReference_e5abfe534a05_58 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e5abfe534a05_58 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e5abfe534a05_58 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e5abfe534a05_58 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第四十三条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_5a07a741cbbe_43 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_5a07a741cbbe_43 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5a07a741cbbe_43 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_5a07a741cbbe_43]
example : eligibleReference_5a07a741cbbe_43 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5a07a741cbbe_43 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5a07a741cbbe_43 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5a07a741cbbe_43 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第五十七条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_1dd78c77459d_57 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_1dd78c77459d_57 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1dd78c77459d_57 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1dd78c77459d_57]
example : eligibleReference_1dd78c77459d_57 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1dd78c77459d_57 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1dd78c77459d_57 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1dd78c77459d_57 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第三十条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_24bcf4fbd2f5_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_24bcf4fbd2f5_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_24bcf4fbd2f5_30 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_24bcf4fbd2f5_30]
example : eligibleReference_24bcf4fbd2f5_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_24bcf4fbd2f5_30 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_24bcf4fbd2f5_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_24bcf4fbd2f5_30 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
