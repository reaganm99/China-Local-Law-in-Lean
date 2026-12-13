import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_2734ba00ba2a_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_2734ba00ba2a_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2734ba00ba2a_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_2734ba00ba2a_1]
example : eligibleReference_2734ba00ba2a_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2734ba00ba2a_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2734ba00ba2a_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2734ba00ba2a_1 "法律" (fun _ _ => none) = false := by decide

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_3aff882d0371_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_3aff882d0371_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3aff882d0371_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_3aff882d0371_1]
example : eligibleReference_3aff882d0371_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3aff882d0371_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3aff882d0371_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3aff882d0371_1 "法律" (fun _ _ => none) = false := by decide

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第十二条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_3aff882d0371_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_3aff882d0371_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3aff882d0371_12 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_3aff882d0371_12]
example : eligibleReference_3aff882d0371_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3aff882d0371_12 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3aff882d0371_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3aff882d0371_12 "法律" (fun _ _ => none) = false := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_32913db28e93_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_32913db28e93_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_32913db28e93_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_32913db28e93_1]
example : eligibleReference_32913db28e93_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_32913db28e93_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_32913db28e93_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_32913db28e93_1 "法律" (fun _ _ => none) = false := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第十条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_32913db28e93_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_32913db28e93_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_32913db28e93_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_32913db28e93_10]
example : eligibleReference_32913db28e93_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_32913db28e93_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_32913db28e93_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_32913db28e93_10 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
