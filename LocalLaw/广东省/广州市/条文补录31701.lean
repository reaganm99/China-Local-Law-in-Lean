import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四十五条（节选）　法律、法规另有规定
不同规范层级中的特别规定
-/
def eligibleReference_ee33a9bef93f_45 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "另有规定" = some true)
theorem rule_ee33a9bef93f_45 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ee33a9bef93f_45 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "另有规定" = some true := by simp [eligibleReference_ee33a9bef93f_45]
example : eligibleReference_ee33a9bef93f_45 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ee33a9bef93f_45 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ee33a9bef93f_45 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ee33a9bef93f_45 "法律" (fun _ _ => none) = false := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第二十六条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_bf1f06d0e7b9_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_bf1f06d0e7b9_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_bf1f06d0e7b9_26 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_bf1f06d0e7b9_26]
example : eligibleReference_bf1f06d0e7b9_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_bf1f06d0e7b9_26 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_bf1f06d0e7b9_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_bf1f06d0e7b9_26 "法律" (fun _ _ => none) = false := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第二十三条（节选）　法律、法规另有规定
不同规范层级中的特别规定
-/
def eligibleReference_05334fdfe300_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "另有规定" = some true)
theorem rule_05334fdfe300_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_05334fdfe300_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "另有规定" = some true := by simp [eligibleReference_05334fdfe300_23]
example : eligibleReference_05334fdfe300_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_05334fdfe300_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_05334fdfe300_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_05334fdfe300_23 "法律" (fun _ _ => none) = false := by decide

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第三十五条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_a50098e4f01b_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_a50098e4f01b_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a50098e4f01b_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_a50098e4f01b_35]
example : eligibleReference_a50098e4f01b_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a50098e4f01b_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a50098e4f01b_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a50098e4f01b_35 "法律" (fun _ _ => none) = false := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三十条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_6b7cfa451e48_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_6b7cfa451e48_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6b7cfa451e48_30 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_6b7cfa451e48_30]
example : eligibleReference_6b7cfa451e48_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6b7cfa451e48_30 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6b7cfa451e48_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6b7cfa451e48_30 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
