import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第十七条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_9b878f7b56ad_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_9b878f7b56ad_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9b878f7b56ad_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_9b878f7b56ad_17]
example : eligibleReference_9b878f7b56ad_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9b878f7b56ad_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9b878f7b56ad_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9b878f7b56ad_17 "法律" (fun _ _ => none) = false := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第四十三条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_c6df7d35eabf_43 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_c6df7d35eabf_43 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c6df7d35eabf_43 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c6df7d35eabf_43]
example : eligibleReference_c6df7d35eabf_43 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c6df7d35eabf_43 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c6df7d35eabf_43 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c6df7d35eabf_43 "法律" (fun _ _ => none) = false := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第四十三条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_a0e88c5e36be_43 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_a0e88c5e36be_43 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a0e88c5e36be_43 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_a0e88c5e36be_43]
example : eligibleReference_a0e88c5e36be_43 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a0e88c5e36be_43 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a0e88c5e36be_43 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a0e88c5e36be_43 "法律" (fun _ _ => none) = false := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第四十九条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d30e0f7c973c_49 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d30e0f7c973c_49 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d30e0f7c973c_49 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d30e0f7c973c_49]
example : eligibleReference_d30e0f7c973c_49 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d30e0f7c973c_49 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d30e0f7c973c_49 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d30e0f7c973c_49 "法律" (fun _ _ => none) = false := by decide

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第六十一条（节选）　法律或者行政法规
所引规范类别与依据范围
-/
def eligibleReference_3f085cebdfae_61 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_3f085cebdfae_61 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3f085cebdfae_61 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_3f085cebdfae_61]
example : eligibleReference_3f085cebdfae_61 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3f085cebdfae_61 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3f085cebdfae_61 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3f085cebdfae_61 "法律" (fun _ _ => none) = false := by decide

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二十条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_898ca07b41fa_20 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_898ca07b41fa_20 (category : String) (result : String → String → Option Bool) :
    eligibleReference_898ca07b41fa_20 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_898ca07b41fa_20]
example : eligibleReference_898ca07b41fa_20 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_898ca07b41fa_20 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_898ca07b41fa_20 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_898ca07b41fa_20 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
