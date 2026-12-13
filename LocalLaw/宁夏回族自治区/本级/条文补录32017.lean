import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第九条（节选）　制定保障方案
制度或文件的指定形成与实施阶段
-/
def instrument_9d7d8f4f1e0e_9 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "保障" "方案" "制定" = some true)
theorem rule_9d7d8f4f1e0e_9 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_9d7d8f4f1e0e_9 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "保障" "方案" "制定" = some true := by
  simp [instrument_9d7d8f4f1e0e_9]
example : instrument_9d7d8f4f1e0e_9 true (fun n k _ => some (n == "保障" && k == "方案")) = true := by decide
example : instrument_9d7d8f4f1e0e_9 true (fun _ _ _ => none) = false := by decide
example : instrument_9d7d8f4f1e0e_9 true (fun _ _ _ => some false) = false := by decide
example : instrument_9d7d8f4f1e0e_9 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十一条（节选）　建立联席会议制度
制度或文件的指定形成与实施阶段
-/
def instrument_d3b9d52bebc2_11 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "联席会议" "制度" "建立" = some true)
theorem rule_d3b9d52bebc2_11 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d3b9d52bebc2_11 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "联席会议" "制度" "建立" = some true := by
  simp [instrument_d3b9d52bebc2_11]
example : instrument_d3b9d52bebc2_11 true (fun n k _ => some (n == "联席会议" && k == "制度")) = true := by decide
example : instrument_d3b9d52bebc2_11 true (fun _ _ _ => none) = false := by decide
example : instrument_d3b9d52bebc2_11 true (fun _ _ _ => some false) = false := by decide
example : instrument_d3b9d52bebc2_11 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
