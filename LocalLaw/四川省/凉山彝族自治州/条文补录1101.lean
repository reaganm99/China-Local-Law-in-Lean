import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第三十九条（节选）　自治州、县（市）人民政府及其相关部门、各类戒毒康复机构应当强化对戒毒康复人员的职业技能培训和就业指导，提供就业信息，拓宽就业渠道。
并列三项任务
-/
def check_baacb5e44359_39 : Rule := ⟨"自治州、县（市）人民政府及其相关部门、各类戒毒康复机构", "强化对戒毒康复人员的职业技能培训和就业指导", "提供就业信息", ["拓宽就业渠道"]⟩
theorem rule_baacb5e44359_39 (x : Record) :
    review check_baacb5e44359_39 x = .missing ↔ gap check_baacb5e44359_39 x :=
  missing_iff check_baacb5e44359_39 x
example : tests check_baacb5e44359_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第十四条（节选）　自治州、县（市）各类戒毒康复场所管理部门应当组织看守所、公安强制隔离戒毒所、行政拘留所、收容教育所、监狱、司法强制隔离戒毒所、戒毒康复场所等，配合卫生健康部门开展被监管人员的艾滋病防治宣传教育。
并列两项任务
-/
def check_24060305691a_14 : Rule := ⟨"自治州、县（市）各类戒毒康复场所管理部门", "组织看守所、公安强制隔离戒毒所、行政拘留所、收容教育所、监狱、司法强制隔离戒毒所、戒毒康复场所等", "配合卫生健康部门开展被监管人员的艾滋病防治宣传教育", []⟩
theorem rule_24060305691a_14 (x : Record) :
    review check_24060305691a_14 x = .missing ↔ gap check_24060305691a_14 x :=
  missing_iff check_24060305691a_14 x
example : tests check_24060305691a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
