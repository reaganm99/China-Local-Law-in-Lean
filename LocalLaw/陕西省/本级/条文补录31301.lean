import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第三十四条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_c552c996af78_34 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_c552c996af78_34 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_c552c996af78_34 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_c552c996af78_34]
example : linked_c552c996af78_34 true true (fun _ _ _ => some true) = true := by decide
example : linked_c552c996af78_34 true true (fun _ _ _ => some false) = false := by decide
example : linked_c552c996af78_34 true true (fun _ _ _ => none) = false := by decide
example : linked_c552c996af78_34 false true (fun _ _ _ => some true) = false := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第十三条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_e3da6f85d14c_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_e3da6f85d14c_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_e3da6f85d14c_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_e3da6f85d14c_13]
example : linked_e3da6f85d14c_13 true true (fun _ _ _ => some true) = true := by decide
example : linked_e3da6f85d14c_13 true true (fun _ _ _ => some false) = false := by decide
example : linked_e3da6f85d14c_13 true true (fun _ _ _ => none) = false := by decide
example : linked_e3da6f85d14c_13 false true (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第三十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_d267e6151080_38 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_d267e6151080_38 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_d267e6151080_38 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_d267e6151080_38]
example : linked_d267e6151080_38 true true (fun _ _ _ => some true) = true := by decide
example : linked_d267e6151080_38 true true (fun _ _ _ => some false) = false := by decide
example : linked_d267e6151080_38 true true (fun _ _ _ => none) = false := by decide
example : linked_d267e6151080_38 false true (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十五条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_ea4629deffd2_35 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_ea4629deffd2_35 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ea4629deffd2_35 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_ea4629deffd2_35]
example : linked_ea4629deffd2_35 true true (fun _ _ _ => some true) = true := by decide
example : linked_ea4629deffd2_35 true true (fun _ _ _ => some false) = false := by decide
example : linked_ea4629deffd2_35 true true (fun _ _ _ => none) = false := by decide
example : linked_ea4629deffd2_35 false true (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第十一条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_ab29e1352fde_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_ab29e1352fde_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ab29e1352fde_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_ab29e1352fde_11]
example : linked_ab29e1352fde_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_ab29e1352fde_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_ab29e1352fde_11 true true (fun _ _ _ => none) = false := by decide
example : linked_ab29e1352fde_11 false true (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_ab29e1352fde_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_ab29e1352fde_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ab29e1352fde_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_ab29e1352fde_18]
example : linked_ab29e1352fde_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_ab29e1352fde_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_ab29e1352fde_18 true true (fun _ _ _ => none) = false := by decide
example : linked_ab29e1352fde_18 false true (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十三条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_22c99d627fbe_23 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_22c99d627fbe_23 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_22c99d627fbe_23 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_22c99d627fbe_23]
example : linked_22c99d627fbe_23 true true (fun _ _ _ => some true) = true := by decide
example : linked_22c99d627fbe_23 true true (fun _ _ _ => some false) = false := by decide
example : linked_22c99d627fbe_23 true true (fun _ _ _ => none) = false := by decide
example : linked_22c99d627fbe_23 false true (fun _ _ _ => some true) = false := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_90dd1051502b_30 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_90dd1051502b_30 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_90dd1051502b_30 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_90dd1051502b_30]
example : linked_90dd1051502b_30 true true (fun _ _ _ => some true) = true := by decide
example : linked_90dd1051502b_30 true true (fun _ _ _ => some false) = false := by decide
example : linked_90dd1051502b_30 true true (fun _ _ _ => none) = false := by decide
example : linked_90dd1051502b_30 false true (fun _ _ _ => some true) = false := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第四十四条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_60dc079f50f2_44 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_60dc079f50f2_44 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_60dc079f50f2_44 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_60dc079f50f2_44]
example : linked_60dc079f50f2_44 true true (fun _ _ _ => some true) = true := by decide
example : linked_60dc079f50f2_44 true true (fun _ _ _ => some false) = false := by decide
example : linked_60dc079f50f2_44 true true (fun _ _ _ => none) = false := by decide
example : linked_60dc079f50f2_44 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
