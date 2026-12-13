import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第三十二条（节选）　违反法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_0ba4a75d5e8c_32 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "违反" = some true)
theorem rule_0ba4a75d5e8c_32 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0ba4a75d5e8c_32 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "违反" = some true := by simp [eligibleReference_0ba4a75d5e8c_32]
example : eligibleReference_0ba4a75d5e8c_32 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0ba4a75d5e8c_32 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_0ba4a75d5e8c_32 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0ba4a75d5e8c_32 "法律" (fun _ _ => none) = false := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第四条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_2599469c35d0_4 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_2599469c35d0_4 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2599469c35d0_4 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_2599469c35d0_4]
example : eligibleReference_2599469c35d0_4 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2599469c35d0_4 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2599469c35d0_4 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2599469c35d0_4 "法律" (fun _ _ => none) = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第四十条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_423421a802a5_40 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_423421a802a5_40 (category : String) (result : String → String → Option Bool) :
    eligibleReference_423421a802a5_40 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_423421a802a5_40]
example : eligibleReference_423421a802a5_40 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_423421a802a5_40 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_423421a802a5_40 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_423421a802a5_40 "法律" (fun _ _ => none) = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_401aef5601ea_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_401aef5601ea_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_401aef5601ea_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_401aef5601ea_1]
example : eligibleReference_401aef5601ea_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_401aef5601ea_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_401aef5601ea_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_401aef5601ea_1 "法律" (fun _ _ => none) = false := by decide

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第四十二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_4cf538d97d2c_42 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_4cf538d97d2c_42 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4cf538d97d2c_42 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_4cf538d97d2c_42]
example : eligibleReference_4cf538d97d2c_42 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4cf538d97d2c_42 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_4cf538d97d2c_42 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4cf538d97d2c_42 "法律" (fun _ _ => none) = false := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_213c6e873c81_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_213c6e873c81_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_213c6e873c81_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_213c6e873c81_1]
example : eligibleReference_213c6e873c81_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_213c6e873c81_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_213c6e873c81_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_213c6e873c81_1 "法律" (fun _ _ => none) = false := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_f3783eef4937_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_f3783eef4937_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f3783eef4937_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f3783eef4937_1]
example : eligibleReference_f3783eef4937_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f3783eef4937_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f3783eef4937_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f3783eef4937_1 "法律" (fun _ _ => none) = false := by decide

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_6f346e22ed29_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_6f346e22ed29_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6f346e22ed29_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_6f346e22ed29_1]
example : eligibleReference_6f346e22ed29_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6f346e22ed29_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6f346e22ed29_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6f346e22ed29_1 "法律" (fun _ _ => none) = false := by decide

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第七十三条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_7c44ac69deaa_73 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_7c44ac69deaa_73 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7c44ac69deaa_73 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_7c44ac69deaa_73]
example : eligibleReference_7c44ac69deaa_73 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7c44ac69deaa_73 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_7c44ac69deaa_73 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7c44ac69deaa_73 "法律" (fun _ _ => none) = false := by decide

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_60ebaf5d7016_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_60ebaf5d7016_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_60ebaf5d7016_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_60ebaf5d7016_6]
example : eligibleReference_60ebaf5d7016_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_60ebaf5d7016_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_60ebaf5d7016_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_60ebaf5d7016_6 "法律" (fun _ _ => none) = false := by decide

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第二十五条（节选）　依照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_70e25de10976_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_70e25de10976_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_70e25de10976_25 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_70e25de10976_25]
example : eligibleReference_70e25de10976_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_70e25de10976_25 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_70e25de10976_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_70e25de10976_25 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
