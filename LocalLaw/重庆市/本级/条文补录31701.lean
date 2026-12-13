import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二十四条（节选）　按照法律法规
所引规范类别与依据范围
-/
def eligibleReference_13bb0ee18277_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照" = some true)
theorem rule_13bb0ee18277_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_13bb0ee18277_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照" = some true := by simp [eligibleReference_13bb0ee18277_24]
example : eligibleReference_13bb0ee18277_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_13bb0ee18277_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_13bb0ee18277_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_13bb0ee18277_24 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十四条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_d630eb2dfddc_34 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_d630eb2dfddc_34 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d630eb2dfddc_34 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_d630eb2dfddc_34]
example : eligibleReference_d630eb2dfddc_34 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d630eb2dfddc_34 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d630eb2dfddc_34 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d630eb2dfddc_34 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_f5a18c8da102_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_f5a18c8da102_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f5a18c8da102_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f5a18c8da102_1]
example : eligibleReference_f5a18c8da102_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f5a18c8da102_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f5a18c8da102_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f5a18c8da102_1 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_be7bfb6ca5d0_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_be7bfb6ca5d0_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_be7bfb6ca5d0_10 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_be7bfb6ca5d0_10]
example : eligibleReference_be7bfb6ca5d0_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_be7bfb6ca5d0_10 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_be7bfb6ca5d0_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_be7bfb6ca5d0_10 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十一条（节选）　依据法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_9502480e74c6_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "依据" = some true)
theorem rule_9502480e74c6_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9502480e74c6_41 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "依据" = some true := by simp [eligibleReference_9502480e74c6_41]
example : eligibleReference_9502480e74c6_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9502480e74c6_41 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_9502480e74c6_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9502480e74c6_41 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第五十九条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_df27ece25c7e_59 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_df27ece25c7e_59 (category : String) (result : String → String → Option Bool) :
    eligibleReference_df27ece25c7e_59 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_df27ece25c7e_59]
example : eligibleReference_df27ece25c7e_59 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_df27ece25c7e_59 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_df27ece25c7e_59 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_df27ece25c7e_59 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第二十七条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_fb96d22bf72a_27 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_fb96d22bf72a_27 (category : String) (result : String → String → Option Bool) :
    eligibleReference_fb96d22bf72a_27 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_fb96d22bf72a_27]
example : eligibleReference_fb96d22bf72a_27 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_fb96d22bf72a_27 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_fb96d22bf72a_27 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_fb96d22bf72a_27 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十三条（节选）　法律、行政法规和国务院规定
所引规范类别与依据范围
-/
def eligibleReference_423c1931157d_53 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "国务院规定"] ∧ result category "列举范围" = some true)
theorem rule_423c1931157d_53 (category : String) (result : String → String → Option Bool) :
    eligibleReference_423c1931157d_53 category result = true ↔ category ∈ ["法律", "行政法规", "国务院规定"] ∧ result category "列举范围" = some true := by simp [eligibleReference_423c1931157d_53]
example : eligibleReference_423c1931157d_53 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_423c1931157d_53 "国务院规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_423c1931157d_53 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_423c1931157d_53 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第十二条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_a8a6f7291199_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_a8a6f7291199_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a8a6f7291199_12 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_a8a6f7291199_12]
example : eligibleReference_a8a6f7291199_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a8a6f7291199_12 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a8a6f7291199_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a8a6f7291199_12 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第二十九条（节选）　法律法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_979be1d2888f_29 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_979be1d2888f_29 (category : String) (result : String → String → Option Bool) :
    eligibleReference_979be1d2888f_29 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_979be1d2888f_29]
example : eligibleReference_979be1d2888f_29 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_979be1d2888f_29 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_979be1d2888f_29 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_979be1d2888f_29 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
