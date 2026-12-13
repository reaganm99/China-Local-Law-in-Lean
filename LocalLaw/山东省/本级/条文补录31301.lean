import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二十五条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_15bfaf706842_25 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_15bfaf706842_25 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_15bfaf706842_25 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_15bfaf706842_25]
example : linked_15bfaf706842_25 true true (fun _ _ _ => some true) = true := by decide
example : linked_15bfaf706842_25 true true (fun _ _ _ => some false) = false := by decide
example : linked_15bfaf706842_25 true true (fun _ _ _ => none) = false := by decide
example : linked_15bfaf706842_25 false true (fun _ _ _ => some true) = false := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第四十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_25adf47f94ad_48 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_25adf47f94ad_48 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_25adf47f94ad_48 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_25adf47f94ad_48]
example : linked_25adf47f94ad_48 true true (fun _ _ _ => some true) = true := by decide
example : linked_25adf47f94ad_48 true true (fun _ _ _ => some false) = false := by decide
example : linked_25adf47f94ad_48 true true (fun _ _ _ => none) = false := by decide
example : linked_25adf47f94ad_48 false true (fun _ _ _ => some true) = false := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第十九条（节选）　不符合国家安全要求
明示不符合或违反情形的依据核验
-/
def linked_68e7e3060abe_19 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "安全要求" "符合" = some false))
theorem rule_68e7e3060abe_19 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_68e7e3060abe_19 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "安全要求" "符合" = some false) := by
  simp [linked_68e7e3060abe_19]
example : linked_68e7e3060abe_19 true true (fun _ _ _ => some false) = true := by decide
example : linked_68e7e3060abe_19 true true (fun _ _ _ => some true) = false := by decide
example : linked_68e7e3060abe_19 true true (fun _ _ _ => none) = false := by decide
example : linked_68e7e3060abe_19 false true (fun _ _ _ => some false) = false := by decide

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第六条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_6abcebca8cd5_6 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_6abcebca8cd5_6 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6abcebca8cd5_6 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_6abcebca8cd5_6]
example : linked_6abcebca8cd5_6 true true (fun _ _ _ => some true) = true := by decide
example : linked_6abcebca8cd5_6 true true (fun _ _ _ => some false) = false := by decide
example : linked_6abcebca8cd5_6 true true (fun _ _ _ => none) = false := by decide
example : linked_6abcebca8cd5_6 false true (fun _ _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十四条（节选）　符合国家标准
本地事项的依据条件与匹配结果
-/
def linked_0a7041358959_14 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_0a7041358959_14 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0a7041358959_14 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_0a7041358959_14]
example : linked_0a7041358959_14 true true (fun _ _ _ => some true) = true := by decide
example : linked_0a7041358959_14 true true (fun _ _ _ => some false) = false := by decide
example : linked_0a7041358959_14 true true (fun _ _ _ => none) = false := by decide
example : linked_0a7041358959_14 false true (fun _ _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十九条（节选）　不符合国家规定
明示不符合或违反情形的依据核验
-/
def linked_0a7041358959_19 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some false))
theorem rule_0a7041358959_19 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0a7041358959_19 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some false) := by
  simp [linked_0a7041358959_19]
example : linked_0a7041358959_19 true true (fun _ _ _ => some false) = true := by decide
example : linked_0a7041358959_19 true true (fun _ _ _ => some true) = false := by decide
example : linked_0a7041358959_19 true true (fun _ _ _ => none) = false := by decide
example : linked_0a7041358959_19 false true (fun _ _ _ => some false) = false := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第六条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_34e1f9b0d3fe_6 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_34e1f9b0d3fe_6 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_34e1f9b0d3fe_6 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_34e1f9b0d3fe_6]
example : linked_34e1f9b0d3fe_6 true true (fun _ _ _ => some true) = true := by decide
example : linked_34e1f9b0d3fe_6 true true (fun _ _ _ => some false) = false := by decide
example : linked_34e1f9b0d3fe_6 true true (fun _ _ _ => none) = false := by decide
example : linked_34e1f9b0d3fe_6 false true (fun _ _ _ => some true) = false := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三十二条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_6858842852fa_32 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_6858842852fa_32 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6858842852fa_32 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_6858842852fa_32]
example : linked_6858842852fa_32 true true (fun _ _ _ => some true) = true := by decide
example : linked_6858842852fa_32 true true (fun _ _ _ => some false) = false := by decide
example : linked_6858842852fa_32 true true (fun _ _ _ => none) = false := by decide
example : linked_6858842852fa_32 false true (fun _ _ _ => some true) = false := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第十三条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_264d51e8f2ad_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_264d51e8f2ad_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_264d51e8f2ad_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_264d51e8f2ad_13]
example : linked_264d51e8f2ad_13 true true (fun _ _ _ => some true) = true := by decide
example : linked_264d51e8f2ad_13 true true (fun _ _ _ => some false) = false := by decide
example : linked_264d51e8f2ad_13 true true (fun _ _ _ => none) = false := by decide
example : linked_264d51e8f2ad_13 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
