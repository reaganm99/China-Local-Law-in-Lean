import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十条（节选）　完善口岸安全风险防控机制
制度或文件的指定形成与实施阶段
-/
def instrument_ad3144615eaa_30 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "口岸安全风险防控" "机制" "完善" = some true)
theorem rule_ad3144615eaa_30 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ad3144615eaa_30 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "口岸安全风险防控" "机制" "完善" = some true := by
  simp [instrument_ad3144615eaa_30]
example : instrument_ad3144615eaa_30 true (fun n k _ => some (n == "口岸安全风险防控" && k == "机制")) = true := by decide
example : instrument_ad3144615eaa_30 true (fun _ _ _ => none) = false := by decide
example : instrument_ad3144615eaa_30 true (fun _ _ _ => some false) = false := by decide
example : instrument_ad3144615eaa_30 false (fun _ _ _ => some true) = false := by decide

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十二条（节选）　完善服务贸易市场准入制度
制度或文件的指定形成与实施阶段
-/
def instrument_ad3144615eaa_32 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "服务贸易市场准入" "制度" "完善" = some true)
theorem rule_ad3144615eaa_32 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ad3144615eaa_32 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "服务贸易市场准入" "制度" "完善" = some true := by
  simp [instrument_ad3144615eaa_32]
example : instrument_ad3144615eaa_32 true (fun n k _ => some (n == "服务贸易市场准入" && k == "制度")) = true := by decide
example : instrument_ad3144615eaa_32 true (fun _ _ _ => none) = false := by decide
example : instrument_ad3144615eaa_32 true (fun _ _ _ => some false) = false := by decide
example : instrument_ad3144615eaa_32 false (fun _ _ _ => some true) = false := by decide

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十六条（节选）　完善工资支付保障体系
制度或文件的指定形成与实施阶段
-/
def instrument_ad3144615eaa_46 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "工资支付保障" "体系" "完善" = some true)
theorem rule_ad3144615eaa_46 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ad3144615eaa_46 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "工资支付保障" "体系" "完善" = some true := by
  simp [instrument_ad3144615eaa_46]
example : instrument_ad3144615eaa_46 true (fun n k _ => some (n == "工资支付保障" && k == "体系")) = true := by decide
example : instrument_ad3144615eaa_46 true (fun _ _ _ => none) = false := by decide
example : instrument_ad3144615eaa_46 true (fun _ _ _ => some false) = false := by decide
example : instrument_ad3144615eaa_46 false (fun _ _ _ => some true) = false := by decide

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十三条（节选）　建立产业协作发展和收益分享机制
制度或文件的指定形成与实施阶段
-/
def instrument_ad3144615eaa_53 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "产业协作发展和收益分享" "机制" "建立" = some true)
theorem rule_ad3144615eaa_53 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ad3144615eaa_53 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "产业协作发展和收益分享" "机制" "建立" = some true := by
  simp [instrument_ad3144615eaa_53]
example : instrument_ad3144615eaa_53 true (fun n k _ => some (n == "产业协作发展和收益分享" && k == "机制")) = true := by decide
example : instrument_ad3144615eaa_53 true (fun _ _ _ => none) = false := by decide
example : instrument_ad3144615eaa_53 true (fun _ _ _ => some false) = false := by decide
example : instrument_ad3144615eaa_53 false (fun _ _ _ => some true) = false := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十八条（节选）　落实价格调控措施
制度或文件的指定形成与实施阶段
-/
def instrument_b18bf3acba7a_28 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "价格调控" "措施" "落实" = some true)
theorem rule_b18bf3acba7a_28 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_b18bf3acba7a_28 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "价格调控" "措施" "落实" = some true := by
  simp [instrument_b18bf3acba7a_28]
example : instrument_b18bf3acba7a_28 true (fun n k _ => some (n == "价格调控" && k == "措施")) = true := by decide
example : instrument_b18bf3acba7a_28 true (fun _ _ _ => none) = false := by decide
example : instrument_b18bf3acba7a_28 true (fun _ _ _ => some false) = false := by decide
example : instrument_b18bf3acba7a_28 false (fun _ _ _ => some true) = false := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第八条（节选）　建立森林防火联防机制
制度或文件的指定形成与实施阶段
-/
def instrument_b96fa3783d71_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "森林防火联防" "机制" "建立" = some true)
theorem rule_b96fa3783d71_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_b96fa3783d71_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "森林防火联防" "机制" "建立" = some true := by
  simp [instrument_b96fa3783d71_8]
example : instrument_b96fa3783d71_8 true (fun n k _ => some (n == "森林防火联防" && k == "机制")) = true := by decide
example : instrument_b96fa3783d71_8 true (fun _ _ _ => none) = false := by decide
example : instrument_b96fa3783d71_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_b96fa3783d71_8 false (fun _ _ _ => some true) = false := by decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第四十四条（节选）　建立绿色通道工作机制
制度或文件的指定形成与实施阶段
-/
def instrument_1228c84fcc44_44 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "绿色通道工作" "机制" "建立" = some true)
theorem rule_1228c84fcc44_44 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1228c84fcc44_44 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "绿色通道工作" "机制" "建立" = some true := by
  simp [instrument_1228c84fcc44_44]
example : instrument_1228c84fcc44_44 true (fun n k _ => some (n == "绿色通道工作" && k == "机制")) = true := by decide
example : instrument_1228c84fcc44_44 true (fun _ _ _ => none) = false := by decide
example : instrument_1228c84fcc44_44 true (fun _ _ _ => some false) = false := by decide
example : instrument_1228c84fcc44_44 false (fun _ _ _ => some true) = false := by decide

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二十三条（节选）　制定管护责任制
制度或文件的指定形成与实施阶段
-/
def instrument_1da57659e7a6_23 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "管护" "责任制" "制定" = some true)
theorem rule_1da57659e7a6_23 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1da57659e7a6_23 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "管护" "责任制" "制定" = some true := by
  simp [instrument_1da57659e7a6_23]
example : instrument_1da57659e7a6_23 true (fun n k _ => some (n == "管护" && k == "责任制")) = true := by decide
example : instrument_1da57659e7a6_23 true (fun _ _ _ => none) = false := by decide
example : instrument_1da57659e7a6_23 true (fun _ _ _ => some false) = false := by decide
example : instrument_1da57659e7a6_23 false (fun _ _ _ => some true) = false := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二十一条（节选）　执行蚕种质量标准
制度或文件的指定形成与实施阶段
-/
def instrument_d25c6b33b03c_21 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "蚕种质量" "标准" "执行" = some true)
theorem rule_d25c6b33b03c_21 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d25c6b33b03c_21 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "蚕种质量" "标准" "执行" = some true := by
  simp [instrument_d25c6b33b03c_21]
example : instrument_d25c6b33b03c_21 true (fun n k _ => some (n == "蚕种质量" && k == "标准")) = true := by decide
example : instrument_d25c6b33b03c_21 true (fun _ _ _ => none) = false := by decide
example : instrument_d25c6b33b03c_21 true (fun _ _ _ => some false) = false := by decide
example : instrument_d25c6b33b03c_21 false (fun _ _ _ => some true) = false := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第二十条（节选）　建立专门的收集处置系统
制度或文件的指定形成与实施阶段
-/
def instrument_a693e8884dc3_20 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "专门的收集处置" "系统" "建立" = some true)
theorem rule_a693e8884dc3_20 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_a693e8884dc3_20 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "专门的收集处置" "系统" "建立" = some true := by
  simp [instrument_a693e8884dc3_20]
example : instrument_a693e8884dc3_20 true (fun n k _ => some (n == "专门的收集处置" && k == "系统")) = true := by decide
example : instrument_a693e8884dc3_20 true (fun _ _ _ => none) = false := by decide
example : instrument_a693e8884dc3_20 true (fun _ _ _ => some false) = false := by decide
example : instrument_a693e8884dc3_20 false (fun _ _ _ => some true) = false := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第八条（节选）　建立数据分级分类共享机制
制度或文件的指定形成与实施阶段
-/
def instrument_48c372b2187b_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "数据分级分类共享" "机制" "建立" = some true)
theorem rule_48c372b2187b_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_48c372b2187b_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "数据分级分类共享" "机制" "建立" = some true := by
  simp [instrument_48c372b2187b_8]
example : instrument_48c372b2187b_8 true (fun n k _ => some (n == "数据分级分类共享" && k == "机制")) = true := by decide
example : instrument_48c372b2187b_8 true (fun _ _ _ => none) = false := by decide
example : instrument_48c372b2187b_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_48c372b2187b_8 false (fun _ _ _ => some true) = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第五条（节选）　组织编制总体规划
制度或文件的指定形成与实施阶段
-/
def instrument_e5ac3e7d973e_5 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "总体" "规划" "组织编制" = some true)
theorem rule_e5ac3e7d973e_5 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e5ac3e7d973e_5 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "总体" "规划" "组织编制" = some true := by
  simp [instrument_e5ac3e7d973e_5]
example : instrument_e5ac3e7d973e_5 true (fun n k _ => some (n == "总体" && k == "规划")) = true := by decide
example : instrument_e5ac3e7d973e_5 true (fun _ _ _ => none) = false := by decide
example : instrument_e5ac3e7d973e_5 true (fun _ _ _ => some false) = false := by decide
example : instrument_e5ac3e7d973e_5 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
