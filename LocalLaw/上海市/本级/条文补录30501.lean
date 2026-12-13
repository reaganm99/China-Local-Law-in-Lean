import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第十一条（节选）　法律、法规规定的其他危害电力线路设施的行为
兜底项列明的依据及事项类型
-/
def sourceTypes_6db54d7417f6_11 : List String := ["法律", "法规"]
def sourceMatch_6db54d7417f6_11 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_6db54d7417f6_11 ∧ relation = "规定的其他危害电力线路设施的行为")
theorem rule_6db54d7417f6_11 (m v p : Bool) (c r : String) :
    sourceMatch_6db54d7417f6_11 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_6db54d7417f6_11 ∧ r = "规定的其他危害电力线路设施的行为" := by
  simp [sourceMatch_6db54d7417f6_11]
example : sourceMatch_6db54d7417f6_11 true true true "法律" "规定的其他危害电力线路设施的行为" = true := by decide
example : sourceMatch_6db54d7417f6_11 true true true "法规" "规定的其他危害电力线路设施的行为" = true := by decide
example : sourceMatch_6db54d7417f6_11 true true true "内部工作报告" "规定的其他危害电力线路设施的行为" = false := by decide
example : sourceMatch_6db54d7417f6_11 true true false "法律" "规定的其他危害电力线路设施的行为" = false := by decide
example : sourceMatch_6db54d7417f6_11 true false true "法规" "规定的其他危害电力线路设施的行为" = false := by decide
example : sourceMatch_6db54d7417f6_11 true true true "法律" "其他衔接事项" = false := by decide

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十四条（节选）　法律法规规定的其他措施
兜底项列明的依据及事项类型
-/
def sourceTypes_ebc060a6c84f_44 : List String := ["法律", "法规"]
def sourceMatch_ebc060a6c84f_44 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_ebc060a6c84f_44 ∧ relation = "规定的其他措施")
theorem rule_ebc060a6c84f_44 (m v p : Bool) (c r : String) :
    sourceMatch_ebc060a6c84f_44 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ebc060a6c84f_44 ∧ r = "规定的其他措施" := by
  simp [sourceMatch_ebc060a6c84f_44]
example : sourceMatch_ebc060a6c84f_44 true true true "法律" "规定的其他措施" = true := by decide
example : sourceMatch_ebc060a6c84f_44 true true true "法规" "规定的其他措施" = true := by decide
example : sourceMatch_ebc060a6c84f_44 true true true "内部工作报告" "规定的其他措施" = false := by decide
example : sourceMatch_ebc060a6c84f_44 true true false "法律" "规定的其他措施" = false := by decide
example : sourceMatch_ebc060a6c84f_44 true false true "法规" "规定的其他措施" = false := by decide
example : sourceMatch_ebc060a6c84f_44 true true true "法律" "其他衔接事项" = false := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第三十九条（节选）　法律、法规、规章规定的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_0c5515efa38c_39 : List String := ["法律", "法规", "规章"]
def sourceMatch_0c5515efa38c_39 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_0c5515efa38c_39 ∧ relation = "规定的其他情形")
theorem rule_0c5515efa38c_39 (m v p : Bool) (c r : String) :
    sourceMatch_0c5515efa38c_39 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0c5515efa38c_39 ∧ r = "规定的其他情形" := by
  simp [sourceMatch_0c5515efa38c_39]
example : sourceMatch_0c5515efa38c_39 true true true "法律" "规定的其他情形" = true := by decide
example : sourceMatch_0c5515efa38c_39 true true true "规章" "规定的其他情形" = true := by decide
example : sourceMatch_0c5515efa38c_39 true true true "内部工作报告" "规定的其他情形" = false := by decide
example : sourceMatch_0c5515efa38c_39 true true false "法律" "规定的其他情形" = false := by decide
example : sourceMatch_0c5515efa38c_39 true false true "规章" "规定的其他情形" = false := by decide
example : sourceMatch_0c5515efa38c_39 true true true "法律" "其他衔接事项" = false := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第五十六条（节选）　法律、法规规定的其他禁止行为
兜底项列明的依据及事项类型
-/
def sourceTypes_52431c4bad2c_56 : List String := ["法律", "法规"]
def sourceMatch_52431c4bad2c_56 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_52431c4bad2c_56 ∧ relation = "规定的其他禁止行为")
theorem rule_52431c4bad2c_56 (m v p : Bool) (c r : String) :
    sourceMatch_52431c4bad2c_56 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_52431c4bad2c_56 ∧ r = "规定的其他禁止行为" := by
  simp [sourceMatch_52431c4bad2c_56]
example : sourceMatch_52431c4bad2c_56 true true true "法律" "规定的其他禁止行为" = true := by decide
example : sourceMatch_52431c4bad2c_56 true true true "法规" "规定的其他禁止行为" = true := by decide
example : sourceMatch_52431c4bad2c_56 true true true "内部工作报告" "规定的其他禁止行为" = false := by decide
example : sourceMatch_52431c4bad2c_56 true true false "法律" "规定的其他禁止行为" = false := by decide
example : sourceMatch_52431c4bad2c_56 true false true "法规" "规定的其他禁止行为" = false := by decide
example : sourceMatch_52431c4bad2c_56 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
