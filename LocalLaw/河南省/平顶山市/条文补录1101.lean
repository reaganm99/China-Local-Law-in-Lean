import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第七条（节选）　市、县（市）、石龙区人民政府城乡规划主管部门、乡（镇）人民政府应当加强城乡规划编制工作，提高城市、镇控制性详细规划和乡、村庄规划的覆盖率。
并列两项任务
-/
def check_fc9e81568cf3_7 : Rule := ⟨"市、县（市）、石龙区人民政府城乡规划主管部门、乡（镇）人民政府", "加强城乡规划编制工作", "提高城市、镇控制性详细规划和乡、村庄规划的覆盖率", []⟩
theorem rule_fc9e81568cf3_7 (x : Record) :
    review check_fc9e81568cf3_7 x = .missing ↔ gap check_fc9e81568cf3_7 x :=
  missing_iff check_fc9e81568cf3_7 x
example : tests check_fc9e81568cf3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十八条（节选）　市、县（市）、石龙区人民政府应当加快智慧公共交通体系建设，推进物联网、大数据、移动互联网等现代信息技术在智能支付、车辆运营调度、安全监控、消防安全、应急处置等城市公共汽车运营、管理等方面的应用，提升城市公共汽车客运智能化水平。
并列三项任务
-/
def check_010104d99d63_18 : Rule := ⟨"市、县（市）、石龙区人民政府", "加快智慧公共交通体系建设", "推进物联网、大数据、移动互联网等现代信息技术在智能支付、车辆运营调度、安全监控、消防安全、应急处置等城市公共汽车运营、管理等方面的应用", ["提升城市公共汽车客运智能化水平"]⟩
theorem rule_010104d99d63_18 (x : Record) :
    review check_010104d99d63_18 x = .missing ↔ gap check_010104d99d63_18 x :=
  missing_iff check_010104d99d63_18 x
example : tests check_010104d99d63_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第十六条（节选）　市、县（市、区）人民政府应当统筹设置早（夜）市、便民服务销售点、集贸市场，引导商贩归行就市，规范管理。
并列三项任务
-/
def check_f98936faa82b_16 : Rule := ⟨"市、县（市、区）人民政府", "统筹设置早（夜）市、便民服务销售点、集贸市场", "引导商贩归行就市", ["规范管理"]⟩
theorem rule_f98936faa82b_16 (x : Record) :
    review check_f98936faa82b_16 x = .missing ↔ gap check_f98936faa82b_16 x :=
  missing_iff check_f98936faa82b_16 x
example : tests check_f98936faa82b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二十一条（节选）　共享交通工具经营者应当规范运营和服务，及时纠正共享交通工具随意停放等影响市容环境和公共交通秩序的行为。
并列两项任务
-/
def check_f98936faa82b_21 : Rule := ⟨"共享交通工具经营者", "规范运营和服务", "及时纠正共享交通工具随意停放等影响市容环境和公共交通秩序的行为", []⟩
theorem rule_f98936faa82b_21 (x : Record) :
    review check_f98936faa82b_21 x = .missing ↔ gap check_f98936faa82b_21 x :=
  missing_iff check_f98936faa82b_21 x
example : tests check_f98936faa82b_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第五条（节选）　城市绿化行政主管部门应当加强城市绿化的科学研究，推广使用绿化建设和养护先进技术，建设海绵型、节约型、园林艺术型城市绿地。
并列三项任务
-/
def check_64d87ce544c6_5 : Rule := ⟨"城市绿化行政主管部门", "加强城市绿化的科学研究", "推广使用绿化建设和养护先进技术", ["建设海绵型、节约型、园林艺术型城市绿地"]⟩
theorem rule_64d87ce544c6_5 (x : Record) :
    review check_64d87ce544c6_5 x = .missing ↔ gap check_64d87ce544c6_5 x :=
  missing_iff check_64d87ce544c6_5 x
example : tests check_64d87ce544c6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立志愿服务保障和激励机制，维护志愿者和志愿服务组织的合法权益。
并列两项任务
-/
def check_050614f793e3_26 : Rule := ⟨"市、县（市、区）人民政府", "建立志愿服务保障和激励机制", "维护志愿者和志愿服务组织的合法权益", []⟩
theorem rule_050614f793e3_26 (x : Record) :
    review check_050614f793e3_26 x = .missing ↔ gap check_050614f793e3_26 x :=
  missing_iff check_050614f793e3_26 x
example : tests check_050614f793e3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第六条（节选）　水行政主管部门应当制定节约用水年度宣传计划，定期开展宣传活动。
并列两项任务
-/
def check_e66fd5f03f7b_6 : Rule := ⟨"水行政主管部门", "制定节约用水年度宣传计划", "定期开展宣传活动", []⟩
theorem rule_e66fd5f03f7b_6 (x : Record) :
    review check_e66fd5f03f7b_6 x = .missing ↔ gap check_e66fd5f03f7b_6 x :=
  missing_iff check_e66fd5f03f7b_6 x
example : tests check_e66fd5f03f7b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
