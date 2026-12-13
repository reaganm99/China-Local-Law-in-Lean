import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第六条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_0da91c4e8402_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_0da91c4e8402_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0da91c4e8402_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_0da91c4e8402_6]
example : eligibleReference_0da91c4e8402_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0da91c4e8402_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0da91c4e8402_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0da91c4e8402_6 "法律" (fun _ _ => none) = false := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第七条（节选）　根据法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_23c078f79e1b_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "根据" = some true)
theorem rule_23c078f79e1b_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_23c078f79e1b_7 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "根据" = some true := by simp [eligibleReference_23c078f79e1b_7]
example : eligibleReference_23c078f79e1b_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_23c078f79e1b_7 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_23c078f79e1b_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_23c078f79e1b_7 "法律" (fun _ _ => none) = false := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第十九条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_23c078f79e1b_19 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_23c078f79e1b_19 (category : String) (result : String → String → Option Bool) :
    eligibleReference_23c078f79e1b_19 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_23c078f79e1b_19]
example : eligibleReference_23c078f79e1b_19 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_23c078f79e1b_19 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_23c078f79e1b_19 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_23c078f79e1b_19 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
