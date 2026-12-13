import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第二十七条（节选）　实行行政领导人责任制
制度或文件的指定形成与实施阶段
-/
def instrument_e6eb2030c465_27 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "行政领导人" "责任制" "实行" = some true)
theorem rule_e6eb2030c465_27 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e6eb2030c465_27 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "行政领导人" "责任制" "实行" = some true := by
  simp [instrument_e6eb2030c465_27]
example : instrument_e6eb2030c465_27 true (fun n k _ => some (n == "行政领导人" && k == "责任制")) = true := by decide
example : instrument_e6eb2030c465_27 true (fun _ _ _ => none) = false := by decide
example : instrument_e6eb2030c465_27 true (fun _ _ _ => some false) = false := by decide
example : instrument_e6eb2030c465_27 false (fun _ _ _ => some true) = false := by decide

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十八条（节选）　建立统一的公共信用信息平台
制度或文件的指定形成与实施阶段
-/
def instrument_e743afd45c70_38 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "统一的公共信用信息" "平台" "建立" = some true)
theorem rule_e743afd45c70_38 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e743afd45c70_38 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "统一的公共信用信息" "平台" "建立" = some true := by
  simp [instrument_e743afd45c70_38]
example : instrument_e743afd45c70_38 true (fun n k _ => some (n == "统一的公共信用信息" && k == "平台")) = true := by decide
example : instrument_e743afd45c70_38 true (fun _ _ _ => none) = false := by decide
example : instrument_e743afd45c70_38 true (fun _ _ _ => some false) = false := by decide
example : instrument_e743afd45c70_38 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
