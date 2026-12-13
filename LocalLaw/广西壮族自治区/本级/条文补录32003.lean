import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_46bc5766f329_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_46bc5766f329_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_46bc5766f329_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_46bc5766f329_1]
example : eligibleReference_46bc5766f329_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_46bc5766f329_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_46bc5766f329_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_46bc5766f329_1 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第二十三条（节选）　按照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_46bc5766f329_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true)
theorem rule_46bc5766f329_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_46bc5766f329_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true := by simp [eligibleReference_46bc5766f329_23]
example : eligibleReference_46bc5766f329_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_46bc5766f329_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_46bc5766f329_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_46bc5766f329_23 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第四十三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_46bc5766f329_43 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_46bc5766f329_43 (category : String) (result : String → String → Option Bool) :
    eligibleReference_46bc5766f329_43 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_46bc5766f329_43]
example : eligibleReference_46bc5766f329_43 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_46bc5766f329_43 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_46bc5766f329_43 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_46bc5766f329_43 "法律" (fun _ _ => none) = false := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_50dd268ac7a5_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_50dd268ac7a5_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_50dd268ac7a5_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_50dd268ac7a5_1]
example : eligibleReference_50dd268ac7a5_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_50dd268ac7a5_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_50dd268ac7a5_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_50dd268ac7a5_1 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
