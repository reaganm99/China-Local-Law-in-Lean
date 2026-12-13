import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十二条（节选）　建立和完善技术经纪人制度
制度或文件的并列阶段要求
-/
def instrument_7255433f243b_32 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "技术经纪人" "制度" "建立" = some true ∧ evidence "技术经纪人" "制度" "完善" = some true)
theorem rule_7255433f243b_32 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_7255433f243b_32 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "技术经纪人" "制度" "建立" = some true ∧ evidence "技术经纪人" "制度" "完善" = some true := by
  simp [instrument_7255433f243b_32]
example : instrument_7255433f243b_32 true (fun n k _ => some (n == "技术经纪人" && k == "制度")) = true := by decide
example : instrument_7255433f243b_32 true (fun _ _ _ => none) = false := by decide
example : instrument_7255433f243b_32 true (fun _ _ _ => some false) = false := by decide
example : instrument_7255433f243b_32 false (fun _ _ _ => some true) = false := by decide
example : instrument_7255433f243b_32 true (fun _ _ s => some (s == "建立")) = false := by decide

end LocalLaw.Supplement
