import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十九条（节选）　及时处置
地方程序中的时间与方式要求
-/
def criteria_c9b994ca9f88_49 : List String := ["及时"]
def meets_c9b994ca9f88_49 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处置" == some true &&
    (criteria_c9b994ca9f88_49.all fun key => reviews "处置" key == some true)
theorem rule_c9b994ca9f88_49 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c9b994ca9f88_49 a s e r = true ↔ a = true ∧ s = true ∧ e "处置" = some true ∧
    ∀ k ∈ criteria_c9b994ca9f88_49, r "处置" k = some true := by
  simp [meets_c9b994ca9f88_49, List.all_eq_true, and_assoc]
example : meets_c9b994ca9f88_49 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c9b994ca9f88_49 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c9b994ca9f88_49 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_c9b994ca9f88_49 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_c9b994ca9f88_49 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十三条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_7f664a7cd69b_13 : List String := ["法律依据"]
def meets_7f664a7cd69b_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_7f664a7cd69b_13.all fun key => reviews "实行" key == some true)
theorem rule_7f664a7cd69b_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7f664a7cd69b_13 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_7f664a7cd69b_13, r "实行" k = some true := by
  simp [meets_7f664a7cd69b_13, List.all_eq_true, and_assoc]
example : meets_7f664a7cd69b_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7f664a7cd69b_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7f664a7cd69b_13 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_7f664a7cd69b_13 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_7f664a7cd69b_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二十一条（节选）　按照法定程序审查
地方分句中的行为和依据核对
-/
def criteria_bc4e25ffa328_21 : List String := ["遵循法定程序"]
def meets_bc4e25ffa328_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "审查" == some true &&
    (criteria_bc4e25ffa328_21.all fun key => reviews "审查" key == some true)
theorem rule_bc4e25ffa328_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_bc4e25ffa328_21 a s e r = true ↔ a = true ∧ s = true ∧ e "审查" = some true ∧
    ∀ k ∈ criteria_bc4e25ffa328_21, r "审查" k = some true := by
  simp [meets_bc4e25ffa328_21, List.all_eq_true, and_assoc]
example : meets_bc4e25ffa328_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_bc4e25ffa328_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_bc4e25ffa328_21 true true (fun _ => some true) (fun _ k => some (k != "遵循法定程序")) = false := by decide
example : meets_bc4e25ffa328_21 true true (fun _ => some true) (fun _ k => if k == "遵循法定程序" then none else some true) = false := by decide
example : meets_bc4e25ffa328_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二十一条（节选）　及时向社会发布
地方程序中的时间与方式要求
-/
def criteria_7e0768fe959d_21 : List String := ["及时", "面向社会"]
def meets_7e0768fe959d_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_7e0768fe959d_21.all fun key => reviews "发布" key == some true)
theorem rule_7e0768fe959d_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7e0768fe959d_21 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_7e0768fe959d_21, r "发布" k = some true := by
  simp [meets_7e0768fe959d_21, List.all_eq_true, and_assoc]
example : meets_7e0768fe959d_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7e0768fe959d_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7e0768fe959d_21 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_7e0768fe959d_21 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_7e0768fe959d_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第七十五条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_eec7fa385f1c_75 : List String := ["符合国家有关规定"]
def meets_eec7fa385f1c_75 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_eec7fa385f1c_75.all fun key => reviews "执行" key == some true)
theorem rule_eec7fa385f1c_75 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_eec7fa385f1c_75 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_eec7fa385f1c_75, r "执行" k = some true := by
  simp [meets_eec7fa385f1c_75, List.all_eq_true, and_assoc]
example : meets_eec7fa385f1c_75 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_eec7fa385f1c_75 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_eec7fa385f1c_75 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_eec7fa385f1c_75 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_eec7fa385f1c_75 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第二十二条（节选）　主动公布
地方程序中的时间与方式要求
-/
def criteria_c80fa973b298_22 : List String := ["主动"]
def meets_c80fa973b298_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_c80fa973b298_22.all fun key => reviews "公布" key == some true)
theorem rule_c80fa973b298_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c80fa973b298_22 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_c80fa973b298_22, r "公布" k = some true := by
  simp [meets_c80fa973b298_22, List.all_eq_true, and_assoc]
example : meets_c80fa973b298_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c80fa973b298_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c80fa973b298_22 true true (fun _ => some true) (fun _ k => some (k != "主动")) = false := by decide
example : meets_c80fa973b298_22 true true (fun _ => some true) (fun _ k => if k == "主动" then none else some true) = false := by decide
example : meets_c80fa973b298_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第十七条（节选）　及时向社会公开
地方程序中的时间与方式要求
-/
def criteria_2575c7f92102_17 : List String := ["及时", "面向社会"]
def meets_2575c7f92102_17 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_2575c7f92102_17.all fun key => reviews "公开" key == some true)
theorem rule_2575c7f92102_17 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2575c7f92102_17 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_2575c7f92102_17, r "公开" k = some true := by
  simp [meets_2575c7f92102_17, List.all_eq_true, and_assoc]
example : meets_2575c7f92102_17 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2575c7f92102_17 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2575c7f92102_17 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_2575c7f92102_17 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_2575c7f92102_17 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第二十三条（节选）　及时通知
地方程序中的时间与方式要求
-/
def criteria_9542cafb405c_23 : List String := ["及时"]
def meets_9542cafb405c_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通知" == some true &&
    (criteria_9542cafb405c_23.all fun key => reviews "通知" key == some true)
theorem rule_9542cafb405c_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9542cafb405c_23 a s e r = true ↔ a = true ∧ s = true ∧ e "通知" = some true ∧
    ∀ k ∈ criteria_9542cafb405c_23, r "通知" k = some true := by
  simp [meets_9542cafb405c_23, List.all_eq_true, and_assoc]
example : meets_9542cafb405c_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9542cafb405c_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9542cafb405c_23 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_9542cafb405c_23 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_9542cafb405c_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
