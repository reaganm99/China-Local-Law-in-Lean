import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十二条（节选）　建立进出口产品风险预警快速反应机制
制度或文件的指定形成与实施阶段
-/
def instrument_91637a509686_32 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "进出口产品风险预警快速反应" "机制" "建立" = some true)
theorem rule_91637a509686_32 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_91637a509686_32 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "进出口产品风险预警快速反应" "机制" "建立" = some true := by
  simp [instrument_91637a509686_32]
example : instrument_91637a509686_32 true (fun n k _ => some (n == "进出口产品风险预警快速反应" && k == "机制")) = true := by decide
example : instrument_91637a509686_32 true (fun _ _ _ => none) = false := by decide
example : instrument_91637a509686_32 true (fun _ _ _ => some false) = false := by decide
example : instrument_91637a509686_32 false (fun _ _ _ => some true) = false := by decide

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四十五条（节选）　建立和完善科学技术成果商品化的市场机制
制度或文件的并列阶段要求
-/
def instrument_7a5747c9611a_45 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "科学技术成果商品化的市场" "机制" "建立" = some true ∧ evidence "科学技术成果商品化的市场" "机制" "完善" = some true)
theorem rule_7a5747c9611a_45 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_7a5747c9611a_45 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "科学技术成果商品化的市场" "机制" "建立" = some true ∧ evidence "科学技术成果商品化的市场" "机制" "完善" = some true := by
  simp [instrument_7a5747c9611a_45]
example : instrument_7a5747c9611a_45 true (fun n k _ => some (n == "科学技术成果商品化的市场" && k == "机制")) = true := by decide
example : instrument_7a5747c9611a_45 true (fun _ _ _ => none) = false := by decide
example : instrument_7a5747c9611a_45 true (fun _ _ _ => some false) = false := by decide
example : instrument_7a5747c9611a_45 false (fun _ _ _ => some true) = false := by decide
example : instrument_7a5747c9611a_45 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十三条（节选）　设立引导基金
制度或文件的指定形成与实施阶段
-/
def instrument_063ba18f75c9_23 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "引导" "基金" "设立" = some true)
theorem rule_063ba18f75c9_23 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_063ba18f75c9_23 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "引导" "基金" "设立" = some true := by
  simp [instrument_063ba18f75c9_23]
example : instrument_063ba18f75c9_23 true (fun n k _ => some (n == "引导" && k == "基金")) = true := by decide
example : instrument_063ba18f75c9_23 true (fun _ _ _ => none) = false := by decide
example : instrument_063ba18f75c9_23 true (fun _ _ _ => some false) = false := by decide
example : instrument_063ba18f75c9_23 false (fun _ _ _ => some true) = false := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第二十条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_78a7762085a8_20 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_78a7762085a8_20 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_78a7762085a8_20 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_78a7762085a8_20]
example : instrument_78a7762085a8_20 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_78a7762085a8_20 true (fun _ _ _ => none) = false := by decide
example : instrument_78a7762085a8_20 true (fun _ _ _ => some false) = false := by decide
example : instrument_78a7762085a8_20 false (fun _ _ _ => some true) = false := by decide

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十一条（节选）　执行国家和省农机监理机构的规定
制度或文件的指定形成与实施阶段
-/
def instrument_20cb3e65ad13_11 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "国家和省农机监理机构的" "规定" "执行" = some true)
theorem rule_20cb3e65ad13_11 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_20cb3e65ad13_11 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "国家和省农机监理机构的" "规定" "执行" = some true := by
  simp [instrument_20cb3e65ad13_11]
example : instrument_20cb3e65ad13_11 true (fun n k _ => some (n == "国家和省农机监理机构的" && k == "规定")) = true := by decide
example : instrument_20cb3e65ad13_11 true (fun _ _ _ => none) = false := by decide
example : instrument_20cb3e65ad13_11 true (fun _ _ _ => some false) = false := by decide
example : instrument_20cb3e65ad13_11 false (fun _ _ _ => some true) = false := by decide

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第十八条（节选）　实行失业率监控制度
制度或文件的指定形成与实施阶段
-/
def instrument_1a799242c1e6_18 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "失业率监控" "制度" "实行" = some true)
theorem rule_1a799242c1e6_18 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1a799242c1e6_18 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "失业率监控" "制度" "实行" = some true := by
  simp [instrument_1a799242c1e6_18]
example : instrument_1a799242c1e6_18 true (fun n k _ => some (n == "失业率监控" && k == "制度")) = true := by decide
example : instrument_1a799242c1e6_18 true (fun _ _ _ => none) = false := by decide
example : instrument_1a799242c1e6_18 true (fun _ _ _ => some false) = false := by decide
example : instrument_1a799242c1e6_18 false (fun _ _ _ => some true) = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十二条（节选）　执行国家检测标准
制度或文件的指定形成与实施阶段
-/
def instrument_401aef5601ea_22 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "国家检测" "标准" "执行" = some true)
theorem rule_401aef5601ea_22 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_401aef5601ea_22 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "国家检测" "标准" "执行" = some true := by
  simp [instrument_401aef5601ea_22]
example : instrument_401aef5601ea_22 true (fun n k _ => some (n == "国家检测" && k == "标准")) = true := by decide
example : instrument_401aef5601ea_22 true (fun _ _ _ => none) = false := by decide
example : instrument_401aef5601ea_22 true (fun _ _ _ => some false) = false := by decide
example : instrument_401aef5601ea_22 false (fun _ _ _ => some true) = false := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十八条（节选）　实行逐级转诊制度
制度或文件的指定形成与实施阶段
-/
def instrument_edad8907ec2f_28 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "逐级转诊" "制度" "实行" = some true)
theorem rule_edad8907ec2f_28 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_edad8907ec2f_28 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "逐级转诊" "制度" "实行" = some true := by
  simp [instrument_edad8907ec2f_28]
example : instrument_edad8907ec2f_28 true (fun n k _ => some (n == "逐级转诊" && k == "制度")) = true := by decide
example : instrument_edad8907ec2f_28 true (fun _ _ _ => none) = false := by decide
example : instrument_edad8907ec2f_28 true (fun _ _ _ => some false) = false := by decide
example : instrument_edad8907ec2f_28 false (fun _ _ _ => some true) = false := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第十六条（节选）　执行养殖生产技术标准
制度或文件的指定形成与实施阶段
-/
def instrument_2d2efe5c1d31_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "养殖生产技术" "标准" "执行" = some true)
theorem rule_2d2efe5c1d31_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_2d2efe5c1d31_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "养殖生产技术" "标准" "执行" = some true := by
  simp [instrument_2d2efe5c1d31_16]
example : instrument_2d2efe5c1d31_16 true (fun n k _ => some (n == "养殖生产技术" && k == "标准")) = true := by decide
example : instrument_2d2efe5c1d31_16 true (fun _ _ _ => none) = false := by decide
example : instrument_2d2efe5c1d31_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_2d2efe5c1d31_16 false (fun _ _ _ => some true) = false := by decide

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第四条（节选）　推行社会治安责任制
制度或文件的指定形成与实施阶段
-/
def instrument_7782c8f83ee5_4 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "社会治安" "责任制" "推行" = some true)
theorem rule_7782c8f83ee5_4 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_7782c8f83ee5_4 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "社会治安" "责任制" "推行" = some true := by
  simp [instrument_7782c8f83ee5_4]
example : instrument_7782c8f83ee5_4 true (fun n k _ => some (n == "社会治安" && k == "责任制")) = true := by decide
example : instrument_7782c8f83ee5_4 true (fun _ _ _ => none) = false := by decide
example : instrument_7782c8f83ee5_4 true (fun _ _ _ => some false) = false := by decide
example : instrument_7782c8f83ee5_4 false (fun _ _ _ => some true) = false := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第四十八条（节选）　制定具体管理办法
制度或文件的指定形成与实施阶段
-/
def instrument_e18947a3f914_48 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "具体管理" "办法" "制定" = some true)
theorem rule_e18947a3f914_48 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e18947a3f914_48 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "具体管理" "办法" "制定" = some true := by
  simp [instrument_e18947a3f914_48]
example : instrument_e18947a3f914_48 true (fun n k _ => some (n == "具体管理" && k == "办法")) = true := by decide
example : instrument_e18947a3f914_48 true (fun _ _ _ => none) = false := by decide
example : instrument_e18947a3f914_48 true (fun _ _ _ => some false) = false := by decide
example : instrument_e18947a3f914_48 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
