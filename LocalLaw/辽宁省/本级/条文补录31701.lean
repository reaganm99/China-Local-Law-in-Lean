import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第十六条（节选）　法律、法规没有明确禁止
未作规定时的核实范围
-/
def noReference_4a38d5e67beb_16 (result : String → String → Option Bool) : Bool :=
  decide (result "法律" "明确禁止" = some false ∧ result "法规" "明确禁止" = some false)
theorem rule_4a38d5e67beb_16 (result : String → String → Option Bool) :
    noReference_4a38d5e67beb_16 result = true ↔ result "法律" "明确禁止" = some false ∧ result "法规" "明确禁止" = some false := by simp [noReference_4a38d5e67beb_16]
example : noReference_4a38d5e67beb_16 (fun _ _ => some false) = true := by decide
example : noReference_4a38d5e67beb_16 (fun c _ => some (c == "法规")) = false := by decide
example : noReference_4a38d5e67beb_16 (fun _ _ => none) = false := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第二十二条（节选）　法律、行政法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_dd716b4fb974_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "授权" = some true)
theorem rule_dd716b4fb974_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_dd716b4fb974_22 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "授权" = some true := by simp [eligibleReference_dd716b4fb974_22]
example : eligibleReference_dd716b4fb974_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_dd716b4fb974_22 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_dd716b4fb974_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_dd716b4fb974_22 "法律" (fun _ _ => none) = false := by decide

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第四十二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_84f422e01734_42 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_84f422e01734_42 (category : String) (result : String → String → Option Bool) :
    eligibleReference_84f422e01734_42 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_84f422e01734_42]
example : eligibleReference_84f422e01734_42 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_84f422e01734_42 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_84f422e01734_42 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_84f422e01734_42 "法律" (fun _ _ => none) = false := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第七条（节选）　法律、法规和规章
所引规范类别与依据范围
-/
def eligibleReference_6d71afaefa2a_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_6d71afaefa2a_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6d71afaefa2a_7 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_6d71afaefa2a_7]
example : eligibleReference_6d71afaefa2a_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6d71afaefa2a_7 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_6d71afaefa2a_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6d71afaefa2a_7 "法律" (fun _ _ => none) = false := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第十条（节选）　法律、法规和规章
所引规范类别与依据范围
-/
def eligibleReference_6d71afaefa2a_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_6d71afaefa2a_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6d71afaefa2a_10 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_6d71afaefa2a_10]
example : eligibleReference_6d71afaefa2a_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6d71afaefa2a_10 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_6d71afaefa2a_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6d71afaefa2a_10 "法律" (fun _ _ => none) = false := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第四十五条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_cb6b65fc9be5_45 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_cb6b65fc9be5_45 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cb6b65fc9be5_45 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_cb6b65fc9be5_45]
example : eligibleReference_cb6b65fc9be5_45 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cb6b65fc9be5_45 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cb6b65fc9be5_45 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cb6b65fc9be5_45 "法律" (fun _ _ => none) = false := by decide

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第十八条（节选）　违反法律、行政法规和本条例
所引规范类别与依据范围
-/
def eligibleReference_d502d5820df7_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "本条例"] ∧ result category "违反" = some true)
theorem rule_d502d5820df7_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d502d5820df7_18 category result = true ↔ category ∈ ["法律", "行政法规", "本条例"] ∧ result category "违反" = some true := by simp [eligibleReference_d502d5820df7_18]
example : eligibleReference_d502d5820df7_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d502d5820df7_18 "本条例" (fun _ _ => some true) = true := by decide
example : eligibleReference_d502d5820df7_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d502d5820df7_18 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
