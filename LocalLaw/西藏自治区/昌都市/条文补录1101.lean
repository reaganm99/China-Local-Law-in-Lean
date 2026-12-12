import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第六条（节选）　工会、共青团、妇联等群团组织应当发挥各自职能作用，组织开展具有群体特色的文明行为促进活动。
并列两项任务
-/
def check_e4ea37d0610d_6 : Rule := ⟨"工会、共青团、妇联等群团组织", "发挥各自职能作用", "组织开展具有群体特色的文明行为促进活动", []⟩
theorem rule_e4ea37d0610d_6 (x : Record) :
    review check_e4ea37d0610d_6 x = .missing ↔ gap check_e4ea37d0610d_6 x :=
  missing_iff check_e4ea37d0610d_6 x
example : tests check_e4ea37d0610d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第六条（节选）　市、芒康县人民政府应当加强对芒康盐井古盐田保护的宣传教育，强化公民的保护意识，鼓励、引导和支持社会力量依法参与芒康盐井古盐田保护工作。
并列三项任务
-/
def check_32a775fc5d39_6 : Rule := ⟨"市、芒康县人民政府", "加强对芒康盐井古盐田保护的宣传教育", "强化公民的保护意识", ["鼓励、引导和支持社会力量依法参与芒康盐井古盐田保护工作"]⟩
theorem rule_32a775fc5d39_6 (x : Record) :
    review check_32a775fc5d39_6 x = .missing ↔ gap check_32a775fc5d39_6 x :=
  missing_iff check_32a775fc5d39_6 x
example : tests check_32a775fc5d39_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第九条（节选）　市、县（区）人民政府和有关部门应当组织开展饮用水水源地保护的宣传教育，普及饮用水水源地保护的法律法规和科学知识，建立常态化公众参与饮用水水源地保护监督管理机制。
并列三项任务
-/
def check_a12d7e6b2700_9 : Rule := ⟨"市、县（区）人民政府和有关部门", "组织开展饮用水水源地保护的宣传教育", "普及饮用水水源地保护的法律法规和科学知识", ["建立常态化公众参与饮用水水源地保护监督管理机制"]⟩
theorem rule_a12d7e6b2700_9 (x : Record) :
    review check_a12d7e6b2700_9 x = .missing ↔ gap check_a12d7e6b2700_9 x :=
  missing_iff check_a12d7e6b2700_9 x
example : tests check_a12d7e6b2700_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
