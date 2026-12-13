import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_956a310048d6_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_956a310048d6_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_956a310048d6_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_956a310048d6_1]
example : eligibleReference_956a310048d6_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_956a310048d6_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_956a310048d6_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_956a310048d6_1 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第二十四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_956a310048d6_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_956a310048d6_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_956a310048d6_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_956a310048d6_24]
example : eligibleReference_956a310048d6_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_956a310048d6_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_956a310048d6_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_956a310048d6_24 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第九条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_828322b7f24b_9 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_828322b7f24b_9 (category : String) (result : String → String → Option Bool) :
    eligibleReference_828322b7f24b_9 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_828322b7f24b_9]
example : eligibleReference_828322b7f24b_9 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_828322b7f24b_9 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_828322b7f24b_9 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_828322b7f24b_9 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b125842349c3_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b125842349c3_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b125842349c3_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b125842349c3_1]
example : eligibleReference_b125842349c3_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b125842349c3_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b125842349c3_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b125842349c3_1 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b125842349c3_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b125842349c3_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b125842349c3_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b125842349c3_8]
example : eligibleReference_b125842349c3_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b125842349c3_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b125842349c3_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b125842349c3_8 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_44d0d7093bf8_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_44d0d7093bf8_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_44d0d7093bf8_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_44d0d7093bf8_1]
example : eligibleReference_44d0d7093bf8_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_44d0d7093bf8_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_44d0d7093bf8_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_44d0d7093bf8_1 "法律" (fun _ _ => none) = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_44d0d7093bf8_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_44d0d7093bf8_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_44d0d7093bf8_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_44d0d7093bf8_6]
example : eligibleReference_44d0d7093bf8_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_44d0d7093bf8_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_44d0d7093bf8_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_44d0d7093bf8_6 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
