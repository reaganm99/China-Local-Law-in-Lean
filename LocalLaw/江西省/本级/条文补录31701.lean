import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第三十二条（节选）　法律、法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_9c6fca3bdf23_32 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "授权" = some true)
theorem rule_9c6fca3bdf23_32 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9c6fca3bdf23_32 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "授权" = some true := by simp [eligibleReference_9c6fca3bdf23_32]
example : eligibleReference_9c6fca3bdf23_32 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9c6fca3bdf23_32 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9c6fca3bdf23_32 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9c6fca3bdf23_32 "法律" (fun _ _ => none) = false := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ec49ceb88006_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ec49ceb88006_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ec49ceb88006_41 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ec49ceb88006_41]
example : eligibleReference_ec49ceb88006_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ec49ceb88006_41 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ec49ceb88006_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ec49ceb88006_41 "法律" (fun _ _ => none) = false := by decide

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第二十四条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_826a7469f3cf_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_826a7469f3cf_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_826a7469f3cf_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_826a7469f3cf_24]
example : eligibleReference_826a7469f3cf_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_826a7469f3cf_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_826a7469f3cf_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_826a7469f3cf_24 "法律" (fun _ _ => none) = false := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_4fc0fa2ae057_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_4fc0fa2ae057_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4fc0fa2ae057_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_4fc0fa2ae057_1]
example : eligibleReference_4fc0fa2ae057_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4fc0fa2ae057_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_4fc0fa2ae057_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4fc0fa2ae057_1 "法律" (fun _ _ => none) = false := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第四十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_da1a1e9ed21e_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_da1a1e9ed21e_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_da1a1e9ed21e_41 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_da1a1e9ed21e_41]
example : eligibleReference_da1a1e9ed21e_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_da1a1e9ed21e_41 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_da1a1e9ed21e_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_da1a1e9ed21e_41 "法律" (fun _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十五条（节选）　根据有关法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_db8c38cd5f79_15 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "根据有关" = some true)
theorem rule_db8c38cd5f79_15 (category : String) (result : String → String → Option Bool) :
    eligibleReference_db8c38cd5f79_15 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "根据有关" = some true := by simp [eligibleReference_db8c38cd5f79_15]
example : eligibleReference_db8c38cd5f79_15 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_db8c38cd5f79_15 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_db8c38cd5f79_15 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_db8c38cd5f79_15 "法律" (fun _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第二十四条（节选）　法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_f9cd050fb1b9_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_f9cd050fb1b9_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f9cd050fb1b9_24 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f9cd050fb1b9_24]
example : eligibleReference_f9cd050fb1b9_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f9cd050fb1b9_24 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_f9cd050fb1b9_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f9cd050fb1b9_24 "法律" (fun _ _ => none) = false := by decide

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_a044e6e804ab_38 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_a044e6e804ab_38 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a044e6e804ab_38 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a044e6e804ab_38]
example : eligibleReference_a044e6e804ab_38 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a044e6e804ab_38 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a044e6e804ab_38 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a044e6e804ab_38 "法律" (fun _ _ => none) = false := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第五十九条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_5d38638ae8f6_59 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_5d38638ae8f6_59 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5d38638ae8f6_59 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_5d38638ae8f6_59]
example : eligibleReference_5d38638ae8f6_59 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5d38638ae8f6_59 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5d38638ae8f6_59 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5d38638ae8f6_59 "法律" (fun _ _ => none) = false := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第三十一条（节选）　按照法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_7233263cad29_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "按照" = some true)
theorem rule_7233263cad29_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7233263cad29_31 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "按照" = some true := by simp [eligibleReference_7233263cad29_31]
example : eligibleReference_7233263cad29_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7233263cad29_31 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_7233263cad29_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7233263cad29_31 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
