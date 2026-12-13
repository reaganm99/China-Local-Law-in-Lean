import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第四条（节选）　依照有关法律、法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_7effc0f8ff6e_4 : List String := ["法律", "法规"]
def sourceMatch_7effc0f8ff6e_4 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_7effc0f8ff6e_4 ∧ relation = "依照有关的规定")
theorem rule_7effc0f8ff6e_4 (m v p : Bool) (c r : String) :
    sourceMatch_7effc0f8ff6e_4 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_7effc0f8ff6e_4 ∧ r = "依照有关的规定" := by
  simp [sourceMatch_7effc0f8ff6e_4]
example : sourceMatch_7effc0f8ff6e_4 true true true "法律" "依照有关的规定" = true := by decide
example : sourceMatch_7effc0f8ff6e_4 true true true "法规" "依照有关的规定" = true := by decide
example : sourceMatch_7effc0f8ff6e_4 true true true "内部工作报告" "依照有关的规定" = false := by decide
example : sourceMatch_7effc0f8ff6e_4 true true false "法律" "依照有关的规定" = false := by decide
example : sourceMatch_7effc0f8ff6e_4 true false true "法规" "依照有关的规定" = false := by decide
example : sourceMatch_7effc0f8ff6e_4 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十三条（节选）　法律、法规规定的其他条件
兜底项列明的依据及事项类型
-/
def sourceTypes_25adf47f94ad_33 : List String := ["法律", "法规"]
def sourceMatch_25adf47f94ad_33 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_25adf47f94ad_33 ∧ relation = "规定的其他条件")
theorem rule_25adf47f94ad_33 (m v p : Bool) (c r : String) :
    sourceMatch_25adf47f94ad_33 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_25adf47f94ad_33 ∧ r = "规定的其他条件" := by
  simp [sourceMatch_25adf47f94ad_33]
example : sourceMatch_25adf47f94ad_33 true true true "法律" "规定的其他条件" = true := by decide
example : sourceMatch_25adf47f94ad_33 true true true "法规" "规定的其他条件" = true := by decide
example : sourceMatch_25adf47f94ad_33 true true true "内部工作报告" "规定的其他条件" = false := by decide
example : sourceMatch_25adf47f94ad_33 true true false "法律" "规定的其他条件" = false := by decide
example : sourceMatch_25adf47f94ad_33 true false true "法规" "规定的其他条件" = false := by decide
example : sourceMatch_25adf47f94ad_33 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第三十八条（节选）　适用法律、法规、规章的有关规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_ad20becafe1b_38 : List String := ["法律", "法规", "规章"]
def sourceMatch_ad20becafe1b_38 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_ad20becafe1b_38 ∧ relation = "适用的有关规定")
theorem rule_ad20becafe1b_38 (m v p : Bool) (c r : String) :
    sourceMatch_ad20becafe1b_38 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ad20becafe1b_38 ∧ r = "适用的有关规定" := by
  simp [sourceMatch_ad20becafe1b_38]
example : sourceMatch_ad20becafe1b_38 true true true "法律" "适用的有关规定" = true := by decide
example : sourceMatch_ad20becafe1b_38 true true true "规章" "适用的有关规定" = true := by decide
example : sourceMatch_ad20becafe1b_38 true true true "内部工作报告" "适用的有关规定" = false := by decide
example : sourceMatch_ad20becafe1b_38 true true false "法律" "适用的有关规定" = false := by decide
example : sourceMatch_ad20becafe1b_38 true false true "规章" "适用的有关规定" = false := by decide
example : sourceMatch_ad20becafe1b_38 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第十四条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_fc34e37477a7_14 : List String := ["法律", "法规"]
def sourceMatch_fc34e37477a7_14 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_fc34e37477a7_14 ∧ relation = "同一事项另有规定")
theorem rule_fc34e37477a7_14 (m v p : Bool) (c r : String) :
    sourceMatch_fc34e37477a7_14 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_fc34e37477a7_14 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_fc34e37477a7_14]
example : sourceMatch_fc34e37477a7_14 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_fc34e37477a7_14 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_fc34e37477a7_14 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_fc34e37477a7_14 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_fc34e37477a7_14 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_fc34e37477a7_14 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第八十条（节选）　依照有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_f8d99323e4e3_80 : List String := ["法律", "法规"]
def sourceMatch_f8d99323e4e3_80 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_f8d99323e4e3_80 ∧ relation = "依照有关的规定执行")
theorem rule_f8d99323e4e3_80 (m v p : Bool) (c r : String) :
    sourceMatch_f8d99323e4e3_80 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_f8d99323e4e3_80 ∧ r = "依照有关的规定执行" := by
  simp [sourceMatch_f8d99323e4e3_80]
example : sourceMatch_f8d99323e4e3_80 true true true "法律" "依照有关的规定执行" = true := by decide
example : sourceMatch_f8d99323e4e3_80 true true true "法规" "依照有关的规定执行" = true := by decide
example : sourceMatch_f8d99323e4e3_80 true true true "内部工作报告" "依照有关的规定执行" = false := by decide
example : sourceMatch_f8d99323e4e3_80 true true false "法律" "依照有关的规定执行" = false := by decide
example : sourceMatch_f8d99323e4e3_80 true false true "法规" "依照有关的规定执行" = false := by decide
example : sourceMatch_f8d99323e4e3_80 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第十三条（节选）　法律、法规规定的其他劳动法律监督事项
兜底项列明的依据及事项类型
-/
def sourceTypes_6d6846166020_13 : List String := ["法律", "法规"]
def sourceMatch_6d6846166020_13 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_6d6846166020_13 ∧ relation = "规定的其他劳动法律监督事项")
theorem rule_6d6846166020_13 (m v p : Bool) (c r : String) :
    sourceMatch_6d6846166020_13 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_6d6846166020_13 ∧ r = "规定的其他劳动法律监督事项" := by
  simp [sourceMatch_6d6846166020_13]
example : sourceMatch_6d6846166020_13 true true true "法律" "规定的其他劳动法律监督事项" = true := by decide
example : sourceMatch_6d6846166020_13 true true true "法规" "规定的其他劳动法律监督事项" = true := by decide
example : sourceMatch_6d6846166020_13 true true true "内部工作报告" "规定的其他劳动法律监督事项" = false := by decide
example : sourceMatch_6d6846166020_13 true true false "法律" "规定的其他劳动法律监督事项" = false := by decide
example : sourceMatch_6d6846166020_13 true false true "法规" "规定的其他劳动法律监督事项" = false := by decide
example : sourceMatch_6d6846166020_13 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第四十八条（节选）　符合法律、法规规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_b7e696fad17c_48 : List String := ["法律", "法规"]
def sourceMatch_b7e696fad17c_48 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_b7e696fad17c_48 ∧ relation = "符合规定")
theorem rule_b7e696fad17c_48 (m v p : Bool) (c r : String) :
    sourceMatch_b7e696fad17c_48 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_b7e696fad17c_48 ∧ r = "符合规定" := by
  simp [sourceMatch_b7e696fad17c_48]
example : sourceMatch_b7e696fad17c_48 true true true "法律" "符合规定" = true := by decide
example : sourceMatch_b7e696fad17c_48 true true true "法规" "符合规定" = true := by decide
example : sourceMatch_b7e696fad17c_48 true true true "内部工作报告" "符合规定" = false := by decide
example : sourceMatch_b7e696fad17c_48 true true false "法律" "符合规定" = false := by decide
example : sourceMatch_b7e696fad17c_48 true false true "法规" "符合规定" = false := by decide
example : sourceMatch_b7e696fad17c_48 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第六十二条（节选）　依照国家有关法律、行政法规规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_d9e5e12fe0d8_62 : List String := ["法律", "行政法规"]
def sourceMatch_d9e5e12fe0d8_62 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_d9e5e12fe0d8_62 ∧ relation = "依照国家有关规定执行")
theorem rule_d9e5e12fe0d8_62 (m v p : Bool) (c r : String) :
    sourceMatch_d9e5e12fe0d8_62 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_d9e5e12fe0d8_62 ∧ r = "依照国家有关规定执行" := by
  simp [sourceMatch_d9e5e12fe0d8_62]
example : sourceMatch_d9e5e12fe0d8_62 true true true "法律" "依照国家有关规定执行" = true := by decide
example : sourceMatch_d9e5e12fe0d8_62 true true true "行政法规" "依照国家有关规定执行" = true := by decide
example : sourceMatch_d9e5e12fe0d8_62 true true true "内部工作报告" "依照国家有关规定执行" = false := by decide
example : sourceMatch_d9e5e12fe0d8_62 true true false "法律" "依照国家有关规定执行" = false := by decide
example : sourceMatch_d9e5e12fe0d8_62 true false true "行政法规" "依照国家有关规定执行" = false := by decide
example : sourceMatch_d9e5e12fe0d8_62 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第五十一条（节选）　依照有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_14f0b1457cd0_51 : List String := ["法律", "法规"]
def sourceMatch_14f0b1457cd0_51 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_14f0b1457cd0_51 ∧ relation = "依照有关的规定执行")
theorem rule_14f0b1457cd0_51 (m v p : Bool) (c r : String) :
    sourceMatch_14f0b1457cd0_51 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_14f0b1457cd0_51 ∧ r = "依照有关的规定执行" := by
  simp [sourceMatch_14f0b1457cd0_51]
example : sourceMatch_14f0b1457cd0_51 true true true "法律" "依照有关的规定执行" = true := by decide
example : sourceMatch_14f0b1457cd0_51 true true true "法规" "依照有关的规定执行" = true := by decide
example : sourceMatch_14f0b1457cd0_51 true true true "内部工作报告" "依照有关的规定执行" = false := by decide
example : sourceMatch_14f0b1457cd0_51 true true false "法律" "依照有关的规定执行" = false := by decide
example : sourceMatch_14f0b1457cd0_51 true false true "法规" "依照有关的规定执行" = false := by decide
example : sourceMatch_14f0b1457cd0_51 true true true "法律" "其他衔接事项" = false := by decide

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第五十三条（节选）　符合法律、法规规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_6408202c07ad_53 : List String := ["法律", "法规"]
def sourceMatch_6408202c07ad_53 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_6408202c07ad_53 ∧ relation = "符合规定")
theorem rule_6408202c07ad_53 (m v p : Bool) (c r : String) :
    sourceMatch_6408202c07ad_53 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_6408202c07ad_53 ∧ r = "符合规定" := by
  simp [sourceMatch_6408202c07ad_53]
example : sourceMatch_6408202c07ad_53 true true true "法律" "符合规定" = true := by decide
example : sourceMatch_6408202c07ad_53 true true true "法规" "符合规定" = true := by decide
example : sourceMatch_6408202c07ad_53 true true true "内部工作报告" "符合规定" = false := by decide
example : sourceMatch_6408202c07ad_53 true true false "法律" "符合规定" = false := by decide
example : sourceMatch_6408202c07ad_53 true false true "法规" "符合规定" = false := by decide
example : sourceMatch_6408202c07ad_53 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
