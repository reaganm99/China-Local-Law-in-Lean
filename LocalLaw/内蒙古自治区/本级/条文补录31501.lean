import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十五条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_44d81e1be872_15 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_44d81e1be872_15 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_44d81e1be872_15 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_44d81e1be872_15]
example : instrument_44d81e1be872_15 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_44d81e1be872_15 true (fun _ _ _ => none) = false := by decide
example : instrument_44d81e1be872_15 true (fun _ _ _ => some false) = false := by decide
example : instrument_44d81e1be872_15 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第十六条（节选）　实行项目法人责任制
制度或文件的指定形成与实施阶段
-/
def instrument_39abc3102604_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "项目法人" "责任制" "实行" = some true)
theorem rule_39abc3102604_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_39abc3102604_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "项目法人" "责任制" "实行" = some true := by
  simp [instrument_39abc3102604_16]
example : instrument_39abc3102604_16 true (fun n k _ => some (n == "项目法人" && k == "责任制")) = true := by decide
example : instrument_39abc3102604_16 true (fun _ _ _ => none) = false := by decide
example : instrument_39abc3102604_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_39abc3102604_16 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第三十条（节选）　实行申报制度
制度或文件的指定形成与实施阶段
-/
def instrument_5ece0de69ede_30 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "申报" "制度" "实行" = some true)
theorem rule_5ece0de69ede_30 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_5ece0de69ede_30 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "申报" "制度" "实行" = some true := by
  simp [instrument_5ece0de69ede_30]
example : instrument_5ece0de69ede_30 true (fun n k _ => some (n == "申报" && k == "制度")) = true := by decide
example : instrument_5ece0de69ede_30 true (fun _ _ _ => none) = false := by decide
example : instrument_5ece0de69ede_30 true (fun _ _ _ => some false) = false := by decide
example : instrument_5ece0de69ede_30 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第十八条（节选）　实行累积记分制度
制度或文件的指定形成与实施阶段
-/
def instrument_01492ff1935c_18 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "累积记分" "制度" "实行" = some true)
theorem rule_01492ff1935c_18 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_01492ff1935c_18 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "累积记分" "制度" "实行" = some true := by
  simp [instrument_01492ff1935c_18]
example : instrument_01492ff1935c_18 true (fun n k _ => some (n == "累积记分" && k == "制度")) = true := by decide
example : instrument_01492ff1935c_18 true (fun _ _ _ => none) = false := by decide
example : instrument_01492ff1935c_18 true (fun _ _ _ => some false) = false := by decide
example : instrument_01492ff1935c_18 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第四十条（节选）　建立健全内部管理制度
制度或文件的并列阶段要求
-/
def instrument_feef28811da8_40 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "内部" "管理制度" "建立" = some true ∧ evidence "内部" "管理制度" "健全" = some true)
theorem rule_feef28811da8_40 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_feef28811da8_40 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "内部" "管理制度" "建立" = some true ∧ evidence "内部" "管理制度" "健全" = some true := by
  simp [instrument_feef28811da8_40]
example : instrument_feef28811da8_40 true (fun n k _ => some (n == "内部" && k == "管理制度")) = true := by decide
example : instrument_feef28811da8_40 true (fun _ _ _ => none) = false := by decide
example : instrument_feef28811da8_40 true (fun _ _ _ => some false) = false := by decide
example : instrument_feef28811da8_40 false (fun _ _ _ => some true) = false := by decide
example : instrument_feef28811da8_40 true (fun _ _ s => some (s == "建立")) = false := by decide

end LocalLaw.Supplement
