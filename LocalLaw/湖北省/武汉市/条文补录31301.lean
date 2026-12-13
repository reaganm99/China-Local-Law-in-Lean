import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第十条（节选）　依照省有关规定
本地事项的依据条件与匹配结果
-/
def linked_6282b8a740fe_10 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "省" "规定" "依照" = some true))
theorem rule_6282b8a740fe_10 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6282b8a740fe_10 a v r = true ↔ a = true ∧ v = true ∧ (r "省" "规定" "依照" = some true) := by
  simp [linked_6282b8a740fe_10]
example : linked_6282b8a740fe_10 true true (fun _ _ _ => some true) = true := by decide
example : linked_6282b8a740fe_10 true true (fun _ _ _ => some false) = false := by decide
example : linked_6282b8a740fe_10 true true (fun _ _ _ => none) = false := by decide
example : linked_6282b8a740fe_10 false true (fun _ _ _ => some true) = false := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十三条（节选）　符合国家有关标准
本地事项的依据条件与匹配结果
-/
def linked_d0d85bf6baa2_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_d0d85bf6baa2_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_d0d85bf6baa2_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_d0d85bf6baa2_13]
example : linked_d0d85bf6baa2_13 true true (fun _ _ _ => some true) = true := by decide
example : linked_d0d85bf6baa2_13 true true (fun _ _ _ => some false) = false := by decide
example : linked_d0d85bf6baa2_13 true true (fun _ _ _ => none) = false := by decide
example : linked_d0d85bf6baa2_13 false true (fun _ _ _ => some true) = false := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第五十一条（节选）　执行国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_b34aa2023799_51 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "执行" = some true))
theorem rule_b34aa2023799_51 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_b34aa2023799_51 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "执行" = some true) := by
  simp [linked_b34aa2023799_51]
example : linked_b34aa2023799_51 true true (fun _ _ _ => some true) = true := by decide
example : linked_b34aa2023799_51 true true (fun _ _ _ => some false) = false := by decide
example : linked_b34aa2023799_51 true true (fun _ _ _ => none) = false := by decide
example : linked_b34aa2023799_51 false true (fun _ _ _ => some true) = false := by decide

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第十七条（节选）　符合国家标准
本地事项的依据条件与匹配结果
-/
def linked_6e3473c9354e_17 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_6e3473c9354e_17 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6e3473c9354e_17 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_6e3473c9354e_17]
example : linked_6e3473c9354e_17 true true (fun _ _ _ => some true) = true := by decide
example : linked_6e3473c9354e_17 true true (fun _ _ _ => some false) = false := by decide
example : linked_6e3473c9354e_17 true true (fun _ _ _ => none) = false := by decide
example : linked_6e3473c9354e_17 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
