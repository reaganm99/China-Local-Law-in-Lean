import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第五十九条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_c565314c7ae0_59 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_c565314c7ae0_59 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c565314c7ae0_59 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c565314c7ae0_59]
example : eligibleReference_c565314c7ae0_59 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c565314c7ae0_59 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c565314c7ae0_59 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c565314c7ae0_59 "法律" (fun _ _ => none) = false := by decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三十八条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_c2c340bb3ca0_38 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_c2c340bb3ca0_38 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c2c340bb3ca0_38 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c2c340bb3ca0_38]
example : eligibleReference_c2c340bb3ca0_38 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c2c340bb3ca0_38 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c2c340bb3ca0_38 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c2c340bb3ca0_38 "法律" (fun _ _ => none) = false := by decide

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第十八条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_ba9b2324490a_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_ba9b2324490a_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ba9b2324490a_18 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_ba9b2324490a_18]
example : eligibleReference_ba9b2324490a_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ba9b2324490a_18 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ba9b2324490a_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ba9b2324490a_18 "法律" (fun _ _ => none) = false := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第七十三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_655d09f74285_73 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_655d09f74285_73 (category : String) (result : String → String → Option Bool) :
    eligibleReference_655d09f74285_73 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_655d09f74285_73]
example : eligibleReference_655d09f74285_73 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_655d09f74285_73 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_655d09f74285_73 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_655d09f74285_73 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
