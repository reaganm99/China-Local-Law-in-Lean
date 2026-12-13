import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《重庆市军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
原文节选
第十一条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_4f5cb70ea65d_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_4f5cb70ea65d_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4f5cb70ea65d_11 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_4f5cb70ea65d_11]
example : eligibleReference_4f5cb70ea65d_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4f5cb70ea65d_11 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_4f5cb70ea65d_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4f5cb70ea65d_11 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第八条（节选）　依照有关法律、法规和本条例
所引规范类别与依据范围
-/
def eligibleReference_ea413b64fcc3_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "本条例"] ∧ result category "依照有关" = some true)
theorem rule_ea413b64fcc3_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ea413b64fcc3_8 category result = true ↔ category ∈ ["法律", "法规", "本条例"] ∧ result category "依照有关" = some true := by simp [eligibleReference_ea413b64fcc3_8]
example : eligibleReference_ea413b64fcc3_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ea413b64fcc3_8 "本条例" (fun _ _ => some true) = true := by decide
example : eligibleReference_ea413b64fcc3_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ea413b64fcc3_8 "法律" (fun _ _ => none) = false := by decide

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第十七条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_ea413b64fcc3_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ea413b64fcc3_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ea413b64fcc3_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ea413b64fcc3_17]
example : eligibleReference_ea413b64fcc3_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ea413b64fcc3_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ea413b64fcc3_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ea413b64fcc3_17 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
