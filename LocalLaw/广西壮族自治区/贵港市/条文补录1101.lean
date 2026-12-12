import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立健全城市市容和环境卫生服务市场化管理机制，引导社会资本参与城市市容和环境卫生设施的建设和经营，推广应用先进设备和技术，提高城市市容和环境卫生服务水平。
并列四项任务
-/
def check_cb7414ef6d48_9 : Rule := ⟨"市、县（市、区）人民政府", "建立健全城市市容和环境卫生服务市场化管理机制", "引导社会资本参与城市市容和环境卫生设施的建设和经营", ["推广应用先进设备和技术", "提高城市市容和环境卫生服务水平"]⟩
theorem rule_cb7414ef6d48_9 (x : Record) :
    review check_cb7414ef6d48_9 x = .missing ↔ gap check_cb7414ef6d48_9 x :=
  missing_iff check_cb7414ef6d48_9 x
example : tests check_cb7414ef6d48_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十九条（节选）　市、县（市、区）的城市道路行政主管部门应当编制本级城市道路年度养护、维修计划和经费预算，合理安排使用城市道路年度养护、维修资金。
并列两项任务
-/
def check_64044345efd6_19 : Rule := ⟨"市、县（市、区）的城市道路行政主管部门", "编制本级城市道路年度养护、维修计划和经费预算", "合理安排使用城市道路年度养护、维修资金", []⟩
theorem rule_64044345efd6_19 (x : Record) :
    review check_64044345efd6_19 x = .missing ↔ gap check_64044345efd6_19 x :=
  missing_iff check_64044345efd6_19 x
example : tests check_64044345efd6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第八条（节选）　市、县（市、区）人民政府以及相关部门应当加强扬尘污染防治宣传教育，普及扬尘污染防治法律、法规和科学知识，提高公众环境保护意识。
并列三项任务
-/
def check_796a87682c36_8 : Rule := ⟨"市、县（市、区）人民政府以及相关部门", "加强扬尘污染防治宣传教育", "普及扬尘污染防治法律、法规和科学知识", ["提高公众环境保护意识"]⟩
theorem rule_796a87682c36_8 (x : Record) :
    review check_796a87682c36_8 x = .missing ↔ gap check_796a87682c36_8 x :=
  missing_iff check_796a87682c36_8 x
example : tests check_796a87682c36_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
