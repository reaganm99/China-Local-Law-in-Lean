import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第五条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_1f71c0aa5ab6_5 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_1f71c0aa5ab6_5 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1f71c0aa5ab6_5 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1f71c0aa5ab6_5]
example : eligibleReference_1f71c0aa5ab6_5 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1f71c0aa5ab6_5 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1f71c0aa5ab6_5 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1f71c0aa5ab6_5 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第二十二条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_1f71c0aa5ab6_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_1f71c0aa5ab6_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1f71c0aa5ab6_22 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1f71c0aa5ab6_22]
example : eligibleReference_1f71c0aa5ab6_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1f71c0aa5ab6_22 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1f71c0aa5ab6_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1f71c0aa5ab6_22 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_93bd5f27463b_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_93bd5f27463b_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_93bd5f27463b_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_93bd5f27463b_1]
example : eligibleReference_93bd5f27463b_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_93bd5f27463b_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_93bd5f27463b_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_93bd5f27463b_1 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
