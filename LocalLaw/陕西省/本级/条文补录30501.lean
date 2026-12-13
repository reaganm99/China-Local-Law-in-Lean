import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六条（节选）　符合法律、法规规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_614625c854e5_6 : List String := ["法律", "法规"]
def sourceMatch_614625c854e5_6 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_614625c854e5_6 ∧ relation = "符合规定")
theorem rule_614625c854e5_6 (m v p : Bool) (c r : String) :
    sourceMatch_614625c854e5_6 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_614625c854e5_6 ∧ r = "符合规定" := by
  simp [sourceMatch_614625c854e5_6]
example : sourceMatch_614625c854e5_6 true true true "法律" "符合规定" = true := by decide
example : sourceMatch_614625c854e5_6 true true true "法规" "符合规定" = true := by decide
example : sourceMatch_614625c854e5_6 true true true "内部工作报告" "符合规定" = false := by decide
example : sourceMatch_614625c854e5_6 true true false "法律" "符合规定" = false := by decide
example : sourceMatch_614625c854e5_6 true false true "法规" "符合规定" = false := by decide
example : sourceMatch_614625c854e5_6 true true true "法律" "其他衔接事项" = false := by decide

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第三十五条（节选）　法律法规规定的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_c552c996af78_35 : List String := ["法律", "法规"]
def sourceMatch_c552c996af78_35 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_c552c996af78_35 ∧ relation = "规定的其他情形")
theorem rule_c552c996af78_35 (m v p : Bool) (c r : String) :
    sourceMatch_c552c996af78_35 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_c552c996af78_35 ∧ r = "规定的其他情形" := by
  simp [sourceMatch_c552c996af78_35]
example : sourceMatch_c552c996af78_35 true true true "法律" "规定的其他情形" = true := by decide
example : sourceMatch_c552c996af78_35 true true true "法规" "规定的其他情形" = true := by decide
example : sourceMatch_c552c996af78_35 true true true "内部工作报告" "规定的其他情形" = false := by decide
example : sourceMatch_c552c996af78_35 true true false "法律" "规定的其他情形" = false := by decide
example : sourceMatch_c552c996af78_35 true false true "法规" "规定的其他情形" = false := by decide
example : sourceMatch_c552c996af78_35 true true true "法律" "其他衔接事项" = false := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第十八条（节选）　法律、法规禁止的其他行为
兜底项列明的依据及事项类型
-/
def sourceTypes_06f6b2a2872b_18 : List String := ["法律", "法规"]
def sourceMatch_06f6b2a2872b_18 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_06f6b2a2872b_18 ∧ relation = "禁止的其他行为")
theorem rule_06f6b2a2872b_18 (m v p : Bool) (c r : String) :
    sourceMatch_06f6b2a2872b_18 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_06f6b2a2872b_18 ∧ r = "禁止的其他行为" := by
  simp [sourceMatch_06f6b2a2872b_18]
example : sourceMatch_06f6b2a2872b_18 true true true "法律" "禁止的其他行为" = true := by decide
example : sourceMatch_06f6b2a2872b_18 true true true "法规" "禁止的其他行为" = true := by decide
example : sourceMatch_06f6b2a2872b_18 true true true "内部工作报告" "禁止的其他行为" = false := by decide
example : sourceMatch_06f6b2a2872b_18 true true false "法律" "禁止的其他行为" = false := by decide
example : sourceMatch_06f6b2a2872b_18 true false true "法规" "禁止的其他行为" = false := by decide
example : sourceMatch_06f6b2a2872b_18 true true true "法律" "其他衔接事项" = false := by decide

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第二十二条（节选）　法律法规规定的其他措施
兜底项列明的依据及事项类型
-/
def sourceTypes_9820746e7b81_22 : List String := ["法律", "法规"]
def sourceMatch_9820746e7b81_22 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_9820746e7b81_22 ∧ relation = "规定的其他措施")
theorem rule_9820746e7b81_22 (m v p : Bool) (c r : String) :
    sourceMatch_9820746e7b81_22 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_9820746e7b81_22 ∧ r = "规定的其他措施" := by
  simp [sourceMatch_9820746e7b81_22]
example : sourceMatch_9820746e7b81_22 true true true "法律" "规定的其他措施" = true := by decide
example : sourceMatch_9820746e7b81_22 true true true "法规" "规定的其他措施" = true := by decide
example : sourceMatch_9820746e7b81_22 true true true "内部工作报告" "规定的其他措施" = false := by decide
example : sourceMatch_9820746e7b81_22 true true false "法律" "规定的其他措施" = false := by decide
example : sourceMatch_9820746e7b81_22 true false true "法规" "规定的其他措施" = false := by decide
example : sourceMatch_9820746e7b81_22 true true true "法律" "其他衔接事项" = false := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十条（节选）　法律、法规规定的其他条件
兜底项列明的依据及事项类型
-/
def sourceTypes_1882bff3fd14_50 : List String := ["法律", "法规"]
def sourceMatch_1882bff3fd14_50 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_1882bff3fd14_50 ∧ relation = "规定的其他条件")
theorem rule_1882bff3fd14_50 (m v p : Bool) (c r : String) :
    sourceMatch_1882bff3fd14_50 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_1882bff3fd14_50 ∧ r = "规定的其他条件" := by
  simp [sourceMatch_1882bff3fd14_50]
example : sourceMatch_1882bff3fd14_50 true true true "法律" "规定的其他条件" = true := by decide
example : sourceMatch_1882bff3fd14_50 true true true "法规" "规定的其他条件" = true := by decide
example : sourceMatch_1882bff3fd14_50 true true true "内部工作报告" "规定的其他条件" = false := by decide
example : sourceMatch_1882bff3fd14_50 true true false "法律" "规定的其他条件" = false := by decide
example : sourceMatch_1882bff3fd14_50 true false true "法规" "规定的其他条件" = false := by decide
example : sourceMatch_1882bff3fd14_50 true true true "法律" "其他衔接事项" = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第三十六条（节选）　按照国家有关法律、行政法规规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_66410aa3f088_36 : List String := ["法律", "行政法规"]
def sourceMatch_66410aa3f088_36 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_66410aa3f088_36 ∧ relation = "按照国家有关规定执行")
theorem rule_66410aa3f088_36 (m v p : Bool) (c r : String) :
    sourceMatch_66410aa3f088_36 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_66410aa3f088_36 ∧ r = "按照国家有关规定执行" := by
  simp [sourceMatch_66410aa3f088_36]
example : sourceMatch_66410aa3f088_36 true true true "法律" "按照国家有关规定执行" = true := by decide
example : sourceMatch_66410aa3f088_36 true true true "行政法规" "按照国家有关规定执行" = true := by decide
example : sourceMatch_66410aa3f088_36 true true true "内部工作报告" "按照国家有关规定执行" = false := by decide
example : sourceMatch_66410aa3f088_36 true true false "法律" "按照国家有关规定执行" = false := by decide
example : sourceMatch_66410aa3f088_36 true false true "行政法规" "按照国家有关规定执行" = false := by decide
example : sourceMatch_66410aa3f088_36 true true true "法律" "其他衔接事项" = false := by decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第三十三条（节选）　按照相关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_92a292533651_33 : List String := ["法律", "法规"]
def sourceMatch_92a292533651_33 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_92a292533651_33 ∧ relation = "按照相关的规定执行")
theorem rule_92a292533651_33 (m v p : Bool) (c r : String) :
    sourceMatch_92a292533651_33 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_92a292533651_33 ∧ r = "按照相关的规定执行" := by
  simp [sourceMatch_92a292533651_33]
example : sourceMatch_92a292533651_33 true true true "法律" "按照相关的规定执行" = true := by decide
example : sourceMatch_92a292533651_33 true true true "法规" "按照相关的规定执行" = true := by decide
example : sourceMatch_92a292533651_33 true true true "内部工作报告" "按照相关的规定执行" = false := by decide
example : sourceMatch_92a292533651_33 true true false "法律" "按照相关的规定执行" = false := by decide
example : sourceMatch_92a292533651_33 true false true "法规" "按照相关的规定执行" = false := by decide
example : sourceMatch_92a292533651_33 true true true "法律" "其他衔接事项" = false := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第八条（节选）　法律、法规规定的其他条件
兜底项列明的依据及事项类型
-/
def sourceTypes_68a00af2e0b4_8 : List String := ["法律", "法规"]
def sourceMatch_68a00af2e0b4_8 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_68a00af2e0b4_8 ∧ relation = "规定的其他条件")
theorem rule_68a00af2e0b4_8 (m v p : Bool) (c r : String) :
    sourceMatch_68a00af2e0b4_8 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_68a00af2e0b4_8 ∧ r = "规定的其他条件" := by
  simp [sourceMatch_68a00af2e0b4_8]
example : sourceMatch_68a00af2e0b4_8 true true true "法律" "规定的其他条件" = true := by decide
example : sourceMatch_68a00af2e0b4_8 true true true "法规" "规定的其他条件" = true := by decide
example : sourceMatch_68a00af2e0b4_8 true true true "内部工作报告" "规定的其他条件" = false := by decide
example : sourceMatch_68a00af2e0b4_8 true true false "法律" "规定的其他条件" = false := by decide
example : sourceMatch_68a00af2e0b4_8 true false true "法规" "规定的其他条件" = false := by decide
example : sourceMatch_68a00af2e0b4_8 true true true "法律" "其他衔接事项" = false := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第五十六条（节选）　法律、法规和规章规定的其他事项
兜底项列明的依据及事项类型
-/
def sourceTypes_1dd78c77459d_56 : List String := ["法律", "法规", "规章"]
def sourceMatch_1dd78c77459d_56 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_1dd78c77459d_56 ∧ relation = "规定的其他事项")
theorem rule_1dd78c77459d_56 (m v p : Bool) (c r : String) :
    sourceMatch_1dd78c77459d_56 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_1dd78c77459d_56 ∧ r = "规定的其他事项" := by
  simp [sourceMatch_1dd78c77459d_56]
example : sourceMatch_1dd78c77459d_56 true true true "法律" "规定的其他事项" = true := by decide
example : sourceMatch_1dd78c77459d_56 true true true "规章" "规定的其他事项" = true := by decide
example : sourceMatch_1dd78c77459d_56 true true true "内部工作报告" "规定的其他事项" = false := by decide
example : sourceMatch_1dd78c77459d_56 true true false "法律" "规定的其他事项" = false := by decide
example : sourceMatch_1dd78c77459d_56 true false true "规章" "规定的其他事项" = false := by decide
example : sourceMatch_1dd78c77459d_56 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
