import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十三条（节选）　按国家规定
本地事项的依据条件与匹配结果
-/
def linked_6af593f55ae3_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_6af593f55ae3_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6af593f55ae3_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_6af593f55ae3_13]
example : linked_6af593f55ae3_13 true true (fun _ _ _ => some true) = true := by decide
example : linked_6af593f55ae3_13 true true (fun _ _ _ => some false) = false := by decide
example : linked_6af593f55ae3_13 true true (fun _ _ _ => none) = false := by decide
example : linked_6af593f55ae3_13 false true (fun _ _ _ => some true) = false := by decide

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_91b31d7a41ce_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_91b31d7a41ce_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_91b31d7a41ce_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_91b31d7a41ce_18]
example : linked_91b31d7a41ce_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_91b31d7a41ce_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_91b31d7a41ce_18 true true (fun _ _ _ => none) = false := by decide
example : linked_91b31d7a41ce_18 false true (fun _ _ _ => some true) = false := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四十七条（节选）　依照国家规定
本地事项的依据条件与匹配结果
-/
def linked_25a3e998ed82_47 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_25a3e998ed82_47 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_25a3e998ed82_47 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_25a3e998ed82_47]
example : linked_25a3e998ed82_47 true true (fun _ _ _ => some true) = true := by decide
example : linked_25a3e998ed82_47 true true (fun _ _ _ => some false) = false := by decide
example : linked_25a3e998ed82_47 true true (fun _ _ _ => none) = false := by decide
example : linked_25a3e998ed82_47 false true (fun _ _ _ => some true) = false := by decide

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第十三条（节选）　符合国家标准
本地事项的依据条件与匹配结果
-/
def linked_470db5baf8b0_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_470db5baf8b0_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_470db5baf8b0_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_470db5baf8b0_13]
example : linked_470db5baf8b0_13 true true (fun _ _ _ => some true) = true := by decide
example : linked_470db5baf8b0_13 true true (fun _ _ _ => some false) = false := by decide
example : linked_470db5baf8b0_13 true true (fun _ _ _ => none) = false := by decide
example : linked_470db5baf8b0_13 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
