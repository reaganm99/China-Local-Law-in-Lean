import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十一条（节选）　按照国家法律法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_2128ffcf33db_21 : List String := ["法律", "法规"]
def sourceMatch_2128ffcf33db_21 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_2128ffcf33db_21 ∧ relation = "按照国家的规定")
theorem rule_2128ffcf33db_21 (m v p : Bool) (c r : String) :
    sourceMatch_2128ffcf33db_21 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_2128ffcf33db_21 ∧ r = "按照国家的规定" := by
  simp [sourceMatch_2128ffcf33db_21]
example : sourceMatch_2128ffcf33db_21 true true true "法律" "按照国家的规定" = true := by decide
example : sourceMatch_2128ffcf33db_21 true true true "法规" "按照国家的规定" = true := by decide
example : sourceMatch_2128ffcf33db_21 true true true "内部工作报告" "按照国家的规定" = false := by decide
example : sourceMatch_2128ffcf33db_21 true true false "法律" "按照国家的规定" = false := by decide
example : sourceMatch_2128ffcf33db_21 true false true "法规" "按照国家的规定" = false := by decide
example : sourceMatch_2128ffcf33db_21 true true true "法律" "其他衔接事项" = false := by decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第二十八条（节选）　法律、法规禁止的其他活动
兜底项列明的依据及事项类型
-/
def sourceTypes_8fea2cc63fca_28 : List String := ["法律", "法规"]
def sourceMatch_8fea2cc63fca_28 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_8fea2cc63fca_28 ∧ relation = "禁止的其他活动")
theorem rule_8fea2cc63fca_28 (m v p : Bool) (c r : String) :
    sourceMatch_8fea2cc63fca_28 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_8fea2cc63fca_28 ∧ r = "禁止的其他活动" := by
  simp [sourceMatch_8fea2cc63fca_28]
example : sourceMatch_8fea2cc63fca_28 true true true "法律" "禁止的其他活动" = true := by decide
example : sourceMatch_8fea2cc63fca_28 true true true "法规" "禁止的其他活动" = true := by decide
example : sourceMatch_8fea2cc63fca_28 true true true "内部工作报告" "禁止的其他活动" = false := by decide
example : sourceMatch_8fea2cc63fca_28 true true false "法律" "禁止的其他活动" = false := by decide
example : sourceMatch_8fea2cc63fca_28 true false true "法规" "禁止的其他活动" = false := by decide
example : sourceMatch_8fea2cc63fca_28 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
