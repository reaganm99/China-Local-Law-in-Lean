import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第十二条（节选）　建立健全区市县乡村五级联动机制
制度或文件的并列阶段要求
-/
def instrument_a6a525d62e0b_12 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "区市县乡村五级联动" "机制" "建立" = some true ∧ evidence "区市县乡村五级联动" "机制" "健全" = some true)
theorem rule_a6a525d62e0b_12 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_a6a525d62e0b_12 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "区市县乡村五级联动" "机制" "建立" = some true ∧ evidence "区市县乡村五级联动" "机制" "健全" = some true := by
  simp [instrument_a6a525d62e0b_12]
example : instrument_a6a525d62e0b_12 true (fun n k _ => some (n == "区市县乡村五级联动" && k == "机制")) = true := by decide
example : instrument_a6a525d62e0b_12 true (fun _ _ _ => none) = false := by decide
example : instrument_a6a525d62e0b_12 true (fun _ _ _ => some false) = false := by decide
example : instrument_a6a525d62e0b_12 false (fun _ _ _ => some true) = false := by decide
example : instrument_a6a525d62e0b_12 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第六条（节选）　实行特殊保障措施
制度或文件的指定形成与实施阶段
-/
def instrument_b7c3d480147a_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "特殊保障" "措施" "实行" = some true)
theorem rule_b7c3d480147a_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_b7c3d480147a_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "特殊保障" "措施" "实行" = some true := by
  simp [instrument_b7c3d480147a_6]
example : instrument_b7c3d480147a_6 true (fun n k _ => some (n == "特殊保障" && k == "措施")) = true := by decide
example : instrument_b7c3d480147a_6 true (fun _ _ _ => none) = false := by decide
example : instrument_b7c3d480147a_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_b7c3d480147a_6 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第十二条（节选）　制定政策措施
制度或文件的指定形成与实施阶段
-/
def instrument_62a7c8aac3fc_12 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "政策" "措施" "制定" = some true)
theorem rule_62a7c8aac3fc_12 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_62a7c8aac3fc_12 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "政策" "措施" "制定" = some true := by
  simp [instrument_62a7c8aac3fc_12]
example : instrument_62a7c8aac3fc_12 true (fun n k _ => some (n == "政策" && k == "措施")) = true := by decide
example : instrument_62a7c8aac3fc_12 true (fun _ _ _ => none) = false := by decide
example : instrument_62a7c8aac3fc_12 true (fun _ _ _ => some false) = false := by decide
example : instrument_62a7c8aac3fc_12 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十四条（节选）　完善社会治安整体防控体系
制度或文件的指定形成与实施阶段
-/
def instrument_c64de994d8bc_14 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "社会治安整体防控" "体系" "完善" = some true)
theorem rule_c64de994d8bc_14 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c64de994d8bc_14 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "社会治安整体防控" "体系" "完善" = some true := by
  simp [instrument_c64de994d8bc_14]
example : instrument_c64de994d8bc_14 true (fun n k _ => some (n == "社会治安整体防控" && k == "体系")) = true := by decide
example : instrument_c64de994d8bc_14 true (fun _ _ _ => none) = false := by decide
example : instrument_c64de994d8bc_14 true (fun _ _ _ => some false) = false := by decide
example : instrument_c64de994d8bc_14 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十条（节选）　完善产供储销体系
制度或文件的指定形成与实施阶段
-/
def instrument_c64de994d8bc_20 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "产供储销" "体系" "完善" = some true)
theorem rule_c64de994d8bc_20 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c64de994d8bc_20 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "产供储销" "体系" "完善" = some true := by
  simp [instrument_c64de994d8bc_20]
example : instrument_c64de994d8bc_20 true (fun n k _ => some (n == "产供储销" && k == "体系")) = true := by decide
example : instrument_c64de994d8bc_20 true (fun _ _ _ => none) = false := by decide
example : instrument_c64de994d8bc_20 true (fun _ _ _ => some false) = false := by decide
example : instrument_c64de994d8bc_20 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十四条（节选）　完善边境管控协调联动机制
制度或文件的指定形成与实施阶段
-/
def instrument_c64de994d8bc_24 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "边境管控协调联动" "机制" "完善" = some true)
theorem rule_c64de994d8bc_24 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c64de994d8bc_24 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "边境管控协调联动" "机制" "完善" = some true := by
  simp [instrument_c64de994d8bc_24]
example : instrument_c64de994d8bc_24 true (fun n k _ => some (n == "边境管控协调联动" && k == "机制")) = true := by decide
example : instrument_c64de994d8bc_24 true (fun _ _ _ => none) = false := by decide
example : instrument_c64de994d8bc_24 true (fun _ _ _ => some false) = false := by decide
example : instrument_c64de994d8bc_24 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十七条（节选）　落实网络安全责任制
制度或文件的指定形成与实施阶段
-/
def instrument_c64de994d8bc_27 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "网络安全" "责任制" "落实" = some true)
theorem rule_c64de994d8bc_27 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c64de994d8bc_27 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "网络安全" "责任制" "落实" = some true := by
  simp [instrument_c64de994d8bc_27]
example : instrument_c64de994d8bc_27 true (fun n k _ => some (n == "网络安全" && k == "责任制")) = true := by decide
example : instrument_c64de994d8bc_27 true (fun _ _ _ => none) = false := by decide
example : instrument_c64de994d8bc_27 true (fun _ _ _ => some false) = false := by decide
example : instrument_c64de994d8bc_27 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第十九条（节选）　建立献血者信息保密制度
制度或文件的指定形成与实施阶段
-/
def instrument_942944ab0fa6_19 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "献血者信息保密" "制度" "建立" = some true)
theorem rule_942944ab0fa6_19 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_942944ab0fa6_19 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "献血者信息保密" "制度" "建立" = some true := by
  simp [instrument_942944ab0fa6_19]
example : instrument_942944ab0fa6_19 true (fun n k _ => some (n == "献血者信息保密" && k == "制度")) = true := by decide
example : instrument_942944ab0fa6_19 true (fun _ _ _ => none) = false := by decide
example : instrument_942944ab0fa6_19 true (fun _ _ _ => some false) = false := by decide
example : instrument_942944ab0fa6_19 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十四条（节选）　建立跨行政区域生态保护执法协调机制
制度或文件的指定形成与实施阶段
-/
def instrument_ded72bf6e466_44 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "跨行政区域生态保护执法协调" "机制" "建立" = some true)
theorem rule_ded72bf6e466_44 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ded72bf6e466_44 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "跨行政区域生态保护执法协调" "机制" "建立" = some true := by
  simp [instrument_ded72bf6e466_44]
example : instrument_ded72bf6e466_44 true (fun n k _ => some (n == "跨行政区域生态保护执法协调" && k == "机制")) = true := by decide
example : instrument_ded72bf6e466_44 true (fun _ _ _ => none) = false := by decide
example : instrument_ded72bf6e466_44 true (fun _ _ _ => some false) = false := by decide
example : instrument_ded72bf6e466_44 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第十五条（节选）　建立统一的服务管理平台
制度或文件的指定形成与实施阶段
-/
def instrument_80f33d97f99c_15 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "统一的服务管理" "平台" "建立" = some true)
theorem rule_80f33d97f99c_15 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_80f33d97f99c_15 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "统一的服务管理" "平台" "建立" = some true := by
  simp [instrument_80f33d97f99c_15]
example : instrument_80f33d97f99c_15 true (fun n k _ => some (n == "统一的服务管理" && k == "平台")) = true := by decide
example : instrument_80f33d97f99c_15 true (fun _ _ _ => none) = false := by decide
example : instrument_80f33d97f99c_15 true (fun _ _ _ => some false) = false := by decide
example : instrument_80f33d97f99c_15 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十八条（节选）　健全处置民族宗教领域风险隐患机制
制度或文件的指定形成与实施阶段
-/
def instrument_a8e2555458c8_18 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "处置民族宗教领域风险隐患" "机制" "健全" = some true)
theorem rule_a8e2555458c8_18 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_a8e2555458c8_18 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "处置民族宗教领域风险隐患" "机制" "健全" = some true := by
  simp [instrument_a8e2555458c8_18]
example : instrument_a8e2555458c8_18 true (fun n k _ => some (n == "处置民族宗教领域风险隐患" && k == "机制")) = true := by decide
example : instrument_a8e2555458c8_18 true (fun _ _ _ => none) = false := by decide
example : instrument_a8e2555458c8_18 true (fun _ _ _ => some false) = false := by decide
example : instrument_a8e2555458c8_18 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第五条（节选）　实施自治区网络信息安全重要政策
制度或文件的指定形成与实施阶段
-/
def instrument_40f5add89353_5 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "自治区网络信息安全重要" "政策" "实施" = some true)
theorem rule_40f5add89353_5 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_40f5add89353_5 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "自治区网络信息安全重要" "政策" "实施" = some true := by
  simp [instrument_40f5add89353_5]
example : instrument_40f5add89353_5 true (fun n k _ => some (n == "自治区网络信息安全重要" && k == "政策")) = true := by decide
example : instrument_40f5add89353_5 true (fun _ _ _ => none) = false := by decide
example : instrument_40f5add89353_5 true (fun _ _ _ => some false) = false := by decide
example : instrument_40f5add89353_5 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第二十一条（节选）　建立健康档案
制度或文件的指定形成与实施阶段
-/
def instrument_bcd8c72adc58_21 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "健康" "档案" "建立" = some true)
theorem rule_bcd8c72adc58_21 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_bcd8c72adc58_21 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "健康" "档案" "建立" = some true := by
  simp [instrument_bcd8c72adc58_21]
example : instrument_bcd8c72adc58_21 true (fun n k _ => some (n == "健康" && k == "档案")) = true := by decide
example : instrument_bcd8c72adc58_21 true (fun _ _ _ => none) = false := by decide
example : instrument_bcd8c72adc58_21 true (fun _ _ _ => some false) = false := by decide
example : instrument_bcd8c72adc58_21 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
