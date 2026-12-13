import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第二十四条（节选）　法律、法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_375bd5577111_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "授权" = some true)
theorem rule_375bd5577111_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_375bd5577111_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "授权" = some true := by simp [eligibleReference_375bd5577111_24]
example : eligibleReference_375bd5577111_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_375bd5577111_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_375bd5577111_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_375bd5577111_24 "法律" (fun _ _ => none) = false := by decide

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第二十三条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_21c924dc56f4_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_21c924dc56f4_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_21c924dc56f4_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_21c924dc56f4_23]
example : eligibleReference_21c924dc56f4_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_21c924dc56f4_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_21c924dc56f4_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_21c924dc56f4_23 "法律" (fun _ _ => none) = false := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第七条（节选）　依照法律、法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_3a8f10ad27ae_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "依照" = some true)
theorem rule_3a8f10ad27ae_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3a8f10ad27ae_7 category result = true ↔ category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "依照" = some true := by simp [eligibleReference_3a8f10ad27ae_7]
example : eligibleReference_3a8f10ad27ae_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3a8f10ad27ae_7 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_3a8f10ad27ae_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3a8f10ad27ae_7 "法律" (fun _ _ => none) = false := by decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第十条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_7eb5d47f2ead_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_7eb5d47f2ead_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7eb5d47f2ead_10 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_7eb5d47f2ead_10]
example : eligibleReference_7eb5d47f2ead_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7eb5d47f2ead_10 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_7eb5d47f2ead_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7eb5d47f2ead_10 "法律" (fun _ _ => none) = false := by decide

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第十九条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_a376b6d26471_19 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_a376b6d26471_19 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a376b6d26471_19 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a376b6d26471_19]
example : eligibleReference_a376b6d26471_19 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a376b6d26471_19 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a376b6d26471_19 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a376b6d26471_19 "法律" (fun _ _ => none) = false := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第三十六条（节选）　符合法律、法规
所引规范类别与依据范围
-/
def eligibleReference_299b4f41a4cb_36 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "符合" = some true)
theorem rule_299b4f41a4cb_36 (category : String) (result : String → String → Option Bool) :
    eligibleReference_299b4f41a4cb_36 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "符合" = some true := by simp [eligibleReference_299b4f41a4cb_36]
example : eligibleReference_299b4f41a4cb_36 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_299b4f41a4cb_36 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_299b4f41a4cb_36 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_299b4f41a4cb_36 "法律" (fun _ _ => none) = false := by decide

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第三十三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b4b156ea0d40_33 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b4b156ea0d40_33 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b4b156ea0d40_33 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b4b156ea0d40_33]
example : eligibleReference_b4b156ea0d40_33 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b4b156ea0d40_33 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b4b156ea0d40_33 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b4b156ea0d40_33 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
