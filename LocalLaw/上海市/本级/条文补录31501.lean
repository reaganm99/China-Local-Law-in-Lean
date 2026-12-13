import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三条（节选）　完善正确处理人民内部矛盾工作机制
制度或文件的指定形成与实施阶段
-/
def instrument_6fc2556db1f8_3 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "正确处理人民内部矛盾工作" "机制" "完善" = some true)
theorem rule_6fc2556db1f8_3 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_6fc2556db1f8_3 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "正确处理人民内部矛盾工作" "机制" "完善" = some true := by
  simp [instrument_6fc2556db1f8_3]
example : instrument_6fc2556db1f8_3 true (fun n k _ => some (n == "正确处理人民内部矛盾工作" && k == "机制")) = true := by decide
example : instrument_6fc2556db1f8_3 true (fun _ _ _ => none) = false := by decide
example : instrument_6fc2556db1f8_3 true (fun _ _ _ => some false) = false := by decide
example : instrument_6fc2556db1f8_3 false (fun _ _ _ => some true) = false := by decide

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四条（节选）　建立和完善公共卫生应急管理体系
制度或文件的并列阶段要求
-/
def instrument_ebc060a6c84f_4 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "公共卫生应急管理" "体系" "建立" = some true ∧ evidence "公共卫生应急管理" "体系" "完善" = some true)
theorem rule_ebc060a6c84f_4 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ebc060a6c84f_4 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "公共卫生应急管理" "体系" "建立" = some true ∧ evidence "公共卫生应急管理" "体系" "完善" = some true := by
  simp [instrument_ebc060a6c84f_4]
example : instrument_ebc060a6c84f_4 true (fun n k _ => some (n == "公共卫生应急管理" && k == "体系")) = true := by decide
example : instrument_ebc060a6c84f_4 true (fun _ _ _ => none) = false := by decide
example : instrument_ebc060a6c84f_4 true (fun _ _ _ => some false) = false := by decide
example : instrument_ebc060a6c84f_4 false (fun _ _ _ => some true) = false := by decide
example : instrument_ebc060a6c84f_4 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第七条（节选）　完善进口博览会跨区域协同服务保障机制
制度或文件的指定形成与实施阶段
-/
def instrument_ef47906d77e0_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "进口博览会跨区域协同服务保障" "机制" "完善" = some true)
theorem rule_ef47906d77e0_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ef47906d77e0_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "进口博览会跨区域协同服务保障" "机制" "完善" = some true := by
  simp [instrument_ef47906d77e0_7]
example : instrument_ef47906d77e0_7 true (fun n k _ => some (n == "进口博览会跨区域协同服务保障" && k == "机制")) = true := by decide
example : instrument_ef47906d77e0_7 true (fun _ _ _ => none) = false := by decide
example : instrument_ef47906d77e0_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_ef47906d77e0_7 false (fun _ _ _ => some true) = false := by decide

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十四条（节选）　实施档案人才培养计划
制度或文件的指定形成与实施阶段
-/
def instrument_d5645e67f5b6_14 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "档案人才培养" "计划" "实施" = some true)
theorem rule_d5645e67f5b6_14 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d5645e67f5b6_14 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "档案人才培养" "计划" "实施" = some true := by
  simp [instrument_d5645e67f5b6_14]
example : instrument_d5645e67f5b6_14 true (fun n k _ => some (n == "档案人才培养" && k == "计划")) = true := by decide
example : instrument_d5645e67f5b6_14 true (fun _ _ _ => none) = false := by decide
example : instrument_d5645e67f5b6_14 true (fun _ _ _ => some false) = false := by decide
example : instrument_d5645e67f5b6_14 false (fun _ _ _ => some true) = false := by decide

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第五十六条（节选）　建立民营经济组织的社会责任评价体系
制度或文件的指定形成与实施阶段
-/
def instrument_c452535b2b0c_56 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "民营经济组织的社会责任评价" "体系" "建立" = some true)
theorem rule_c452535b2b0c_56 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c452535b2b0c_56 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "民营经济组织的社会责任评价" "体系" "建立" = some true := by
  simp [instrument_c452535b2b0c_56]
example : instrument_c452535b2b0c_56 true (fun n k _ => some (n == "民营经济组织的社会责任评价" && k == "体系")) = true := by decide
example : instrument_c452535b2b0c_56 true (fun _ _ _ => none) = false := by decide
example : instrument_c452535b2b0c_56 true (fun _ _ _ => some false) = false := by decide
example : instrument_c452535b2b0c_56 false (fun _ _ _ => some true) = false := by decide

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第七条（节选）　建立水上搜救信息化指挥平台
制度或文件的指定形成与实施阶段
-/
def instrument_c2f81e80b2e6_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "水上搜救信息化指挥" "平台" "建立" = some true)
theorem rule_c2f81e80b2e6_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c2f81e80b2e6_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "水上搜救信息化指挥" "平台" "建立" = some true := by
  simp [instrument_c2f81e80b2e6_7]
example : instrument_c2f81e80b2e6_7 true (fun n k _ => some (n == "水上搜救信息化指挥" && k == "平台")) = true := by decide
example : instrument_c2f81e80b2e6_7 true (fun _ _ _ => none) = false := by decide
example : instrument_c2f81e80b2e6_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_c2f81e80b2e6_7 false (fun _ _ _ => some true) = false := by decide

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十五条（节选）　执行环境影响评价制度
制度或文件的指定形成与实施阶段
-/
def instrument_572b20767c6d_15 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "环境影响评价" "制度" "执行" = some true)
theorem rule_572b20767c6d_15 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_572b20767c6d_15 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "环境影响评价" "制度" "执行" = some true := by
  simp [instrument_572b20767c6d_15]
example : instrument_572b20767c6d_15 true (fun n k _ => some (n == "环境影响评价" && k == "制度")) = true := by decide
example : instrument_572b20767c6d_15 true (fun _ _ _ => none) = false := by decide
example : instrument_572b20767c6d_15 true (fun _ _ _ => some false) = false := by decide
example : instrument_572b20767c6d_15 false (fun _ _ _ => some true) = false := by decide

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第十五条（节选）　建立各种相应的规章制度
制度或文件的指定形成与实施阶段
-/
def instrument_7e65e32e17f3_15 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "各种相应的规章" "制度" "建立" = some true)
theorem rule_7e65e32e17f3_15 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_7e65e32e17f3_15 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "各种相应的规章" "制度" "建立" = some true := by
  simp [instrument_7e65e32e17f3_15]
example : instrument_7e65e32e17f3_15 true (fun n k _ => some (n == "各种相应的规章" && k == "制度")) = true := by decide
example : instrument_7e65e32e17f3_15 true (fun _ _ _ => none) = false := by decide
example : instrument_7e65e32e17f3_15 true (fun _ _ _ => some false) = false := by decide
example : instrument_7e65e32e17f3_15 false (fun _ _ _ => some true) = false := by decide

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十四条（节选）　建立协同研究创新平台
制度或文件的指定形成与实施阶段
-/
def instrument_0b9a2e7e1cb4_14 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "协同研究创新" "平台" "建立" = some true)
theorem rule_0b9a2e7e1cb4_14 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0b9a2e7e1cb4_14 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "协同研究创新" "平台" "建立" = some true := by
  simp [instrument_0b9a2e7e1cb4_14]
example : instrument_0b9a2e7e1cb4_14 true (fun n k _ => some (n == "协同研究创新" && k == "平台")) = true := by decide
example : instrument_0b9a2e7e1cb4_14 true (fun _ _ _ => none) = false := by decide
example : instrument_0b9a2e7e1cb4_14 true (fun _ _ _ => some false) = false := by decide
example : instrument_0b9a2e7e1cb4_14 false (fun _ _ _ => some true) = false := by decide

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十五条（节选）　建立医疗卫生机构伦理协作审查机制
制度或文件的指定形成与实施阶段
-/
def instrument_0b9a2e7e1cb4_15 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "医疗卫生机构伦理协作审查" "机制" "建立" = some true)
theorem rule_0b9a2e7e1cb4_15 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0b9a2e7e1cb4_15 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "医疗卫生机构伦理协作审查" "机制" "建立" = some true := by
  simp [instrument_0b9a2e7e1cb4_15]
example : instrument_0b9a2e7e1cb4_15 true (fun n k _ => some (n == "医疗卫生机构伦理协作审查" && k == "机制")) = true := by decide
example : instrument_0b9a2e7e1cb4_15 true (fun _ _ _ => none) = false := by decide
example : instrument_0b9a2e7e1cb4_15 true (fun _ _ _ => some false) = false := by decide
example : instrument_0b9a2e7e1cb4_15 false (fun _ _ _ => some true) = false := by decide

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十四条（节选）　建立针对临港新片区的全面风险防范工作机制
制度或文件的指定形成与实施阶段
-/
def instrument_cfdad18b2283_44 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "针对临港新片区的全面风险防范工作" "机制" "建立" = some true)
theorem rule_cfdad18b2283_44 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_cfdad18b2283_44 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "针对临港新片区的全面风险防范工作" "机制" "建立" = some true := by
  simp [instrument_cfdad18b2283_44]
example : instrument_cfdad18b2283_44 true (fun n k _ => some (n == "针对临港新片区的全面风险防范工作" && k == "机制")) = true := by decide
example : instrument_cfdad18b2283_44 true (fun _ _ _ => none) = false := by decide
example : instrument_cfdad18b2283_44 true (fun _ _ _ => some false) = false := by decide
example : instrument_cfdad18b2283_44 false (fun _ _ _ => some true) = false := by decide

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十一条（节选）　完善金融市场体系
制度或文件的指定形成与实施阶段
-/
def instrument_61edc11408c6_21 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "金融市场" "体系" "完善" = some true)
theorem rule_61edc11408c6_21 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_61edc11408c6_21 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "金融市场" "体系" "完善" = some true := by
  simp [instrument_61edc11408c6_21]
example : instrument_61edc11408c6_21 true (fun n k _ => some (n == "金融市场" && k == "体系")) = true := by decide
example : instrument_61edc11408c6_21 true (fun _ _ _ => none) = false := by decide
example : instrument_61edc11408c6_21 true (fun _ _ _ => some false) = false := by decide
example : instrument_61edc11408c6_21 false (fun _ _ _ => some true) = false := by decide

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十三条（节选）　建立合作机制
制度或文件的指定形成与实施阶段
-/
def instrument_61edc11408c6_63 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "合作" "机制" "建立" = some true)
theorem rule_61edc11408c6_63 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_61edc11408c6_63 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "合作" "机制" "建立" = some true := by
  simp [instrument_61edc11408c6_63]
example : instrument_61edc11408c6_63 true (fun n k _ => some (n == "合作" && k == "机制")) = true := by decide
example : instrument_61edc11408c6_63 true (fun _ _ _ => none) = false := by decide
example : instrument_61edc11408c6_63 true (fun _ _ _ => some false) = false := by decide
example : instrument_61edc11408c6_63 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
