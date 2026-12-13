import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_563c5e062326_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_563c5e062326_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_563c5e062326_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_563c5e062326_1]
example : eligibleReference_563c5e062326_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_563c5e062326_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_563c5e062326_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_563c5e062326_1 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第六条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_563c5e062326_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_563c5e062326_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_563c5e062326_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_563c5e062326_6]
example : eligibleReference_563c5e062326_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_563c5e062326_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_563c5e062326_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_563c5e062326_6 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第七条（节选）　依照有关法律、法规和本条例
所引规范类别与依据范围
-/
def eligibleReference_3954124550da_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "本条例"] ∧ result category "依照有关" = some true)
theorem rule_3954124550da_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3954124550da_7 category result = true ↔ category ∈ ["法律", "法规", "本条例"] ∧ result category "依照有关" = some true := by simp [eligibleReference_3954124550da_7]
example : eligibleReference_3954124550da_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3954124550da_7 "本条例" (fun _ _ => some true) = true := by decide
example : eligibleReference_3954124550da_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3954124550da_7 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_51d89eaec1fd_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_51d89eaec1fd_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_51d89eaec1fd_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_51d89eaec1fd_1]
example : eligibleReference_51d89eaec1fd_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_51d89eaec1fd_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_51d89eaec1fd_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_51d89eaec1fd_1 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第三十六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_51d89eaec1fd_36 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_51d89eaec1fd_36 (category : String) (result : String → String → Option Bool) :
    eligibleReference_51d89eaec1fd_36 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_51d89eaec1fd_36]
example : eligibleReference_51d89eaec1fd_36 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_51d89eaec1fd_36 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_51d89eaec1fd_36 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_51d89eaec1fd_36 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_3c2745aeaba3_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_3c2745aeaba3_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3c2745aeaba3_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_3c2745aeaba3_1]
example : eligibleReference_3c2745aeaba3_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3c2745aeaba3_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3c2745aeaba3_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3c2745aeaba3_1 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
