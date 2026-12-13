import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十三条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_aa984d44aca1_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_aa984d44aca1_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_aa984d44aca1_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_aa984d44aca1_23]
example : eligibleReference_aa984d44aca1_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa984d44aca1_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_aa984d44aca1_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_aa984d44aca1_23 "法律" (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_3bcca7453f14_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_3bcca7453f14_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3bcca7453f14_31 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_3bcca7453f14_31]
example : eligibleReference_3bcca7453f14_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3bcca7453f14_31 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3bcca7453f14_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3bcca7453f14_31 "法律" (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_8f7023be3ad0_38 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_8f7023be3ad0_38 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8f7023be3ad0_38 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8f7023be3ad0_38]
example : eligibleReference_8f7023be3ad0_38 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8f7023be3ad0_38 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8f7023be3ad0_38 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8f7023be3ad0_38 "法律" (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第八条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_26f009961dfc_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_26f009961dfc_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_26f009961dfc_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_26f009961dfc_8]
example : eligibleReference_26f009961dfc_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_26f009961dfc_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_26f009961dfc_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_26f009961dfc_8 "法律" (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_165598f092ac_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_165598f092ac_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_165598f092ac_10 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_165598f092ac_10]
example : eligibleReference_165598f092ac_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_165598f092ac_10 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_165598f092ac_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_165598f092ac_10 "法律" (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_e7c441122edf_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_e7c441122edf_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e7c441122edf_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e7c441122edf_1]
example : eligibleReference_e7c441122edf_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e7c441122edf_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e7c441122edf_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e7c441122edf_1 "法律" (fun _ _ => none) = false := by decide

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十四条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_73080d1649fa_34 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_73080d1649fa_34 (category : String) (result : String → String → Option Bool) :
    eligibleReference_73080d1649fa_34 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_73080d1649fa_34]
example : eligibleReference_73080d1649fa_34 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_73080d1649fa_34 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_73080d1649fa_34 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_73080d1649fa_34 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
