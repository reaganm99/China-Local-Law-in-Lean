import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_89fe06818301_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_89fe06818301_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_89fe06818301_31 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_89fe06818301_31]
example : eligibleReference_89fe06818301_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_89fe06818301_31 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_89fe06818301_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_89fe06818301_31 "法律" (fun _ _ => none) = false := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第六十五条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_30b2145e9465_65 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_30b2145e9465_65 (category : String) (result : String → String → Option Bool) :
    eligibleReference_30b2145e9465_65 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_30b2145e9465_65]
example : eligibleReference_30b2145e9465_65 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_30b2145e9465_65 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_30b2145e9465_65 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_30b2145e9465_65 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
