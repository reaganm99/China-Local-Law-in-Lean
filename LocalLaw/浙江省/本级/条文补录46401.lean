import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第二十二条（节选）　（五）对作业人员进行安全操作规程和应急措施培训。
条文明列的对象与对应事项
-/
-- 以生产经营单位已符合本条所列前提为限，只译第五项培训的对象和内容类别。第一项取「作业人员」这类主体或条件，第二项取「安全操作规程」这类对应事项。
def listedPair_b5167ffa0dff_22 (scope item : String) : Bool :=
  (["作业人员"] : List String).contains scope && (["安全操作规程", "应急措施"] : List String).contains item
theorem rule_b5167ffa0dff_22 (s i : String) :
    listedPair_b5167ffa0dff_22 s i = true ↔ s ∈ (["作业人员"] : List String) ∧ i ∈ (["安全操作规程", "应急措施"] : List String) := by
  simp only [listedPair_b5167ffa0dff_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b5167ffa0dff_22 "作业人员" "安全操作规程" = true := by decide
example : listedPair_b5167ffa0dff_22 "作业人员" "应急措施" = true := by decide
example : listedPair_b5167ffa0dff_22 "作业人员" "未列事项" = false := by decide
example : listedPair_b5167ffa0dff_22 "未列对象" "应急措施" = false := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第二十六条（节选）　（二）在人民防空工程机动车辆进出和正常使用的范围内设置障碍或者新建建筑物、构筑物；
条文明列的对象与对应事项
-/
-- 本条第二项禁止在所列范围设置障碍或新建建筑物、构筑物，其他禁止行为另计。第一项取「人民防空工程机动车辆进出和正常使用的范围内」这类主体或条件，第二项取「设置障碍」这类对应事项。
def listedPair_c32c259efb03_26 (scope item : String) : Bool :=
  (["人民防空工程机动车辆进出和正常使用的范围内"] : List String).contains scope && (["设置障碍", "新建建筑物、构筑物"] : List String).contains item
theorem rule_c32c259efb03_26 (s i : String) :
    listedPair_c32c259efb03_26 s i = true ↔ s ∈ (["人民防空工程机动车辆进出和正常使用的范围内"] : List String) ∧ i ∈ (["设置障碍", "新建建筑物、构筑物"] : List String) := by
  simp only [listedPair_c32c259efb03_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c32c259efb03_26 "人民防空工程机动车辆进出和正常使用的范围内" "设置障碍" = true := by decide
example : listedPair_c32c259efb03_26 "人民防空工程机动车辆进出和正常使用的范围内" "新建建筑物、构筑物" = true := by decide
example : listedPair_c32c259efb03_26 "人民防空工程机动车辆进出和正常使用的范围内" "未列事项" = false := by decide
example : listedPair_c32c259efb03_26 "未列对象" "新建建筑物、构筑物" = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第三十五条（节选）　指定的医疗机构应当为艾滋病病毒感染者和艾滋病病人提供艾滋病咨询、诊断和治疗服务。
条文明列的对象与对应事项
-/
-- 核对指定医疗机构须为所列人员提供的三类服务，不判断个人诊疗。第一项取「艾滋病病毒感染者」这类主体或条件，第二项取「咨询」这类对应事项。
def listedPair_c27d52a2c860_35 (scope item : String) : Bool :=
  (["艾滋病病毒感染者", "艾滋病病人"] : List String).contains scope && (["咨询", "诊断", "治疗"] : List String).contains item
theorem rule_c27d52a2c860_35 (s i : String) :
    listedPair_c27d52a2c860_35 s i = true ↔ s ∈ (["艾滋病病毒感染者", "艾滋病病人"] : List String) ∧ i ∈ (["咨询", "诊断", "治疗"] : List String) := by
  simp only [listedPair_c27d52a2c860_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c27d52a2c860_35 "艾滋病病毒感染者" "咨询" = true := by decide
example : listedPair_c27d52a2c860_35 "艾滋病病人" "治疗" = true := by decide
example : listedPair_c27d52a2c860_35 "艾滋病病毒感染者" "未列事项" = false := by decide
example : listedPair_c27d52a2c860_35 "未列对象" "治疗" = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第五十九条（节选）　本条例所称职业暴露是指从事艾滋病防治、科研、教学、管理以及其他相关工作的人员，
条文明列的对象与对应事项
-/
-- 仅核对定义中明列的工作人员所从事的业务类别，不能据此认定发生了职业暴露。第一项取「职业暴露」这类主体或条件，第二项取「防治」这类对应事项。
def listedPair_c27d52a2c860_59 (scope item : String) : Bool :=
  (["职业暴露"] : List String).contains scope && (["防治", "科研", "教学", "管理"] : List String).contains item
theorem rule_c27d52a2c860_59 (s i : String) :
    listedPair_c27d52a2c860_59 s i = true ↔ s ∈ (["职业暴露"] : List String) ∧ i ∈ (["防治", "科研", "教学", "管理"] : List String) := by
  simp only [listedPair_c27d52a2c860_59, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c27d52a2c860_59 "职业暴露" "防治" = true := by decide
example : listedPair_c27d52a2c860_59 "职业暴露" "管理" = true := by decide
example : listedPair_c27d52a2c860_59 "职业暴露" "未列事项" = false := by decide
example : listedPair_c27d52a2c860_59 "未列对象" "管理" = false := by decide

end LocalLaw.Supplement
