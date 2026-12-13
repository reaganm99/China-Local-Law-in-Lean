import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第三条（节选）　建立健全联席会议制度
制度或文件的并列阶段要求
-/
def instrument_e41c11b29d9b_3 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "联席会议" "制度" "建立" = some true ∧ evidence "联席会议" "制度" "健全" = some true)
theorem rule_e41c11b29d9b_3 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e41c11b29d9b_3 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "联席会议" "制度" "建立" = some true ∧ evidence "联席会议" "制度" "健全" = some true := by
  simp [instrument_e41c11b29d9b_3]
example : instrument_e41c11b29d9b_3 true (fun n k _ => some (n == "联席会议" && k == "制度")) = true := by decide
example : instrument_e41c11b29d9b_3 true (fun _ _ _ => none) = false := by decide
example : instrument_e41c11b29d9b_3 true (fun _ _ _ => some false) = false := by decide
example : instrument_e41c11b29d9b_3 false (fun _ _ _ => some true) = false := by decide
example : instrument_e41c11b29d9b_3 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第十三条（节选）　建立健全研究参与者权益保障机制
制度或文件的并列阶段要求
-/
def instrument_872ae7fb70a9_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "研究参与者权益保障" "机制" "建立" = some true ∧ evidence "研究参与者权益保障" "机制" "健全" = some true)
theorem rule_872ae7fb70a9_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_872ae7fb70a9_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "研究参与者权益保障" "机制" "建立" = some true ∧ evidence "研究参与者权益保障" "机制" "健全" = some true := by
  simp [instrument_872ae7fb70a9_13]
example : instrument_872ae7fb70a9_13 true (fun n k _ => some (n == "研究参与者权益保障" && k == "机制")) = true := by decide
example : instrument_872ae7fb70a9_13 true (fun _ _ _ => none) = false := by decide
example : instrument_872ae7fb70a9_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_872ae7fb70a9_13 false (fun _ _ _ => some true) = false := by decide
example : instrument_872ae7fb70a9_13 true (fun _ _ s => some (s == "建立")) = false := by decide

end LocalLaw.Supplement
