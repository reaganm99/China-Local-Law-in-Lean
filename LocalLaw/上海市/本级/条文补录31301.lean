import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第五十九条（节选）　按照国家相关规定
本地事项的依据条件与匹配结果
-/
def linked_bd4abe27c286_59 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_bd4abe27c286_59 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_bd4abe27c286_59 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_bd4abe27c286_59]
example : linked_bd4abe27c286_59 true true (fun _ _ _ => some true) = true := by decide
example : linked_bd4abe27c286_59 true true (fun _ _ _ => some false) = false := by decide
example : linked_bd4abe27c286_59 true true (fun _ _ _ => none) = false := by decide
example : linked_bd4abe27c286_59 false true (fun _ _ _ => some true) = false := by decide

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第十一条（节选）　根据国家规定
本地事项的依据条件与匹配结果
-/
def linked_c9d2e14e3855_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "根据" = some true))
theorem rule_c9d2e14e3855_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_c9d2e14e3855_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "根据" = some true) := by
  simp [linked_c9d2e14e3855_11]
example : linked_c9d2e14e3855_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_c9d2e14e3855_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_c9d2e14e3855_11 true true (fun _ _ _ => none) = false := by decide
example : linked_c9d2e14e3855_11 false true (fun _ _ _ => some true) = false := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十五条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_7fa2c991aff9_35 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_7fa2c991aff9_35 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_7fa2c991aff9_35 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_7fa2c991aff9_35]
example : linked_7fa2c991aff9_35 true true (fun _ _ _ => some true) = true := by decide
example : linked_7fa2c991aff9_35 true true (fun _ _ _ => some false) = false := by decide
example : linked_7fa2c991aff9_35 true true (fun _ _ _ => none) = false := by decide
example : linked_7fa2c991aff9_35 false true (fun _ _ _ => some true) = false := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第四十四条（节选）　按照国家的有关规定
本地事项的依据条件与匹配结果
-/
def linked_7fa2c991aff9_44 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_7fa2c991aff9_44 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_7fa2c991aff9_44 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_7fa2c991aff9_44]
example : linked_7fa2c991aff9_44 true true (fun _ _ _ => some true) = true := by decide
example : linked_7fa2c991aff9_44 true true (fun _ _ _ => some false) = false := by decide
example : linked_7fa2c991aff9_44 true true (fun _ _ _ => none) = false := by decide
example : linked_7fa2c991aff9_44 false true (fun _ _ _ => some true) = false := by decide

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十三条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_0b9a2e7e1cb4_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_0b9a2e7e1cb4_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0b9a2e7e1cb4_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_0b9a2e7e1cb4_13]
example : linked_0b9a2e7e1cb4_13 true true (fun _ _ _ => some true) = true := by decide
example : linked_0b9a2e7e1cb4_13 true true (fun _ _ _ => some false) = false := by decide
example : linked_0b9a2e7e1cb4_13 true true (fun _ _ _ => none) = false := by decide
example : linked_0b9a2e7e1cb4_13 false true (fun _ _ _ => some true) = false := by decide

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_cfdad18b2283_38 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_cfdad18b2283_38 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_cfdad18b2283_38 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_cfdad18b2283_38]
example : linked_cfdad18b2283_38 true true (fun _ _ _ => some true) = true := by decide
example : linked_cfdad18b2283_38 true true (fun _ _ _ => some false) = false := by decide
example : linked_cfdad18b2283_38 true true (fun _ _ _ => none) = false := by decide
example : linked_cfdad18b2283_38 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
