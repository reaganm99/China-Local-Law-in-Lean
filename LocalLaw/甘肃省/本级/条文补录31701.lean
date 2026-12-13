import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第五十六条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_d2738782f38e_56 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_d2738782f38e_56 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d2738782f38e_56 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d2738782f38e_56]
example : eligibleReference_d2738782f38e_56 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d2738782f38e_56 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d2738782f38e_56 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d2738782f38e_56 "法律" (fun _ _ => none) = false := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十七条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_861fa29a8974_37 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_861fa29a8974_37 (category : String) (result : String → String → Option Bool) :
    eligibleReference_861fa29a8974_37 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_861fa29a8974_37]
example : eligibleReference_861fa29a8974_37 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_861fa29a8974_37 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_861fa29a8974_37 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_861fa29a8974_37 "法律" (fun _ _ => none) = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第三十三条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_633c78c6f876_33 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_633c78c6f876_33 (category : String) (result : String → String → Option Bool) :
    eligibleReference_633c78c6f876_33 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_633c78c6f876_33]
example : eligibleReference_633c78c6f876_33 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_633c78c6f876_33 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_633c78c6f876_33 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_633c78c6f876_33 "法律" (fun _ _ => none) = false := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第四十条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_2b94c47f8c63_40 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_2b94c47f8c63_40 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2b94c47f8c63_40 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_2b94c47f8c63_40]
example : eligibleReference_2b94c47f8c63_40 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2b94c47f8c63_40 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2b94c47f8c63_40 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2b94c47f8c63_40 "法律" (fun _ _ => none) = false := by decide

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十八条（节选）　依照法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_1fd4b000f950_28 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "依照" = some true)
theorem rule_1fd4b000f950_28 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1fd4b000f950_28 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "依照" = some true := by simp [eligibleReference_1fd4b000f950_28]
example : eligibleReference_1fd4b000f950_28 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1fd4b000f950_28 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1fd4b000f950_28 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1fd4b000f950_28 "法律" (fun _ _ => none) = false := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第二十四条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_7331dedaea1a_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_7331dedaea1a_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7331dedaea1a_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_7331dedaea1a_24]
example : eligibleReference_7331dedaea1a_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7331dedaea1a_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_7331dedaea1a_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7331dedaea1a_24 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
