import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十九条（节选）　健全城市数据基础设施和数据安全防控体系
制度或文件的指定形成与实施阶段
-/
def instrument_a6bfe7439702_49 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "城市数据基础设施和数据安全防控" "体系" "健全" = some true)
theorem rule_a6bfe7439702_49 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_a6bfe7439702_49 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "城市数据基础设施和数据安全防控" "体系" "健全" = some true := by
  simp [instrument_a6bfe7439702_49]
example : instrument_a6bfe7439702_49 true (fun n k _ => some (n == "城市数据基础设施和数据安全防控" && k == "体系")) = true := by decide
example : instrument_a6bfe7439702_49 true (fun _ _ _ => none) = false := by decide
example : instrument_a6bfe7439702_49 true (fun _ _ _ => some false) = false := by decide
example : instrument_a6bfe7439702_49 false (fun _ _ _ => some true) = false := by decide

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第八条（节选）　建立健全沟通协调和信息共享机制
制度或文件的并列阶段要求
-/
def instrument_663cc1b16af1_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "沟通协调和信息共享" "机制" "建立" = some true ∧ evidence "沟通协调和信息共享" "机制" "健全" = some true)
theorem rule_663cc1b16af1_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_663cc1b16af1_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "沟通协调和信息共享" "机制" "建立" = some true ∧ evidence "沟通协调和信息共享" "机制" "健全" = some true := by
  simp [instrument_663cc1b16af1_8]
example : instrument_663cc1b16af1_8 true (fun n k _ => some (n == "沟通协调和信息共享" && k == "机制")) = true := by decide
example : instrument_663cc1b16af1_8 true (fun _ _ _ => none) = false := by decide
example : instrument_663cc1b16af1_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_663cc1b16af1_8 false (fun _ _ _ => some true) = false := by decide
example : instrument_663cc1b16af1_8 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第九条（节选）　建立健全责任追究制度
制度或文件的并列阶段要求
-/
def instrument_c747a087ce4a_9 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "责任追究" "制度" "建立" = some true ∧ evidence "责任追究" "制度" "健全" = some true)
theorem rule_c747a087ce4a_9 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c747a087ce4a_9 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "责任追究" "制度" "建立" = some true ∧ evidence "责任追究" "制度" "健全" = some true := by
  simp [instrument_c747a087ce4a_9]
example : instrument_c747a087ce4a_9 true (fun n k _ => some (n == "责任追究" && k == "制度")) = true := by decide
example : instrument_c747a087ce4a_9 true (fun _ _ _ => none) = false := by decide
example : instrument_c747a087ce4a_9 true (fun _ _ _ => some false) = false := by decide
example : instrument_c747a087ce4a_9 false (fun _ _ _ => some true) = false := by decide
example : instrument_c747a087ce4a_9 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四十七条（节选）　建立关键信息基础设施网络安全保障体系
制度或文件的指定形成与实施阶段
-/
def instrument_38d40b066a52_47 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "关键信息基础设施网络安全保障" "体系" "建立" = some true)
theorem rule_38d40b066a52_47 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_38d40b066a52_47 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "关键信息基础设施网络安全保障" "体系" "建立" = some true := by
  simp [instrument_38d40b066a52_47]
example : instrument_38d40b066a52_47 true (fun n k _ => some (n == "关键信息基础设施网络安全保障" && k == "体系")) = true := by decide
example : instrument_38d40b066a52_47 true (fun _ _ _ => none) = false := by decide
example : instrument_38d40b066a52_47 true (fun _ _ _ => some false) = false := by decide
example : instrument_38d40b066a52_47 false (fun _ _ _ => some true) = false := by decide

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二十四条（节选）　建立健全跨区域跨部门联动保护和行政司法协同保护机制
制度或文件的并列阶段要求
-/
def instrument_ea7d5f1b9db0_24 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "跨区域跨部门联动保护和行政司法协同保护" "机制" "建立" = some true ∧ evidence "跨区域跨部门联动保护和行政司法协同保护" "机制" "健全" = some true)
theorem rule_ea7d5f1b9db0_24 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ea7d5f1b9db0_24 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "跨区域跨部门联动保护和行政司法协同保护" "机制" "建立" = some true ∧ evidence "跨区域跨部门联动保护和行政司法协同保护" "机制" "健全" = some true := by
  simp [instrument_ea7d5f1b9db0_24]
example : instrument_ea7d5f1b9db0_24 true (fun n k _ => some (n == "跨区域跨部门联动保护和行政司法协同保护" && k == "机制")) = true := by decide
example : instrument_ea7d5f1b9db0_24 true (fun _ _ _ => none) = false := by decide
example : instrument_ea7d5f1b9db0_24 true (fun _ _ _ => some false) = false := by decide
example : instrument_ea7d5f1b9db0_24 false (fun _ _ _ => some true) = false := by decide
example : instrument_ea7d5f1b9db0_24 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三十九条（节选）　建立健全种业科技创新协调机制
制度或文件的并列阶段要求
-/
def instrument_ea7d5f1b9db0_39 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "种业科技创新协调" "机制" "建立" = some true ∧ evidence "种业科技创新协调" "机制" "健全" = some true)
theorem rule_ea7d5f1b9db0_39 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ea7d5f1b9db0_39 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "种业科技创新协调" "机制" "建立" = some true ∧ evidence "种业科技创新协调" "机制" "健全" = some true := by
  simp [instrument_ea7d5f1b9db0_39]
example : instrument_ea7d5f1b9db0_39 true (fun n k _ => some (n == "种业科技创新协调" && k == "机制")) = true := by decide
example : instrument_ea7d5f1b9db0_39 true (fun _ _ _ => none) = false := by decide
example : instrument_ea7d5f1b9db0_39 true (fun _ _ _ => some false) = false := by decide
example : instrument_ea7d5f1b9db0_39 false (fun _ _ _ => some true) = false := by decide
example : instrument_ea7d5f1b9db0_39 true (fun _ _ s => some (s == "建立")) = false := by decide

end LocalLaw.Supplement
