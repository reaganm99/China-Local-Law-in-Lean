import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第三十八条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_6678eb062d16_38 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_6678eb062d16_38 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6678eb062d16_38 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_6678eb062d16_38]
example : eligibleReference_6678eb062d16_38 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6678eb062d16_38 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6678eb062d16_38 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6678eb062d16_38 "法律" (fun _ _ => none) = false := by decide

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十九条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_f3e718aa6b43_29 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_f3e718aa6b43_29 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f3e718aa6b43_29 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_f3e718aa6b43_29]
example : eligibleReference_f3e718aa6b43_29 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f3e718aa6b43_29 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f3e718aa6b43_29 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f3e718aa6b43_29 "法律" (fun _ _ => none) = false := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第四十二条（节选）　违反法律、法规
所引规范类别与依据范围
-/
def eligibleReference_0ff0fc08b1af_42 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_0ff0fc08b1af_42 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0ff0fc08b1af_42 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_0ff0fc08b1af_42]
example : eligibleReference_0ff0fc08b1af_42 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0ff0fc08b1af_42 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0ff0fc08b1af_42 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0ff0fc08b1af_42 "法律" (fun _ _ => none) = false := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第三十五条（节选）　依据有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ae5cdf40cfd9_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依据有关" = some true)
theorem rule_ae5cdf40cfd9_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ae5cdf40cfd9_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依据有关" = some true := by simp [eligibleReference_ae5cdf40cfd9_35]
example : eligibleReference_ae5cdf40cfd9_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ae5cdf40cfd9_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ae5cdf40cfd9_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ae5cdf40cfd9_35 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
