import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《辽宁省实施资源税法授权事项的方案》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50
原文节选
第八条（节选）　按照国家相关规定
本地事项的依据条件与匹配结果
-/
def linked_b2a3ffcb0c1a_8 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_b2a3ffcb0c1a_8 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_b2a3ffcb0c1a_8 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_b2a3ffcb0c1a_8]
example : linked_b2a3ffcb0c1a_8 true true (fun _ _ _ => some true) = true := by decide
example : linked_b2a3ffcb0c1a_8 true true (fun _ _ _ => some false) = false := by decide
example : linked_b2a3ffcb0c1a_8 true true (fun _ _ _ => none) = false := by decide
example : linked_b2a3ffcb0c1a_8 false true (fun _ _ _ => some true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_a57b32c2d1d4_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_a57b32c2d1d4_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_a57b32c2d1d4_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_a57b32c2d1d4_18]
example : linked_a57b32c2d1d4_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_a57b32c2d1d4_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_a57b32c2d1d4_18 true true (fun _ _ _ => none) = false := by decide
example : linked_a57b32c2d1d4_18 false true (fun _ _ _ => some true) = false := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第十七条（节选）　符合国家相关规定
本地事项的依据条件与匹配结果
-/
def linked_cbdfd8f27e8b_17 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_cbdfd8f27e8b_17 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_cbdfd8f27e8b_17 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_cbdfd8f27e8b_17]
example : linked_cbdfd8f27e8b_17 true true (fun _ _ _ => some true) = true := by decide
example : linked_cbdfd8f27e8b_17 true true (fun _ _ _ => some false) = false := by decide
example : linked_cbdfd8f27e8b_17 true true (fun _ _ _ => none) = false := by decide
example : linked_cbdfd8f27e8b_17 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
