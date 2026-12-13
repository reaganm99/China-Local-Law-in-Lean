import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十七条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_1ea097c8c981_37 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_1ea097c8c981_37 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_1ea097c8c981_37 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_1ea097c8c981_37]
example : linked_1ea097c8c981_37 true true (fun _ _ _ => some true) = true := by decide
example : linked_1ea097c8c981_37 true true (fun _ _ _ => some false) = false := by decide
example : linked_1ea097c8c981_37 true true (fun _ _ _ => none) = false := by decide
example : linked_1ea097c8c981_37 false true (fun _ _ _ => some true) = false := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第六十一条（节选）　按照国家相关规定
本地事项的依据条件与匹配结果
-/
def linked_763c0c26e42b_61 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_763c0c26e42b_61 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_763c0c26e42b_61 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_763c0c26e42b_61]
example : linked_763c0c26e42b_61 true true (fun _ _ _ => some true) = true := by decide
example : linked_763c0c26e42b_61 true true (fun _ _ _ => some false) = false := by decide
example : linked_763c0c26e42b_61 true true (fun _ _ _ => none) = false := by decide
example : linked_763c0c26e42b_61 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
