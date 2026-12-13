import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第六条（节选）　建立决策咨询机制
制度或文件的指定形成与实施阶段
-/
def instrument_c8ed213a6287_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "决策咨询" "机制" "建立" = some true)
theorem rule_c8ed213a6287_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c8ed213a6287_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "决策咨询" "机制" "建立" = some true := by
  simp [instrument_c8ed213a6287_6]
example : instrument_c8ed213a6287_6 true (fun n k _ => some (n == "决策咨询" && k == "机制")) = true := by decide
example : instrument_c8ed213a6287_6 true (fun _ _ _ => none) = false := by decide
example : instrument_c8ed213a6287_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_c8ed213a6287_6 false (fun _ _ _ => some true) = false := by decide

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十五条（节选）　建立跨部门的综合管理服务平台
制度或文件的指定形成与实施阶段
-/
def instrument_c8ed213a6287_25 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "跨部门的综合管理服务" "平台" "建立" = some true)
theorem rule_c8ed213a6287_25 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c8ed213a6287_25 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "跨部门的综合管理服务" "平台" "建立" = some true := by
  simp [instrument_c8ed213a6287_25]
example : instrument_c8ed213a6287_25 true (fun n k _ => some (n == "跨部门的综合管理服务" && k == "平台")) = true := by decide
example : instrument_c8ed213a6287_25 true (fun _ _ _ => none) = false := by decide
example : instrument_c8ed213a6287_25 true (fun _ _ _ => some false) = false := by decide
example : instrument_c8ed213a6287_25 false (fun _ _ _ => some true) = false := by decide

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十三条（节选）　建立多种形式的用人机制
制度或文件的指定形成与实施阶段
-/
def instrument_8f1bbb8eef54_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "多种形式的用人" "机制" "建立" = some true)
theorem rule_8f1bbb8eef54_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8f1bbb8eef54_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "多种形式的用人" "机制" "建立" = some true := by
  simp [instrument_8f1bbb8eef54_13]
example : instrument_8f1bbb8eef54_13 true (fun n k _ => some (n == "多种形式的用人" && k == "机制")) = true := by decide
example : instrument_8f1bbb8eef54_13 true (fun _ _ _ => none) = false := by decide
example : instrument_8f1bbb8eef54_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_8f1bbb8eef54_13 false (fun _ _ _ => some true) = false := by decide

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十六条（节选）　建立风险预警体系
制度或文件的指定形成与实施阶段
-/
def instrument_8f1bbb8eef54_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "风险预警" "体系" "建立" = some true)
theorem rule_8f1bbb8eef54_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8f1bbb8eef54_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "风险预警" "体系" "建立" = some true := by
  simp [instrument_8f1bbb8eef54_16]
example : instrument_8f1bbb8eef54_16 true (fun n k _ => some (n == "风险预警" && k == "体系")) = true := by decide
example : instrument_8f1bbb8eef54_16 true (fun _ _ _ => none) = false := by decide
example : instrument_8f1bbb8eef54_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_8f1bbb8eef54_16 false (fun _ _ _ => some true) = false := by decide

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十一条（节选）　完善旅游公共服务体系
制度或文件的指定形成与实施阶段
-/
def instrument_8f1bbb8eef54_31 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "旅游公共服务" "体系" "完善" = some true)
theorem rule_8f1bbb8eef54_31 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8f1bbb8eef54_31 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "旅游公共服务" "体系" "完善" = some true := by
  simp [instrument_8f1bbb8eef54_31]
example : instrument_8f1bbb8eef54_31 true (fun n k _ => some (n == "旅游公共服务" && k == "体系")) = true := by decide
example : instrument_8f1bbb8eef54_31 true (fun _ _ _ => none) = false := by decide
example : instrument_8f1bbb8eef54_31 true (fun _ _ _ => some false) = false := by decide
example : instrument_8f1bbb8eef54_31 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第五条（节选）　建立健全关键信息基础设施安全保护工作机制
制度或文件的并列阶段要求
-/
def instrument_379f0cf36cae_5 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "关键信息基础设施安全保护工作" "机制" "建立" = some true ∧ evidence "关键信息基础设施安全保护工作" "机制" "健全" = some true)
theorem rule_379f0cf36cae_5 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_379f0cf36cae_5 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "关键信息基础设施安全保护工作" "机制" "建立" = some true ∧ evidence "关键信息基础设施安全保护工作" "机制" "健全" = some true := by
  simp [instrument_379f0cf36cae_5]
example : instrument_379f0cf36cae_5 true (fun n k _ => some (n == "关键信息基础设施安全保护工作" && k == "机制")) = true := by decide
example : instrument_379f0cf36cae_5 true (fun _ _ _ => none) = false := by decide
example : instrument_379f0cf36cae_5 true (fun _ _ _ => some false) = false := by decide
example : instrument_379f0cf36cae_5 false (fun _ _ _ => some true) = false := by decide
example : instrument_379f0cf36cae_5 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第九条（节选）　实行部门责任制
制度或文件的指定形成与实施阶段
-/
def instrument_379f0cf36cae_9 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "部门" "责任制" "实行" = some true)
theorem rule_379f0cf36cae_9 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_379f0cf36cae_9 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "部门" "责任制" "实行" = some true := by
  simp [instrument_379f0cf36cae_9]
example : instrument_379f0cf36cae_9 true (fun n k _ => some (n == "部门" && k == "责任制")) = true := by decide
example : instrument_379f0cf36cae_9 true (fun _ _ _ => none) = false := by decide
example : instrument_379f0cf36cae_9 true (fun _ _ _ => some false) = false := by decide
example : instrument_379f0cf36cae_9 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十条（节选）　执行网络安全等级保护制度
制度或文件的指定形成与实施阶段
-/
def instrument_379f0cf36cae_10 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "网络安全等级保护" "制度" "执行" = some true)
theorem rule_379f0cf36cae_10 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_379f0cf36cae_10 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "网络安全等级保护" "制度" "执行" = some true := by
  simp [instrument_379f0cf36cae_10]
example : instrument_379f0cf36cae_10 true (fun n k _ => some (n == "网络安全等级保护" && k == "制度")) = true := by decide
example : instrument_379f0cf36cae_10 true (fun _ _ _ => none) = false := by decide
example : instrument_379f0cf36cae_10 true (fun _ _ _ => some false) = false := by decide
example : instrument_379f0cf36cae_10 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十七条（节选）　建立种子储备制度
制度或文件的指定形成与实施阶段
-/
def instrument_3eae60db6476_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "种子储备" "制度" "建立" = some true)
theorem rule_3eae60db6476_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3eae60db6476_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "种子储备" "制度" "建立" = some true := by
  simp [instrument_3eae60db6476_17]
example : instrument_3eae60db6476_17 true (fun n k _ => some (n == "种子储备" && k == "制度")) = true := by decide
example : instrument_3eae60db6476_17 true (fun _ _ _ => none) = false := by decide
example : instrument_3eae60db6476_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_3eae60db6476_17 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十条（节选）　完善维护网络安全工作协调机制
制度或文件的指定形成与实施阶段
-/
def instrument_3eae60db6476_20 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "维护网络安全工作协调" "机制" "完善" = some true)
theorem rule_3eae60db6476_20 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3eae60db6476_20 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "维护网络安全工作协调" "机制" "完善" = some true := by
  simp [instrument_3eae60db6476_20]
example : instrument_3eae60db6476_20 true (fun n k _ => some (n == "维护网络安全工作协调" && k == "机制")) = true := by decide
example : instrument_3eae60db6476_20 true (fun _ _ _ => none) = false := by decide
example : instrument_3eae60db6476_20 true (fun _ _ _ => some false) = false := by decide
example : instrument_3eae60db6476_20 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十九条（节选）　建立产品召回制度
制度或文件的指定形成与实施阶段
-/
def instrument_fa1568400a61_29 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "产品召回" "制度" "建立" = some true)
theorem rule_fa1568400a61_29 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_fa1568400a61_29 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "产品召回" "制度" "建立" = some true := by
  simp [instrument_fa1568400a61_29]
example : instrument_fa1568400a61_29 true (fun n k _ => some (n == "产品召回" && k == "制度")) = true := by decide
example : instrument_fa1568400a61_29 true (fun _ _ _ => none) = false := by decide
example : instrument_fa1568400a61_29 true (fun _ _ _ => some false) = false := by decide
example : instrument_fa1568400a61_29 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第七条（节选）　建立健全科技安全工作协调机制
制度或文件的并列阶段要求
-/
def instrument_a983a44f3999_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "科技安全工作协调" "机制" "建立" = some true ∧ evidence "科技安全工作协调" "机制" "健全" = some true)
theorem rule_a983a44f3999_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_a983a44f3999_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "科技安全工作协调" "机制" "建立" = some true ∧ evidence "科技安全工作协调" "机制" "健全" = some true := by
  simp [instrument_a983a44f3999_7]
example : instrument_a983a44f3999_7 true (fun n k _ => some (n == "科技安全工作协调" && k == "机制")) = true := by decide
example : instrument_a983a44f3999_7 true (fun _ _ _ => none) = false := by decide
example : instrument_a983a44f3999_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_a983a44f3999_7 false (fun _ _ _ => some true) = false := by decide
example : instrument_a983a44f3999_7 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十二条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_9287342dd5f6_22 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_9287342dd5f6_22 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_9287342dd5f6_22 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_9287342dd5f6_22]
example : instrument_9287342dd5f6_22 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_9287342dd5f6_22 true (fun _ _ _ => none) = false := by decide
example : instrument_9287342dd5f6_22 true (fun _ _ _ => some false) = false := by decide
example : instrument_9287342dd5f6_22 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十八条（节选）　建立健全危及铁路行车安全紧急情形的报警处置机制
制度或文件的并列阶段要求
-/
def instrument_4dbc59060259_38 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "危及铁路行车安全紧急情形的报警处置" "机制" "建立" = some true ∧ evidence "危及铁路行车安全紧急情形的报警处置" "机制" "健全" = some true)
theorem rule_4dbc59060259_38 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_4dbc59060259_38 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "危及铁路行车安全紧急情形的报警处置" "机制" "建立" = some true ∧ evidence "危及铁路行车安全紧急情形的报警处置" "机制" "健全" = some true := by
  simp [instrument_4dbc59060259_38]
example : instrument_4dbc59060259_38 true (fun n k _ => some (n == "危及铁路行车安全紧急情形的报警处置" && k == "机制")) = true := by decide
example : instrument_4dbc59060259_38 true (fun _ _ _ => none) = false := by decide
example : instrument_4dbc59060259_38 true (fun _ _ _ => some false) = false := by decide
example : instrument_4dbc59060259_38 false (fun _ _ _ => some true) = false := by decide
example : instrument_4dbc59060259_38 true (fun _ _ s => some (s == "建立")) = false := by decide

end LocalLaw.Supplement
