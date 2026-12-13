import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第十六条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_e7856c8760e3_16 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_e7856c8760e3_16 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e7856c8760e3_16 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_e7856c8760e3_16]
example : eligibleReference_e7856c8760e3_16 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e7856c8760e3_16 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e7856c8760e3_16 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e7856c8760e3_16 "法律" (fun _ _ => none) = false := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第八条（节选）　依据法律、法规及本条例
所引规范类别与依据范围
-/
def eligibleReference_d8f27f9cc890_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "本条例"] ∧ result category "依据" = some true)
theorem rule_d8f27f9cc890_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d8f27f9cc890_8 category result = true ↔ category ∈ ["法律", "法规", "本条例"] ∧ result category "依据" = some true := by simp [eligibleReference_d8f27f9cc890_8]
example : eligibleReference_d8f27f9cc890_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d8f27f9cc890_8 "本条例" (fun _ _ => some true) = true := by decide
example : eligibleReference_d8f27f9cc890_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d8f27f9cc890_8 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
