import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第十条（节选）　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_d623301e6458_10 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_d623301e6458_10 (x : Record) :
    review check_d623301e6458_10 x = .missing ↔ gap check_d623301e6458_10 x :=
  missing_iff check_d623301e6458_10 x
example : tests check_d623301e6458_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十七条（节选）　市、县（区）人民政府应当组织编制本行政区域的城镇污水集中处理设施建设规划，统筹安排建设城镇污水集中处理设施及配套管网。
并列两项任务
-/
def check_4f04aee2ba23_27 : Rule := ⟨"市、县（区）人民政府", "组织编制本行政区域的城镇污水集中处理设施建设规划", "统筹安排建设城镇污水集中处理设施及配套管网", []⟩
theorem rule_4f04aee2ba23_27 (x : Record) :
    review check_4f04aee2ba23_27 x = .missing ↔ gap check_4f04aee2ba23_27 x :=
  missing_iff check_4f04aee2ba23_27 x
example : tests check_4f04aee2ba23_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第八条（节选）　市、县（区）人民政府应当提升冰雪产业服务水平，加强冰雪产业项目周边的电力、通信等基础设施建设，完善餐饮、物流等生活服务设施。
并列三项任务
-/
def check_eddd041e01e6_8 : Rule := ⟨"市、县（区）人民政府", "提升冰雪产业服务水平", "加强冰雪产业项目周边的电力、通信等基础设施建设", ["完善餐饮、物流等生活服务设施"]⟩
theorem rule_eddd041e01e6_8 (x : Record) :
    review check_eddd041e01e6_8 x = .missing ↔ gap check_eddd041e01e6_8 x :=
  missing_iff check_eddd041e01e6_8 x
example : tests check_eddd041e01e6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十二条（节选）　市、县（区）人民政府教育、体育等主管部门应当推动冰雪运动进校园，鼓励优秀退役运动员担任冰雪运动教师和教练员。
并列两项任务
-/
def check_eddd041e01e6_12 : Rule := ⟨"市、县（区）人民政府教育、体育等主管部门", "推动冰雪运动进校园", "鼓励优秀退役运动员担任冰雪运动教师和教练员", []⟩
theorem rule_eddd041e01e6_12 (x : Record) :
    review check_eddd041e01e6_12 x = .missing ↔ gap check_eddd041e01e6_12 x :=
  missing_iff check_eddd041e01e6_12 x
example : tests check_eddd041e01e6_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十九条（节选）　市、县（区）人民政府应当开展跨境冰雪赛事、冰雪旅游、冰雪商贸等友好交流，拓宽冰雪人文交流渠道。
并列两项任务
-/
def check_eddd041e01e6_19 : Rule := ⟨"市、县（区）人民政府", "开展跨境冰雪赛事、冰雪旅游、冰雪商贸等友好交流", "拓宽冰雪人文交流渠道", []⟩
theorem rule_eddd041e01e6_19 (x : Record) :
    review check_eddd041e01e6_19 x = .missing ↔ gap check_eddd041e01e6_19 x :=
  missing_iff check_eddd041e01e6_19 x
example : tests check_eddd041e01e6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第六条（节选）　市、县（区）人民政府应当加强建筑垃圾污染环境的防治，建立建筑垃圾分类处理制度，制定包括源头减量、分类处理、消纳设施和场所布局及建设等在内的建筑垃圾污染环境防治工作规划。
并列三项任务
-/
def check_0404b09ee550_6 : Rule := ⟨"市、县（区）人民政府", "加强建筑垃圾污染环境的防治", "建立建筑垃圾分类处理制度", ["制定包括源头减量、分类处理、消纳设施和场所布局及建设等在内的建筑垃圾污染环境防治工作规划"]⟩
theorem rule_0404b09ee550_6 (x : Record) :
    review check_0404b09ee550_6 x = .missing ↔ gap check_0404b09ee550_6 x :=
  missing_iff check_0404b09ee550_6 x
example : tests check_0404b09ee550_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第五条（节选）　市、县（区）、乡（镇）人民政府应当做好祭祀管理工作，建立议事协调机构，统筹协调祭祀工作中的重大事项。
并列三项任务
-/
def check_5e45bb5eadd5_5 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "做好祭祀管理工作", "建立议事协调机构", ["统筹协调祭祀工作中的重大事项"]⟩
theorem rule_5e45bb5eadd5_5 (x : Record) :
    review check_5e45bb5eadd5_5 x = .missing ↔ gap check_5e45bb5eadd5_5 x :=
  missing_iff check_5e45bb5eadd5_5 x
example : tests check_5e45bb5eadd5_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第六条（节选）　市、县（区）人民政府及有关部门应当加强文明停车行为宣传教育，倡导公交先行、合理用车、绿色出行理念。
并列两项任务
-/
def check_db33760e3529_6 : Rule := ⟨"市、县（区）人民政府及有关部门", "加强文明停车行为宣传教育", "倡导公交先行、合理用车、绿色出行理念", []⟩
theorem rule_db33760e3529_6 (x : Record) :
    review check_db33760e3529_6 x = .missing ↔ gap check_db33760e3529_6 x :=
  missing_iff check_db33760e3529_6 x
example : tests check_db33760e3529_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第五条（节选）　市、县（区）人民政府应当建立健全煤矸石污染环境防治生态保护补偿相关机制，采取资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种补偿方式。
并列两项任务
-/
def check_2a112754cd8e_5 : Rule := ⟨"市、县（区）人民政府", "建立健全煤矸石污染环境防治生态保护补偿相关机制", "采取资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种补偿方式", []⟩
theorem rule_2a112754cd8e_5 (x : Record) :
    review check_2a112754cd8e_5 x = .missing ↔ gap check_2a112754cd8e_5 x :=
  missing_iff check_2a112754cd8e_5 x
example : tests check_2a112754cd8e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第六条（节选）　市、县（区）人民代表大会常务委员会应当加强对美丽乡村建设的监督工作，定期开展执法检查。
并列两项任务
-/
def check_e0e6eb9a73f8_6 : Rule := ⟨"市、县（区）人民代表大会常务委员会", "加强对美丽乡村建设的监督工作", "定期开展执法检查", []⟩
theorem rule_e0e6eb9a73f8_6 (x : Record) :
    review check_e0e6eb9a73f8_6 x = .missing ↔ gap check_e0e6eb9a73f8_6 x :=
  missing_iff check_e0e6eb9a73f8_6 x
example : tests check_e0e6eb9a73f8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第八条（节选）　市、县（区）人民政府应当发挥财政资金的导向作用，支持农村基础设施、公共服务设施建设。
并列两项任务
-/
def check_e0e6eb9a73f8_8 : Rule := ⟨"市、县（区）人民政府", "发挥财政资金的导向作用", "支持农村基础设施、公共服务设施建设", []⟩
theorem rule_e0e6eb9a73f8_8 (x : Record) :
    review check_e0e6eb9a73f8_8 x = .missing ↔ gap check_e0e6eb9a73f8_8 x :=
  missing_iff check_e0e6eb9a73f8_8 x
example : tests check_e0e6eb9a73f8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十五条（节选）　市、县（区）交通运输主管部门应当组织推进本行政区域内农村公路建设，加强城乡公路网络有效衔接。
并列两项任务
-/
def check_e0e6eb9a73f8_15 : Rule := ⟨"市、县（区）交通运输主管部门", "组织推进本行政区域内农村公路建设", "加强城乡公路网络有效衔接", []⟩
theorem rule_e0e6eb9a73f8_15 (x : Record) :
    review check_e0e6eb9a73f8_15 x = .missing ↔ gap check_e0e6eb9a73f8_15 x :=
  missing_iff check_e0e6eb9a73f8_15 x
example : tests check_e0e6eb9a73f8_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
