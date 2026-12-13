import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第三十五条（节选）　法律、法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_eea03cf3f952_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "授权" = some true)
theorem rule_eea03cf3f952_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_eea03cf3f952_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "授权" = some true := by simp [eligibleReference_eea03cf3f952_35]
example : eligibleReference_eea03cf3f952_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_eea03cf3f952_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_eea03cf3f952_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_eea03cf3f952_35 "法律" (fun _ _ => none) = false := by decide

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十一条（节选）　按照法律、法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_88e8154fb0b1_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "按照" = some true)
theorem rule_88e8154fb0b1_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_88e8154fb0b1_41 category result = true ↔ category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "按照" = some true := by simp [eligibleReference_88e8154fb0b1_41]
example : eligibleReference_88e8154fb0b1_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_88e8154fb0b1_41 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_88e8154fb0b1_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_88e8154fb0b1_41 "法律" (fun _ _ => none) = false := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第七十八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_d0d85bf6baa2_78 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d0d85bf6baa2_78 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d0d85bf6baa2_78 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d0d85bf6baa2_78]
example : eligibleReference_d0d85bf6baa2_78 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d0d85bf6baa2_78 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d0d85bf6baa2_78 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d0d85bf6baa2_78 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
