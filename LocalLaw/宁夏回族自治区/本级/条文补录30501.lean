import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第四十四条（节选）　依照有关法律、行政法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_4a2c796ccf81_44 : List String := ["法律", "行政法规"]
def sourceMatch_4a2c796ccf81_44 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_4a2c796ccf81_44 ∧ relation = "依照有关的规定执行")
theorem rule_4a2c796ccf81_44 (m v p : Bool) (c r : String) :
    sourceMatch_4a2c796ccf81_44 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_4a2c796ccf81_44 ∧ r = "依照有关的规定执行" := by
  simp [sourceMatch_4a2c796ccf81_44]
example : sourceMatch_4a2c796ccf81_44 true true true "法律" "依照有关的规定执行" = true := by decide
example : sourceMatch_4a2c796ccf81_44 true true true "行政法规" "依照有关的规定执行" = true := by decide
example : sourceMatch_4a2c796ccf81_44 true true true "内部工作报告" "依照有关的规定执行" = false := by decide
example : sourceMatch_4a2c796ccf81_44 true true false "法律" "依照有关的规定执行" = false := by decide
example : sourceMatch_4a2c796ccf81_44 true false true "行政法规" "依照有关的规定执行" = false := by decide
example : sourceMatch_4a2c796ccf81_44 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十一条（节选）　法律、法规规定的其他义务
兜底项列明的依据及事项类型
-/
def sourceTypes_8f7023be3ad0_21 : List String := ["法律", "法规"]
def sourceMatch_8f7023be3ad0_21 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_8f7023be3ad0_21 ∧ relation = "规定的其他义务")
theorem rule_8f7023be3ad0_21 (m v p : Bool) (c r : String) :
    sourceMatch_8f7023be3ad0_21 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_8f7023be3ad0_21 ∧ r = "规定的其他义务" := by
  simp [sourceMatch_8f7023be3ad0_21]
example : sourceMatch_8f7023be3ad0_21 true true true "法律" "规定的其他义务" = true := by decide
example : sourceMatch_8f7023be3ad0_21 true true true "法规" "规定的其他义务" = true := by decide
example : sourceMatch_8f7023be3ad0_21 true true true "内部工作报告" "规定的其他义务" = false := by decide
example : sourceMatch_8f7023be3ad0_21 true true false "法律" "规定的其他义务" = false := by decide
example : sourceMatch_8f7023be3ad0_21 true false true "法规" "规定的其他义务" = false := by decide
example : sourceMatch_8f7023be3ad0_21 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第八条（节选）　法律、法规规定的其他职责
兜底项列明的依据及事项类型
-/
def sourceTypes_70da0b228b39_8 : List String := ["法律", "法规"]
def sourceMatch_70da0b228b39_8 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_70da0b228b39_8 ∧ relation = "规定的其他职责")
theorem rule_70da0b228b39_8 (m v p : Bool) (c r : String) :
    sourceMatch_70da0b228b39_8 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_70da0b228b39_8 ∧ r = "规定的其他职责" := by
  simp [sourceMatch_70da0b228b39_8]
example : sourceMatch_70da0b228b39_8 true true true "法律" "规定的其他职责" = true := by decide
example : sourceMatch_70da0b228b39_8 true true true "法规" "规定的其他职责" = true := by decide
example : sourceMatch_70da0b228b39_8 true true true "内部工作报告" "规定的其他职责" = false := by decide
example : sourceMatch_70da0b228b39_8 true true false "法律" "规定的其他职责" = false := by decide
example : sourceMatch_70da0b228b39_8 true false true "法规" "规定的其他职责" = false := by decide
example : sourceMatch_70da0b228b39_8 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第六条（节选）　法律、法规规定的其他职责
兜底项列明的依据及事项类型
-/
def sourceTypes_c603a37ff111_6 : List String := ["法律", "法规"]
def sourceMatch_c603a37ff111_6 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_c603a37ff111_6 ∧ relation = "规定的其他职责")
theorem rule_c603a37ff111_6 (m v p : Bool) (c r : String) :
    sourceMatch_c603a37ff111_6 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_c603a37ff111_6 ∧ r = "规定的其他职责" := by
  simp [sourceMatch_c603a37ff111_6]
example : sourceMatch_c603a37ff111_6 true true true "法律" "规定的其他职责" = true := by decide
example : sourceMatch_c603a37ff111_6 true true true "法规" "规定的其他职责" = true := by decide
example : sourceMatch_c603a37ff111_6 true true true "内部工作报告" "规定的其他职责" = false := by decide
example : sourceMatch_c603a37ff111_6 true true false "法律" "规定的其他职责" = false := by decide
example : sourceMatch_c603a37ff111_6 true false true "法规" "规定的其他职责" = false := by decide
example : sourceMatch_c603a37ff111_6 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十五条（节选）　依照国家有关法律、法规执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_e83f645c482c_25 : List String := ["法律", "法规"]
def sourceMatch_e83f645c482c_25 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_e83f645c482c_25 ∧ relation = "依照国家有关执行")
theorem rule_e83f645c482c_25 (m v p : Bool) (c r : String) :
    sourceMatch_e83f645c482c_25 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_e83f645c482c_25 ∧ r = "依照国家有关执行" := by
  simp [sourceMatch_e83f645c482c_25]
example : sourceMatch_e83f645c482c_25 true true true "法律" "依照国家有关执行" = true := by decide
example : sourceMatch_e83f645c482c_25 true true true "法规" "依照国家有关执行" = true := by decide
example : sourceMatch_e83f645c482c_25 true true true "内部工作报告" "依照国家有关执行" = false := by decide
example : sourceMatch_e83f645c482c_25 true true false "法律" "依照国家有关执行" = false := by decide
example : sourceMatch_e83f645c482c_25 true false true "法规" "依照国家有关执行" = false := by decide
example : sourceMatch_e83f645c482c_25 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十五条（节选）　依照国家有关法律、法规执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_66198c7e8493_25 : List String := ["法律", "法规"]
def sourceMatch_66198c7e8493_25 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_66198c7e8493_25 ∧ relation = "依照国家有关执行")
theorem rule_66198c7e8493_25 (m v p : Bool) (c r : String) :
    sourceMatch_66198c7e8493_25 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_66198c7e8493_25 ∧ r = "依照国家有关执行" := by
  simp [sourceMatch_66198c7e8493_25]
example : sourceMatch_66198c7e8493_25 true true true "法律" "依照国家有关执行" = true := by decide
example : sourceMatch_66198c7e8493_25 true true true "法规" "依照国家有关执行" = true := by decide
example : sourceMatch_66198c7e8493_25 true true true "内部工作报告" "依照国家有关执行" = false := by decide
example : sourceMatch_66198c7e8493_25 true true false "法律" "依照国家有关执行" = false := by decide
example : sourceMatch_66198c7e8493_25 true false true "法规" "依照国家有关执行" = false := by decide
example : sourceMatch_66198c7e8493_25 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十七条（节选）　法律、法规规定的其他禁止行为
兜底项列明的依据及事项类型
-/
def sourceTypes_c53e3c463fea_27 : List String := ["法律", "法规"]
def sourceMatch_c53e3c463fea_27 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_c53e3c463fea_27 ∧ relation = "规定的其他禁止行为")
theorem rule_c53e3c463fea_27 (m v p : Bool) (c r : String) :
    sourceMatch_c53e3c463fea_27 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_c53e3c463fea_27 ∧ r = "规定的其他禁止行为" := by
  simp [sourceMatch_c53e3c463fea_27]
example : sourceMatch_c53e3c463fea_27 true true true "法律" "规定的其他禁止行为" = true := by decide
example : sourceMatch_c53e3c463fea_27 true true true "法规" "规定的其他禁止行为" = true := by decide
example : sourceMatch_c53e3c463fea_27 true true true "内部工作报告" "规定的其他禁止行为" = false := by decide
example : sourceMatch_c53e3c463fea_27 true true false "法律" "规定的其他禁止行为" = false := by decide
example : sourceMatch_c53e3c463fea_27 true false true "法规" "规定的其他禁止行为" = false := by decide
example : sourceMatch_c53e3c463fea_27 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十六条（节选）　法律、法规禁止的其他活动
兜底项列明的依据及事项类型
-/
def sourceTypes_0653c7d0b8f3_26 : List String := ["法律", "法规"]
def sourceMatch_0653c7d0b8f3_26 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_0653c7d0b8f3_26 ∧ relation = "禁止的其他活动")
theorem rule_0653c7d0b8f3_26 (m v p : Bool) (c r : String) :
    sourceMatch_0653c7d0b8f3_26 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0653c7d0b8f3_26 ∧ r = "禁止的其他活动" := by
  simp [sourceMatch_0653c7d0b8f3_26]
example : sourceMatch_0653c7d0b8f3_26 true true true "法律" "禁止的其他活动" = true := by decide
example : sourceMatch_0653c7d0b8f3_26 true true true "法规" "禁止的其他活动" = true := by decide
example : sourceMatch_0653c7d0b8f3_26 true true true "内部工作报告" "禁止的其他活动" = false := by decide
example : sourceMatch_0653c7d0b8f3_26 true true false "法律" "禁止的其他活动" = false := by decide
example : sourceMatch_0653c7d0b8f3_26 true false true "法规" "禁止的其他活动" = false := by decide
example : sourceMatch_0653c7d0b8f3_26 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
