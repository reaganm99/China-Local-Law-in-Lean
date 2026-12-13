import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十六条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_5c38f80eb4a8_66 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_5c38f80eb4a8_66 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_5c38f80eb4a8_66 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_5c38f80eb4a8_66]
example : linked_5c38f80eb4a8_66 true true (fun _ _ _ => some true) = true := by decide
example : linked_5c38f80eb4a8_66 true true (fun _ _ _ => some false) = false := by decide
example : linked_5c38f80eb4a8_66 true true (fun _ _ _ => none) = false := by decide
example : linked_5c38f80eb4a8_66 false true (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十一条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_4a2c796ccf81_31 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_4a2c796ccf81_31 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_4a2c796ccf81_31 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_4a2c796ccf81_31]
example : linked_4a2c796ccf81_31 true true (fun _ _ _ => some true) = true := by decide
example : linked_4a2c796ccf81_31 true true (fun _ _ _ => some false) = false := by decide
example : linked_4a2c796ccf81_31 true true (fun _ _ _ => none) = false := by decide
example : linked_4a2c796ccf81_31 false true (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十三条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_0892df52fbc2_23 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_0892df52fbc2_23 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0892df52fbc2_23 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_0892df52fbc2_23]
example : linked_0892df52fbc2_23 true true (fun _ _ _ => some true) = true := by decide
example : linked_0892df52fbc2_23 true true (fun _ _ _ => some false) = false := by decide
example : linked_0892df52fbc2_23 true true (fun _ _ _ => none) = false := by decide
example : linked_0892df52fbc2_23 false true (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第七十四条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_14ccc0c73646_74 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_14ccc0c73646_74 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_14ccc0c73646_74 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_14ccc0c73646_74]
example : linked_14ccc0c73646_74 true true (fun _ _ _ => some true) = true := by decide
example : linked_14ccc0c73646_74 true true (fun _ _ _ => some false) = false := by decide
example : linked_14ccc0c73646_74 true true (fun _ _ _ => none) = false := by decide
example : linked_14ccc0c73646_74 false true (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十一条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_5131b4984288_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_5131b4984288_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_5131b4984288_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_5131b4984288_11]
example : linked_5131b4984288_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_5131b4984288_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_5131b4984288_11 true true (fun _ _ _ => none) = false := by decide
example : linked_5131b4984288_11 false true (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十八条（节选）　符合国家标准或者行业标准
两类标准或规定的适用分支
-/
def linked_26f009961dfc_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true ∨ r "行业" "标准" "符合" = some true))
theorem rule_26f009961dfc_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_26f009961dfc_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true ∨ r "行业" "标准" "符合" = some true) := by
  simp [linked_26f009961dfc_18]
example : linked_26f009961dfc_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_26f009961dfc_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_26f009961dfc_18 true true (fun _ _ _ => none) = false := by decide
example : linked_26f009961dfc_18 false true (fun _ _ _ => some true) = false := by decide
example : linked_26f009961dfc_18 true true (fun s _ _ => if s == "国家" then some true else none) = true := by decide

end LocalLaw.Supplement
