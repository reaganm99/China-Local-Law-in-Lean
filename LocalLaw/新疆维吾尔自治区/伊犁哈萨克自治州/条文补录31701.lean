import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十八条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_d069bc92b48a_38 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_d069bc92b48a_38 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d069bc92b48a_38 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_d069bc92b48a_38]
example : eligibleReference_d069bc92b48a_38 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d069bc92b48a_38 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d069bc92b48a_38 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d069bc92b48a_38 "法律" (fun _ _ => none) = false := by decide

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第二十五条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_9a4910c22a0c_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_9a4910c22a0c_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9a4910c22a0c_25 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_9a4910c22a0c_25]
example : eligibleReference_9a4910c22a0c_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a4910c22a0c_25 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9a4910c22a0c_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9a4910c22a0c_25 "法律" (fun _ _ => none) = false := by decide

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第三十六条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_8b92641bdabe_36 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_8b92641bdabe_36 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8b92641bdabe_36 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_8b92641bdabe_36]
example : eligibleReference_8b92641bdabe_36 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8b92641bdabe_36 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8b92641bdabe_36 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8b92641bdabe_36 "法律" (fun _ _ => none) = false := by decide

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第二十二条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_11aac358acc0_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_11aac358acc0_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_11aac358acc0_22 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_11aac358acc0_22]
example : eligibleReference_11aac358acc0_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_11aac358acc0_22 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_11aac358acc0_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_11aac358acc0_22 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
