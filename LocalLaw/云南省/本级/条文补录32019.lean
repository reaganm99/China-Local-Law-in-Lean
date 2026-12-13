import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第十六条（节选）　落实安全查验制度
制度或文件的指定形成与实施阶段
-/
def instrument_476f89d34f92_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "安全查验" "制度" "落实" = some true)
theorem rule_476f89d34f92_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_476f89d34f92_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "安全查验" "制度" "落实" = some true := by
  simp [instrument_476f89d34f92_16]
example : instrument_476f89d34f92_16 true (fun n k _ => some (n == "安全查验" && k == "制度")) = true := by decide
example : instrument_476f89d34f92_16 true (fun _ _ _ => none) = false := by decide
example : instrument_476f89d34f92_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_476f89d34f92_16 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
