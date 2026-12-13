import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十四条（节选）　建立风险防控和预警体系
制度或文件的指定形成与实施阶段
-/
def instrument_fa197034e485_14 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "风险防控和预警" "体系" "建立" = some true)
theorem rule_fa197034e485_14 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_fa197034e485_14 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "风险防控和预警" "体系" "建立" = some true := by
  simp [instrument_fa197034e485_14]
example : instrument_fa197034e485_14 true (fun n k _ => some (n == "风险防控和预警" && k == "体系")) = true := by decide
example : instrument_fa197034e485_14 true (fun _ _ _ => none) = false := by decide
example : instrument_fa197034e485_14 true (fun _ _ _ => some false) = false := by decide
example : instrument_fa197034e485_14 false (fun _ _ _ => some true) = false := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第十二条（节选）　编制地下空间规划
制度或文件的指定形成与实施阶段
-/
def instrument_d03b7849f840_12 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "地下空间" "规划" "编制" = some true)
theorem rule_d03b7849f840_12 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d03b7849f840_12 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "地下空间" "规划" "编制" = some true := by
  simp [instrument_d03b7849f840_12]
example : instrument_d03b7849f840_12 true (fun n k _ => some (n == "地下空间" && k == "规划")) = true := by decide
example : instrument_d03b7849f840_12 true (fun _ _ _ => none) = false := by decide
example : instrument_d03b7849f840_12 true (fun _ _ _ => some false) = false := by decide
example : instrument_d03b7849f840_12 false (fun _ _ _ => some true) = false := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第二十五条（节选）　建立健全商业秘密管理制度
制度或文件的并列阶段要求
-/
def instrument_9845eba9a994_25 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "商业秘密" "管理制度" "建立" = some true ∧ evidence "商业秘密" "管理制度" "健全" = some true)
theorem rule_9845eba9a994_25 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_9845eba9a994_25 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "商业秘密" "管理制度" "建立" = some true ∧ evidence "商业秘密" "管理制度" "健全" = some true := by
  simp [instrument_9845eba9a994_25]
example : instrument_9845eba9a994_25 true (fun n k _ => some (n == "商业秘密" && k == "管理制度")) = true := by decide
example : instrument_9845eba9a994_25 true (fun _ _ _ => none) = false := by decide
example : instrument_9845eba9a994_25 true (fun _ _ _ => some false) = false := by decide
example : instrument_9845eba9a994_25 false (fun _ _ _ => some true) = false := by decide
example : instrument_9845eba9a994_25 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第十条（节选）　建立健全沟通协调机制
制度或文件的并列阶段要求
-/
def instrument_898ca07b41fa_10 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "沟通协调" "机制" "建立" = some true ∧ evidence "沟通协调" "机制" "健全" = some true)
theorem rule_898ca07b41fa_10 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_898ca07b41fa_10 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "沟通协调" "机制" "建立" = some true ∧ evidence "沟通协调" "机制" "健全" = some true := by
  simp [instrument_898ca07b41fa_10]
example : instrument_898ca07b41fa_10 true (fun n k _ => some (n == "沟通协调" && k == "机制")) = true := by decide
example : instrument_898ca07b41fa_10 true (fun _ _ _ => none) = false := by decide
example : instrument_898ca07b41fa_10 true (fun _ _ _ => some false) = false := by decide
example : instrument_898ca07b41fa_10 false (fun _ _ _ => some true) = false := by decide
example : instrument_898ca07b41fa_10 true (fun _ _ s => some (s == "建立")) = false := by decide

end LocalLaw.Supplement
