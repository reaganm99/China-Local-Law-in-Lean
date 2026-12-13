import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第四十八条（节选）　法律、行政法规规定的其他材料
兜底项列明的依据及事项类型
-/
def sourceTypes_0713ee63705a_48 : List String := ["法律", "行政法规"]
def sourceMatch_0713ee63705a_48 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_0713ee63705a_48 ∧ relation = "规定的其他材料")
theorem rule_0713ee63705a_48 (m v p : Bool) (c r : String) :
    sourceMatch_0713ee63705a_48 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0713ee63705a_48 ∧ r = "规定的其他材料" := by
  simp [sourceMatch_0713ee63705a_48]
example : sourceMatch_0713ee63705a_48 true true true "法律" "规定的其他材料" = true := by decide
example : sourceMatch_0713ee63705a_48 true true true "行政法规" "规定的其他材料" = true := by decide
example : sourceMatch_0713ee63705a_48 true true true "内部工作报告" "规定的其他材料" = false := by decide
example : sourceMatch_0713ee63705a_48 true true false "法律" "规定的其他材料" = false := by decide
example : sourceMatch_0713ee63705a_48 true false true "行政法规" "规定的其他材料" = false := by decide
example : sourceMatch_0713ee63705a_48 true true true "法律" "其他衔接事项" = false := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第六十一条（节选）　法律、行政法规禁止的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_0713ee63705a_61 : List String := ["法律", "行政法规"]
def sourceMatch_0713ee63705a_61 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_0713ee63705a_61 ∧ relation = "禁止的其他情形")
theorem rule_0713ee63705a_61 (m v p : Bool) (c r : String) :
    sourceMatch_0713ee63705a_61 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0713ee63705a_61 ∧ r = "禁止的其他情形" := by
  simp [sourceMatch_0713ee63705a_61]
example : sourceMatch_0713ee63705a_61 true true true "法律" "禁止的其他情形" = true := by decide
example : sourceMatch_0713ee63705a_61 true true true "行政法规" "禁止的其他情形" = true := by decide
example : sourceMatch_0713ee63705a_61 true true true "内部工作报告" "禁止的其他情形" = false := by decide
example : sourceMatch_0713ee63705a_61 true true false "法律" "禁止的其他情形" = false := by decide
example : sourceMatch_0713ee63705a_61 true false true "行政法规" "禁止的其他情形" = false := by decide
example : sourceMatch_0713ee63705a_61 true true true "法律" "其他衔接事项" = false := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五十三条（节选）　法律、法规、规章另有规定
另有规定分支的适用入口
-/
def sourceTypes_072129e34398_53 : List String := ["法律", "法规", "规章"]
def sourceMatch_072129e34398_53 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_072129e34398_53 ∧ relation = "同一事项另有规定")
theorem rule_072129e34398_53 (m v p : Bool) (c r : String) :
    sourceMatch_072129e34398_53 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_072129e34398_53 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_072129e34398_53]
example : sourceMatch_072129e34398_53 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_072129e34398_53 true true true "规章" "同一事项另有规定" = true := by decide
example : sourceMatch_072129e34398_53 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_072129e34398_53 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_072129e34398_53 true false true "规章" "同一事项另有规定" = false := by decide
example : sourceMatch_072129e34398_53 true true true "法律" "其他衔接事项" = false := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十一条（节选）　法律、法规禁止的其他活动
兜底项列明的依据及事项类型
-/
def sourceTypes_ef59704e481b_31 : List String := ["法律", "法规"]
def sourceMatch_ef59704e481b_31 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_ef59704e481b_31 ∧ relation = "禁止的其他活动")
theorem rule_ef59704e481b_31 (m v p : Bool) (c r : String) :
    sourceMatch_ef59704e481b_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ef59704e481b_31 ∧ r = "禁止的其他活动" := by
  simp [sourceMatch_ef59704e481b_31]
example : sourceMatch_ef59704e481b_31 true true true "法律" "禁止的其他活动" = true := by decide
example : sourceMatch_ef59704e481b_31 true true true "法规" "禁止的其他活动" = true := by decide
example : sourceMatch_ef59704e481b_31 true true true "内部工作报告" "禁止的其他活动" = false := by decide
example : sourceMatch_ef59704e481b_31 true true false "法律" "禁止的其他活动" = false := by decide
example : sourceMatch_ef59704e481b_31 true false true "法规" "禁止的其他活动" = false := by decide
example : sourceMatch_ef59704e481b_31 true true true "法律" "其他衔接事项" = false := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第二十条（节选）　法律、法规规定的其他职责
兜底项列明的依据及事项类型
-/
def sourceTypes_0c61d0d66c1f_20 : List String := ["法律", "法规"]
def sourceMatch_0c61d0d66c1f_20 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_0c61d0d66c1f_20 ∧ relation = "规定的其他职责")
theorem rule_0c61d0d66c1f_20 (m v p : Bool) (c r : String) :
    sourceMatch_0c61d0d66c1f_20 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0c61d0d66c1f_20 ∧ r = "规定的其他职责" := by
  simp [sourceMatch_0c61d0d66c1f_20]
example : sourceMatch_0c61d0d66c1f_20 true true true "法律" "规定的其他职责" = true := by decide
example : sourceMatch_0c61d0d66c1f_20 true true true "法规" "规定的其他职责" = true := by decide
example : sourceMatch_0c61d0d66c1f_20 true true true "内部工作报告" "规定的其他职责" = false := by decide
example : sourceMatch_0c61d0d66c1f_20 true true false "法律" "规定的其他职责" = false := by decide
example : sourceMatch_0c61d0d66c1f_20 true false true "法规" "规定的其他职责" = false := by decide
example : sourceMatch_0c61d0d66c1f_20 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
