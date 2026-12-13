import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_07c7abefa00e_6 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_07c7abefa00e_6 (category : String) (result : String → String → Option Bool) :
    eligibleReference_07c7abefa00e_6 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_07c7abefa00e_6]
example : eligibleReference_07c7abefa00e_6 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_07c7abefa00e_6 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_07c7abefa00e_6 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_07c7abefa00e_6 "法律" (fun _ _ => none) = false := by decide

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第一条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_b889432c816e_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b889432c816e_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b889432c816e_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b889432c816e_1]
example : eligibleReference_b889432c816e_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b889432c816e_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b889432c816e_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b889432c816e_1 "法律" (fun _ _ => none) = false := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三十九条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_97e01ac587f5_39 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_97e01ac587f5_39 (category : String) (result : String → String → Option Bool) :
    eligibleReference_97e01ac587f5_39 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_97e01ac587f5_39]
example : eligibleReference_97e01ac587f5_39 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_97e01ac587f5_39 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_97e01ac587f5_39 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_97e01ac587f5_39 "法律" (fun _ _ => none) = false := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十四条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_f3c20823b84a_54 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_f3c20823b84a_54 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f3c20823b84a_54 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_f3c20823b84a_54]
example : eligibleReference_f3c20823b84a_54 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f3c20823b84a_54 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f3c20823b84a_54 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f3c20823b84a_54 "法律" (fun _ _ => none) = false := by decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第八条（节选）　依照法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_c7cf16e358ea_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "依照" = some true)
theorem rule_c7cf16e358ea_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c7cf16e358ea_8 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "依照" = some true := by simp [eligibleReference_c7cf16e358ea_8]
example : eligibleReference_c7cf16e358ea_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c7cf16e358ea_8 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_c7cf16e358ea_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c7cf16e358ea_8 "法律" (fun _ _ => none) = false := by decide

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第二十六条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_6da46b3c6fbf_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_6da46b3c6fbf_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6da46b3c6fbf_26 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_6da46b3c6fbf_26]
example : eligibleReference_6da46b3c6fbf_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6da46b3c6fbf_26 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6da46b3c6fbf_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6da46b3c6fbf_26 "法律" (fun _ _ => none) = false := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第四十一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_673cae17021f_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_673cae17021f_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_673cae17021f_41 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_673cae17021f_41]
example : eligibleReference_673cae17021f_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_673cae17021f_41 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_673cae17021f_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_673cae17021f_41 "法律" (fun _ _ => none) = false := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第四十条（节选）　依照法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_355d2b53d59e_40 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "依照" = some true)
theorem rule_355d2b53d59e_40 (category : String) (result : String → String → Option Bool) :
    eligibleReference_355d2b53d59e_40 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "依照" = some true := by simp [eligibleReference_355d2b53d59e_40]
example : eligibleReference_355d2b53d59e_40 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_355d2b53d59e_40 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_355d2b53d59e_40 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_355d2b53d59e_40 "法律" (fun _ _ => none) = false := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第十四条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_0c10d2f0eeb1_14 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0c10d2f0eeb1_14 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0c10d2f0eeb1_14 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0c10d2f0eeb1_14]
example : eligibleReference_0c10d2f0eeb1_14 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0c10d2f0eeb1_14 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0c10d2f0eeb1_14 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0c10d2f0eeb1_14 "法律" (fun _ _ => none) = false := by decide

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第三十六条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_485e4db4bdc5_36 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_485e4db4bdc5_36 (category : String) (result : String → String → Option Bool) :
    eligibleReference_485e4db4bdc5_36 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_485e4db4bdc5_36]
example : eligibleReference_485e4db4bdc5_36 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_485e4db4bdc5_36 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_485e4db4bdc5_36 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_485e4db4bdc5_36 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
