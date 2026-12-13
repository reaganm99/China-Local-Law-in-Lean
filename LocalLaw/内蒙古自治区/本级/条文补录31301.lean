import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第三十八条（节选）　按照自治区有关规定
本地事项的依据条件与匹配结果
-/
def linked_ee63266b09b3_38 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "自治区" "规定" "按照" = some true))
theorem rule_ee63266b09b3_38 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ee63266b09b3_38 a v r = true ↔ a = true ∧ v = true ∧ (r "自治区" "规定" "按照" = some true) := by
  simp [linked_ee63266b09b3_38]
example : linked_ee63266b09b3_38 true true (fun _ _ _ => some true) = true := by decide
example : linked_ee63266b09b3_38 true true (fun _ _ _ => some false) = false := by decide
example : linked_ee63266b09b3_38 true true (fun _ _ _ => none) = false := by decide
example : linked_ee63266b09b3_38 false true (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十二条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_44d81e1be872_12 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_44d81e1be872_12 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_44d81e1be872_12 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_44d81e1be872_12]
example : linked_44d81e1be872_12 true true (fun _ _ _ => some true) = true := by decide
example : linked_44d81e1be872_12 true true (fun _ _ _ => some false) = false := by decide
example : linked_44d81e1be872_12 true true (fun _ _ _ => none) = false := by decide
example : linked_44d81e1be872_12 false true (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十四条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_44d81e1be872_14 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_44d81e1be872_14 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_44d81e1be872_14 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_44d81e1be872_14]
example : linked_44d81e1be872_14 true true (fun _ _ _ => some true) = true := by decide
example : linked_44d81e1be872_14 true true (fun _ _ _ => some false) = false := by decide
example : linked_44d81e1be872_14 true true (fun _ _ _ => none) = false := by decide
example : linked_44d81e1be872_14 false true (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第十六条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_f1006d1b24f5_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_f1006d1b24f5_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_f1006d1b24f5_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_f1006d1b24f5_16]
example : linked_f1006d1b24f5_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_f1006d1b24f5_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_f1006d1b24f5_16 true true (fun _ _ _ => none) = false := by decide
example : linked_f1006d1b24f5_16 false true (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十三条（节选）　按照国家标准、行业标准
两类标准或规定的适用分支
-/
def linked_f1006d1b24f5_33 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "按照" = some true ∧ r "行业" "标准" "按照" = some true))
theorem rule_f1006d1b24f5_33 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_f1006d1b24f5_33 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "按照" = some true ∧ r "行业" "标准" "按照" = some true) := by
  simp [linked_f1006d1b24f5_33]
example : linked_f1006d1b24f5_33 true true (fun _ _ _ => some true) = true := by decide
example : linked_f1006d1b24f5_33 true true (fun _ _ _ => some false) = false := by decide
example : linked_f1006d1b24f5_33 true true (fun _ _ _ => none) = false := by decide
example : linked_f1006d1b24f5_33 false true (fun _ _ _ => some true) = false := by decide
example : linked_f1006d1b24f5_33 true true (fun s _ _ => if s == "国家" then some true else none) = false := by decide

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第十一条（节选）　按照国家相关要求
本地事项的依据条件与匹配结果
-/
def linked_a1bf5b9fc344_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "要求" "按照" = some true))
theorem rule_a1bf5b9fc344_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_a1bf5b9fc344_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "要求" "按照" = some true) := by
  simp [linked_a1bf5b9fc344_11]
example : linked_a1bf5b9fc344_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_a1bf5b9fc344_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_a1bf5b9fc344_11 true true (fun _ _ _ => none) = false := by decide
example : linked_a1bf5b9fc344_11 false true (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第十七条（节选）　按照自治区有关规定
本地事项的依据条件与匹配结果
-/
def linked_6d56e5c5938b_17 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "自治区" "规定" "按照" = some true))
theorem rule_6d56e5c5938b_17 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6d56e5c5938b_17 a v r = true ↔ a = true ∧ v = true ∧ (r "自治区" "规定" "按照" = some true) := by
  simp [linked_6d56e5c5938b_17]
example : linked_6d56e5c5938b_17 true true (fun _ _ _ => some true) = true := by decide
example : linked_6d56e5c5938b_17 true true (fun _ _ _ => some false) = false := by decide
example : linked_6d56e5c5938b_17 true true (fun _ _ _ => none) = false := by decide
example : linked_6d56e5c5938b_17 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
