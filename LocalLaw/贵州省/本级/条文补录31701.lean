import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第六条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_aa7ebbb6ff91_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_aa7ebbb6ff91_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_aa7ebbb6ff91_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_aa7ebbb6ff91_6]
example : eligibleReference_aa7ebbb6ff91_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa7ebbb6ff91_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa7ebbb6ff91_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_aa7ebbb6ff91_6 "法律" (fun _ _ => none) = false := by decide

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十三条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_ab3ae86e2ad9_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_ab3ae86e2ad9_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ab3ae86e2ad9_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_ab3ae86e2ad9_23]
example : eligibleReference_ab3ae86e2ad9_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ab3ae86e2ad9_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ab3ae86e2ad9_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ab3ae86e2ad9_23 "法律" (fun _ _ => none) = false := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三十二条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_440172a91365_32 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_440172a91365_32 (category : String) (result : String → String → Option Bool) :
    eligibleReference_440172a91365_32 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_440172a91365_32]
example : eligibleReference_440172a91365_32 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_440172a91365_32 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_440172a91365_32 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_440172a91365_32 "法律" (fun _ _ => none) = false := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第五十四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_f3c80488bb5b_54 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_f3c80488bb5b_54 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f3c80488bb5b_54 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f3c80488bb5b_54]
example : eligibleReference_f3c80488bb5b_54 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f3c80488bb5b_54 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f3c80488bb5b_54 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f3c80488bb5b_54 "法律" (fun _ _ => none) = false := by decide

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第五十八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_8c04426c8c57_58 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_8c04426c8c57_58 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8c04426c8c57_58 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8c04426c8c57_58]
example : eligibleReference_8c04426c8c57_58 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8c04426c8c57_58 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8c04426c8c57_58 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8c04426c8c57_58 "法律" (fun _ _ => none) = false := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第七十一条（节选）　按照法律、行政法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_662daf1c56b6_71 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "国家有关规定"] ∧ result category "按照" = some true)
theorem rule_662daf1c56b6_71 (category : String) (result : String → String → Option Bool) :
    eligibleReference_662daf1c56b6_71 category result = true ↔ category ∈ ["法律", "行政法规", "国家有关规定"] ∧ result category "按照" = some true := by simp [eligibleReference_662daf1c56b6_71]
example : eligibleReference_662daf1c56b6_71 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_662daf1c56b6_71 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_662daf1c56b6_71 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_662daf1c56b6_71 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
