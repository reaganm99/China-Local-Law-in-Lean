import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第九条（节选）　市、县（市、区）人民政府应当加大引导和支持力度，完善本地产业体系，优化本地产业布局，加强本地相关产业生态链建设，提升本地产业发展水平。
并列五项任务
-/
def check_04431e27f7f3_9 : Rule := ⟨"市、县（市、区）人民政府", "加大引导和支持力度", "完善本地产业体系", ["优化本地产业布局", "加强本地相关产业生态链建设", "提升本地产业发展水平"]⟩
theorem rule_04431e27f7f3_9 (x : Record) :
    review check_04431e27f7f3_9 x = .missing ↔ gap check_04431e27f7f3_9 x :=
  missing_iff check_04431e27f7f3_9 x
example : tests check_04431e27f7f3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十五条（节选）　市、县（市、区）人民政府及有关部门应当加大融资支持力度，建立政府银行企业常态化沟通对接机制，提高融资服务水平。
并列三项任务
-/
def check_04431e27f7f3_15 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加大融资支持力度", "建立政府银行企业常态化沟通对接机制", ["提高融资服务水平"]⟩
theorem rule_04431e27f7f3_15 (x : Record) :
    review check_04431e27f7f3_15 x = .missing ↔ gap check_04431e27f7f3_15 x :=
  missing_iff check_04431e27f7f3_15 x
example : tests check_04431e27f7f3_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当加强供水、供电、供气、通信、交通、消防等公共基础设施的规划和建设管理，保障市场主体的需求。
并列两项任务
-/
def check_04431e27f7f3_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强供水、供电、供气、通信、交通、消防等公共基础设施的规划和建设管理", "保障市场主体的需求", []⟩
theorem rule_04431e27f7f3_18 (x : Record) :
    review check_04431e27f7f3_18 x = .missing ↔ gap check_04431e27f7f3_18 x :=
  missing_iff check_04431e27f7f3_18 x
example : tests check_04431e27f7f3_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第六条（节选）　工会、共青团、妇联、残联等人民团体应当发挥各自职能作用，做好文明行为促进工作。
并列两项任务
-/
def check_f9df0532b0de_6 : Rule := ⟨"工会、共青团、妇联、残联等人民团体", "发挥各自职能作用", "做好文明行为促进工作", []⟩
theorem rule_f9df0532b0de_6 (x : Record) :
    review check_f9df0532b0de_6 x = .missing ↔ gap check_f9df0532b0de_6 x :=
  missing_iff check_f9df0532b0de_6 x
example : tests check_f9df0532b0de_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第十四条（节选）　漠阳江流域内县级以上人民政府水、农业农村、住房和城乡建设、生态环境等主管部门应当采取截污、清淤、岸线整治、绿化、植被恢复、水土保持等措施，建立水生态保护和修复工程的长效管理机制，加强日常维护管理，促进水生态功能的保护和修复，提高水体自然净化能力。
并列五项任务
-/
def check_324fa73f4996_14 : Rule := ⟨"漠阳江流域内县级以上人民政府水、农业农村、住房和城乡建设、生态环境等主管部门", "采取截污、清淤、岸线整治、绿化、植被恢复、水土保持等措施", "建立水生态保护和修复工程的长效管理机制", ["加强日常维护管理", "促进水生态功能的保护和修复", "提高水体自然净化能力"]⟩
theorem rule_324fa73f4996_14 (x : Record) :
    review check_324fa73f4996_14 x = .missing ↔ gap check_324fa73f4996_14 x :=
  missing_iff check_324fa73f4996_14 x
example : tests check_324fa73f4996_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内畜禽养殖污染防治工作的组织领导，加大资金投入，加强执法监管，引导和支持畜禽养殖污染防治以及畜禽养殖废弃物综合利用。
并列四项任务
-/
def check_7819ce498627_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对本行政区域内畜禽养殖污染防治工作的组织领导", "加大资金投入", ["加强执法监管", "引导和支持畜禽养殖污染防治以及畜禽养殖废弃物综合利用"]⟩
theorem rule_7819ce498627_4 (x : Record) :
    review check_7819ce498627_4 x = .missing ↔ gap check_7819ce498627_4 x :=
  missing_iff check_7819ce498627_4 x
example : tests check_7819ce498627_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
