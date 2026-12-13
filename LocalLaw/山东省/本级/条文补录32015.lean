import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十二条（节选）　制定相应的扶持政策
制度或文件的指定形成与实施阶段
-/
def instrument_09fa367ed826_42 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "相应的扶持" "政策" "制定" = some true)
theorem rule_09fa367ed826_42 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_09fa367ed826_42 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "相应的扶持" "政策" "制定" = some true := by
  simp [instrument_09fa367ed826_42]
example : instrument_09fa367ed826_42 true (fun n k _ => some (n == "相应的扶持" && k == "政策")) = true := by decide
example : instrument_09fa367ed826_42 true (fun _ _ _ => none) = false := by decide
example : instrument_09fa367ed826_42 true (fun _ _ _ => some false) = false := by decide
example : instrument_09fa367ed826_42 false (fun _ _ _ => some true) = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十四条（节选）　建立定期交流制度
制度或文件的指定形成与实施阶段
-/
def instrument_09fa367ed826_44 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "定期交流" "制度" "建立" = some true)
theorem rule_09fa367ed826_44 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_09fa367ed826_44 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "定期交流" "制度" "建立" = some true := by
  simp [instrument_09fa367ed826_44]
example : instrument_09fa367ed826_44 true (fun n k _ => some (n == "定期交流" && k == "制度")) = true := by decide
example : instrument_09fa367ed826_44 true (fun _ _ _ => none) = false := by decide
example : instrument_09fa367ed826_44 true (fun _ _ _ => some false) = false := by decide
example : instrument_09fa367ed826_44 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
