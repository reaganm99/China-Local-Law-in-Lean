import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十四条（节选）　建立健全公路突发事件应急物资储备保障制度
制度或文件的并列阶段要求
-/
def instrument_bd6e978d743a_44 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "公路突发事件应急物资储备保障" "制度" "建立" = some true ∧ evidence "公路突发事件应急物资储备保障" "制度" "健全" = some true)
theorem rule_bd6e978d743a_44 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_bd6e978d743a_44 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "公路突发事件应急物资储备保障" "制度" "建立" = some true ∧ evidence "公路突发事件应急物资储备保障" "制度" "健全" = some true := by
  simp [instrument_bd6e978d743a_44]
example : instrument_bd6e978d743a_44 true (fun n k _ => some (n == "公路突发事件应急物资储备保障" && k == "制度")) = true := by decide
example : instrument_bd6e978d743a_44 true (fun _ _ _ => none) = false := by decide
example : instrument_bd6e978d743a_44 true (fun _ _ _ => some false) = false := by decide
example : instrument_bd6e978d743a_44 false (fun _ _ _ => some true) = false := by decide
example : instrument_bd6e978d743a_44 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十四条（节选）　健全现代金融体系
制度或文件的指定形成与实施阶段
-/
def instrument_c676c9272f7e_34 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "现代金融" "体系" "健全" = some true)
theorem rule_c676c9272f7e_34 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c676c9272f7e_34 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "现代金融" "体系" "健全" = some true := by
  simp [instrument_c676c9272f7e_34]
example : instrument_c676c9272f7e_34 true (fun n k _ => some (n == "现代金融" && k == "体系")) = true := by decide
example : instrument_c676c9272f7e_34 true (fun _ _ _ => none) = false := by decide
example : instrument_c676c9272f7e_34 true (fun _ _ _ => some false) = false := by decide
example : instrument_c676c9272f7e_34 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第九条（节选）　执行国家和本市技术标准
制度或文件的指定形成与实施阶段
-/
def instrument_c13323a40263_9 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "国家和本市技术" "标准" "执行" = some true)
theorem rule_c13323a40263_9 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c13323a40263_9 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "国家和本市技术" "标准" "执行" = some true := by
  simp [instrument_c13323a40263_9]
example : instrument_c13323a40263_9 true (fun n k _ => some (n == "国家和本市技术" && k == "标准")) = true := by decide
example : instrument_c13323a40263_9 true (fun _ _ _ => none) = false := by decide
example : instrument_c13323a40263_9 true (fun _ _ _ => some false) = false := by decide
example : instrument_c13323a40263_9 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六十四条（节选）　建立健全行业消防安全管理制度
制度或文件的并列阶段要求
-/
def instrument_e044c29a15fc_64 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "行业消防安全" "管理制度" "建立" = some true ∧ evidence "行业消防安全" "管理制度" "健全" = some true)
theorem rule_e044c29a15fc_64 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e044c29a15fc_64 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "行业消防安全" "管理制度" "建立" = some true ∧ evidence "行业消防安全" "管理制度" "健全" = some true := by
  simp [instrument_e044c29a15fc_64]
example : instrument_e044c29a15fc_64 true (fun n k _ => some (n == "行业消防安全" && k == "管理制度")) = true := by decide
example : instrument_e044c29a15fc_64 true (fun _ _ _ => none) = false := by decide
example : instrument_e044c29a15fc_64 true (fun _ _ _ => some false) = false := by decide
example : instrument_e044c29a15fc_64 false (fun _ _ _ => some true) = false := by decide
example : instrument_e044c29a15fc_64 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第三十六条（节选）　设立捐献救助基金
制度或文件的指定形成与实施阶段
-/
def instrument_68808a260b78_36 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "捐献救助" "基金" "设立" = some true)
theorem rule_68808a260b78_36 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_68808a260b78_36 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "捐献救助" "基金" "设立" = some true := by
  simp [instrument_68808a260b78_36]
example : instrument_68808a260b78_36 true (fun n k _ => some (n == "捐献救助" && k == "基金")) = true := by decide
example : instrument_68808a260b78_36 true (fun _ _ _ => none) = false := by decide
example : instrument_68808a260b78_36 true (fun _ _ _ => some false) = false := by decide
example : instrument_68808a260b78_36 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第八条（节选）　建立数据分级分类共享机制
制度或文件的指定形成与实施阶段
-/
def instrument_a86ce9b2de09_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "数据分级分类共享" "机制" "建立" = some true)
theorem rule_a86ce9b2de09_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_a86ce9b2de09_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "数据分级分类共享" "机制" "建立" = some true := by
  simp [instrument_a86ce9b2de09_8]
example : instrument_a86ce9b2de09_8 true (fun n k _ => some (n == "数据分级分类共享" && k == "机制")) = true := by decide
example : instrument_a86ce9b2de09_8 true (fun _ _ _ => none) = false := by decide
example : instrument_a86ce9b2de09_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_a86ce9b2de09_8 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
