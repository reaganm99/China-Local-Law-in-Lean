import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_0c5515efa38c_50 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_0c5515efa38c_50 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0c5515efa38c_50 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_0c5515efa38c_50]
example : eligibleReference_0c5515efa38c_50 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0c5515efa38c_50 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0c5515efa38c_50 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0c5515efa38c_50 "法律" (fun _ _ => none) = false := by decide

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_c63def2813fc_38 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_c63def2813fc_38 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c63def2813fc_38 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c63def2813fc_38]
example : eligibleReference_c63def2813fc_38 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c63def2813fc_38 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c63def2813fc_38 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c63def2813fc_38 "法律" (fun _ _ => none) = false := by decide

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第三十条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_cec54cbf2876_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_cec54cbf2876_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cec54cbf2876_30 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_cec54cbf2876_30]
example : eligibleReference_cec54cbf2876_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cec54cbf2876_30 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cec54cbf2876_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cec54cbf2876_30 "法律" (fun _ _ => none) = false := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第五十七条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_a263785f8cf4_57 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_a263785f8cf4_57 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a263785f8cf4_57 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_a263785f8cf4_57]
example : eligibleReference_a263785f8cf4_57 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a263785f8cf4_57 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a263785f8cf4_57 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a263785f8cf4_57 "法律" (fun _ _ => none) = false := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第十八条（节选）　法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_0ff6f9b14ffd_18 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_0ff6f9b14ffd_18 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0ff6f9b14ffd_18 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0ff6f9b14ffd_18]
example : eligibleReference_0ff6f9b14ffd_18 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0ff6f9b14ffd_18 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_0ff6f9b14ffd_18 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0ff6f9b14ffd_18 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
