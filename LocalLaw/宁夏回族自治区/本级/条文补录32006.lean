import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第八条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d3b9d52bebc2_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_d3b9d52bebc2_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d3b9d52bebc2_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_d3b9d52bebc2_8]
example : eligibleReference_d3b9d52bebc2_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d3b9d52bebc2_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d3b9d52bebc2_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d3b9d52bebc2_8 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
