import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第二十六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_afc6089e8fc8_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_afc6089e8fc8_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_afc6089e8fc8_26 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_afc6089e8fc8_26]
example : eligibleReference_afc6089e8fc8_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_afc6089e8fc8_26 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_afc6089e8fc8_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_afc6089e8fc8_26 "法律" (fun _ _ => none) = false := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第二十七条（节选）　符合法律、法规
所引规范类别与依据范围
-/
def eligibleReference_5de143724a26_27 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "符合" = some true)
theorem rule_5de143724a26_27 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5de143724a26_27 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "符合" = some true := by simp [eligibleReference_5de143724a26_27]
example : eligibleReference_5de143724a26_27 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5de143724a26_27 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5de143724a26_27 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5de143724a26_27 "法律" (fun _ _ => none) = false := by decide

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第二十二条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_3c4888a1fbf9_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_3c4888a1fbf9_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3c4888a1fbf9_22 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_3c4888a1fbf9_22]
example : eligibleReference_3c4888a1fbf9_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3c4888a1fbf9_22 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3c4888a1fbf9_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3c4888a1fbf9_22 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
