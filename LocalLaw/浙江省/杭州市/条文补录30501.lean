import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第三十二条（节选）　按照国家有关法律、法规的规定处理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_30e8f663053d_32 : List String := ["法律", "法规"]
def sourceMatch_30e8f663053d_32 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_30e8f663053d_32 ∧ relation = "按照国家有关的规定处理")
theorem rule_30e8f663053d_32 (m v p : Bool) (c r : String) :
    sourceMatch_30e8f663053d_32 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_30e8f663053d_32 ∧ r = "按照国家有关的规定处理" := by
  simp [sourceMatch_30e8f663053d_32]
example : sourceMatch_30e8f663053d_32 true true true "法律" "按照国家有关的规定处理" = true := by decide
example : sourceMatch_30e8f663053d_32 true true true "法规" "按照国家有关的规定处理" = true := by decide
example : sourceMatch_30e8f663053d_32 true true true "内部工作报告" "按照国家有关的规定处理" = false := by decide
example : sourceMatch_30e8f663053d_32 true true false "法律" "按照国家有关的规定处理" = false := by decide
example : sourceMatch_30e8f663053d_32 true false true "法规" "按照国家有关的规定处理" = false := by decide
example : sourceMatch_30e8f663053d_32 true true true "法律" "其他衔接事项" = false := by decide

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第十四条（节选）　法律、法规禁止的其他行为
兜底项列明的依据及事项类型
-/
def sourceTypes_310a62bb0129_14 : List String := ["法律", "法规"]
def sourceMatch_310a62bb0129_14 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_310a62bb0129_14 ∧ relation = "禁止的其他行为")
theorem rule_310a62bb0129_14 (m v p : Bool) (c r : String) :
    sourceMatch_310a62bb0129_14 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_310a62bb0129_14 ∧ r = "禁止的其他行为" := by
  simp [sourceMatch_310a62bb0129_14]
example : sourceMatch_310a62bb0129_14 true true true "法律" "禁止的其他行为" = true := by decide
example : sourceMatch_310a62bb0129_14 true true true "法规" "禁止的其他行为" = true := by decide
example : sourceMatch_310a62bb0129_14 true true true "内部工作报告" "禁止的其他行为" = false := by decide
example : sourceMatch_310a62bb0129_14 true true false "法律" "禁止的其他行为" = false := by decide
example : sourceMatch_310a62bb0129_14 true false true "法规" "禁止的其他行为" = false := by decide
example : sourceMatch_310a62bb0129_14 true true true "法律" "其他衔接事项" = false := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第十二条（节选）　法律、法规禁止的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_614877fca674_12 : List String := ["法律", "法规"]
def sourceMatch_614877fca674_12 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_614877fca674_12 ∧ relation = "禁止的其他情形")
theorem rule_614877fca674_12 (m v p : Bool) (c r : String) :
    sourceMatch_614877fca674_12 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_614877fca674_12 ∧ r = "禁止的其他情形" := by
  simp [sourceMatch_614877fca674_12]
example : sourceMatch_614877fca674_12 true true true "法律" "禁止的其他情形" = true := by decide
example : sourceMatch_614877fca674_12 true true true "法规" "禁止的其他情形" = true := by decide
example : sourceMatch_614877fca674_12 true true true "内部工作报告" "禁止的其他情形" = false := by decide
example : sourceMatch_614877fca674_12 true true false "法律" "禁止的其他情形" = false := by decide
example : sourceMatch_614877fca674_12 true false true "法规" "禁止的其他情形" = false := by decide
example : sourceMatch_614877fca674_12 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
