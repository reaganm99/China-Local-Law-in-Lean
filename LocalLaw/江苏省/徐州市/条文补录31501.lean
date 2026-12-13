import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十七条（节选）　建立和完善质量评价考核制度
制度或文件的并列阶段要求
-/
def instrument_aa4c9ac8c224_27 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "质量评价考核" "制度" "建立" = some true ∧ evidence "质量评价考核" "制度" "完善" = some true)
theorem rule_aa4c9ac8c224_27 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_aa4c9ac8c224_27 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "质量评价考核" "制度" "建立" = some true ∧ evidence "质量评价考核" "制度" "完善" = some true := by
  simp [instrument_aa4c9ac8c224_27]
example : instrument_aa4c9ac8c224_27 true (fun n k _ => some (n == "质量评价考核" && k == "制度")) = true := by decide
example : instrument_aa4c9ac8c224_27 true (fun _ _ _ => none) = false := by decide
example : instrument_aa4c9ac8c224_27 true (fun _ _ _ => some false) = false := by decide
example : instrument_aa4c9ac8c224_27 false (fun _ _ _ => some true) = false := by decide
example : instrument_aa4c9ac8c224_27 true (fun _ _ s => some (s == "建立")) = false := by decide

end LocalLaw.Supplement
