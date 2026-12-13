import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十二条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_7cbb41a6faf5_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_7cbb41a6faf5_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7cbb41a6faf5_22 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_7cbb41a6faf5_22]
example : eligibleReference_7cbb41a6faf5_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7cbb41a6faf5_22 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_7cbb41a6faf5_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7cbb41a6faf5_22 "法律" (fun _ _ => none) = false := by decide

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第十九条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_0fd3b75f2297_19 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0fd3b75f2297_19 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0fd3b75f2297_19 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0fd3b75f2297_19]
example : eligibleReference_0fd3b75f2297_19 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0fd3b75f2297_19 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0fd3b75f2297_19 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0fd3b75f2297_19 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
