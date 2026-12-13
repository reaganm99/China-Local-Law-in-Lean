import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第三十三条（节选）　建立城市节约用水项目发展基金
制度或文件的指定形成与实施阶段
-/
def instrument_f0669015943f_33 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "城市节约用水项目发展" "基金" "建立" = some true)
theorem rule_f0669015943f_33 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_f0669015943f_33 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "城市节约用水项目发展" "基金" "建立" = some true := by
  simp [instrument_f0669015943f_33]
example : instrument_f0669015943f_33 true (fun n k _ => some (n == "城市节约用水项目发展" && k == "基金")) = true := by decide
example : instrument_f0669015943f_33 true (fun _ _ _ => none) = false := by decide
example : instrument_f0669015943f_33 true (fun _ _ _ => some false) = false := by decide
example : instrument_f0669015943f_33 false (fun _ _ _ => some true) = false := by decide

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第九条（节选）　建立大清河流域生态修复与保护协同共治机制
制度或文件的指定形成与实施阶段
-/
def instrument_347b81e41c5a_9 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "大清河流域生态修复与保护协同共治" "机制" "建立" = some true)
theorem rule_347b81e41c5a_9 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_347b81e41c5a_9 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "大清河流域生态修复与保护协同共治" "机制" "建立" = some true := by
  simp [instrument_347b81e41c5a_9]
example : instrument_347b81e41c5a_9 true (fun n k _ => some (n == "大清河流域生态修复与保护协同共治" && k == "机制")) = true := by decide
example : instrument_347b81e41c5a_9 true (fun _ _ _ => none) = false := by decide
example : instrument_347b81e41c5a_9 true (fun _ _ _ => some false) = false := by decide
example : instrument_347b81e41c5a_9 false (fun _ _ _ => some true) = false := by decide

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第十条（节选）　完善生态环境风险报告和预警机制
制度或文件的指定形成与实施阶段
-/
def instrument_347b81e41c5a_10 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "生态环境风险报告和预警" "机制" "完善" = some true)
theorem rule_347b81e41c5a_10 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_347b81e41c5a_10 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "生态环境风险报告和预警" "机制" "完善" = some true := by
  simp [instrument_347b81e41c5a_10]
example : instrument_347b81e41c5a_10 true (fun n k _ => some (n == "生态环境风险报告和预警" && k == "机制")) = true := by decide
example : instrument_347b81e41c5a_10 true (fun _ _ _ => none) = false := by decide
example : instrument_347b81e41c5a_10 true (fun _ _ _ => some false) = false := by decide
example : instrument_347b81e41c5a_10 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
