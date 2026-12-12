import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对农贸市场建设管理的组织领导，建立健全农贸市场建设管理联席会议制度，协调解决农贸市场建设和管理中的重大问题。
并列三项任务
-/
def check_b3ff1089132b_5 : Rule := ⟨"市、县（市、区）人民政府", "加强对农贸市场建设管理的组织领导", "建立健全农贸市场建设管理联席会议制度", ["协调解决农贸市场建设和管理中的重大问题"]⟩
theorem rule_b3ff1089132b_5 (x : Record) :
    review check_b3ff1089132b_5 x = .missing ↔ gap check_b3ff1089132b_5 x :=
  missing_iff check_b3ff1089132b_5 x
example : tests check_b3ff1089132b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第七条（节选）　农贸市场行业组织应当发挥行业自律作用，促进行业规范有序发展。
并列两项任务
-/
def check_b3ff1089132b_7 : Rule := ⟨"农贸市场行业组织", "发挥行业自律作用", "促进行业规范有序发展", []⟩
theorem rule_b3ff1089132b_7 (x : Record) :
    review check_b3ff1089132b_7 x = .missing ↔ gap check_b3ff1089132b_7 x :=
  missing_iff check_b3ff1089132b_7 x
example : tests check_b3ff1089132b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第十二条（节选）　市、县（市、区）人民政府应当鼓励和支持农贸市场开办者按照国家、省文明创建等规范要求进行建设和改造，提升农贸市场服务水平。
并列两项任务
-/
def check_b3ff1089132b_12 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持农贸市场开办者按照国家、省文明创建等规范要求进行建设和改造", "提升农贸市场服务水平", []⟩
theorem rule_b3ff1089132b_12 (x : Record) :
    review check_b3ff1089132b_12 x = .missing ↔ gap check_b3ff1089132b_12 x :=
  missing_iff check_b3ff1089132b_12 x
example : tests check_b3ff1089132b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第二十七条（节选）　市、县（市、区）人民政府城市管理部门应当加强农贸市场以及周边环境卫生的日常巡查，依法查处不履行市容和环境卫生责任区责任、占用公共区域经营等行为。
并列两项任务
-/
def check_b3ff1089132b_27 : Rule := ⟨"市、县（市、区）人民政府城市管理部门", "加强农贸市场以及周边环境卫生的日常巡查", "依法查处不履行市容和环境卫生责任区责任、占用公共区域经营等行为", []⟩
theorem rule_b3ff1089132b_27 (x : Record) :
    review check_b3ff1089132b_27 x = .missing ↔ gap check_b3ff1089132b_27 x :=
  missing_iff check_b3ff1089132b_27 x
example : tests check_b3ff1089132b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第四条（节选）　市、县（市、区）人民政府应当推进城市数字化管理，建立城市市容和环境卫生管理信息共享机制。
并列两项任务
-/
def check_55eb2ab81a46_4 : Rule := ⟨"市、县（市、区）人民政府", "推进城市数字化管理", "建立城市市容和环境卫生管理信息共享机制", []⟩
theorem rule_55eb2ab81a46_4 (x : Record) :
    review check_55eb2ab81a46_4 x = .missing ↔ gap check_55eb2ab81a46_4 x :=
  missing_iff check_55eb2ab81a46_4 x
example : tests check_55eb2ab81a46_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十一条（节选）　市、县（市、区）人民政府及有关部门应当支持依法成立志愿服务组织，鼓励、支持单位和个人的志愿服务行为。
并列两项任务
-/
def check_380079c54302_21 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "支持依法成立志愿服务组织", "鼓励、支持单位和个人的志愿服务行为", []⟩
theorem rule_380079c54302_21 (x : Record) :
    review check_380079c54302_21 x = .missing ↔ gap check_380079c54302_21 x :=
  missing_iff check_380079c54302_21 x
example : tests check_380079c54302_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十七条（节选）　市、县（市、区）人民政府及有关部门应当加强政务诚信建设，发挥政府在社会信用体系建设中的表率作用。
并列两项任务
-/
def check_380079c54302_27 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强政务诚信建设", "发挥政府在社会信用体系建设中的表率作用", []⟩
theorem rule_380079c54302_27 (x : Record) :
    review check_380079c54302_27 x = .missing ↔ gap check_380079c54302_27 x :=
  missing_iff check_380079c54302_27 x
example : tests check_380079c54302_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第三十条（节选）　教育主管部门应当推进文明校园建设，开展文明礼仪、文明行为、公共卫生安全教育。
并列两项任务
-/
def check_380079c54302_30 : Rule := ⟨"教育主管部门", "推进文明校园建设", "开展文明礼仪、文明行为、公共卫生安全教育", []⟩
theorem rule_380079c54302_30 (x : Record) :
    review check_380079c54302_30 x = .missing ↔ gap check_380079c54302_30 x :=
  missing_iff check_380079c54302_30 x
example : tests check_380079c54302_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立健全社会心理服务体系，完善突发事件处置中的心理危机干预和援助应急机制，促进全民心理健康。
并列三项任务
-/
def check_1657d9fc1d42_9 : Rule := ⟨"市、县（市、区）人民政府", "建立健全社会心理服务体系", "完善突发事件处置中的心理危机干预和援助应急机制", ["促进全民心理健康"]⟩
theorem rule_1657d9fc1d42_9 (x : Record) :
    review check_1657d9fc1d42_9 x = .missing ↔ gap check_1657d9fc1d42_9 x :=
  missing_iff check_1657d9fc1d42_9 x
example : tests check_1657d9fc1d42_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立环境卫生管理长效机制，定期开展环境卫生治理活动，提高城乡环境卫生整体水平。
并列三项任务
-/
def check_1657d9fc1d42_17 : Rule := ⟨"市、县（市、区）人民政府", "建立环境卫生管理长效机制", "定期开展环境卫生治理活动", ["提高城乡环境卫生整体水平"]⟩
theorem rule_1657d9fc1d42_17 (x : Record) :
    review check_1657d9fc1d42_17 x = .missing ↔ gap check_1657d9fc1d42_17 x :=
  missing_iff check_1657d9fc1d42_17 x
example : tests check_1657d9fc1d42_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强爱国卫生工作信息化建设，推进相关基础数据在部门间共享。
并列两项任务
-/
def check_1657d9fc1d42_26 : Rule := ⟨"市、县（市、区）人民政府", "加强爱国卫生工作信息化建设", "推进相关基础数据在部门间共享", []⟩
theorem rule_1657d9fc1d42_26 (x : Record) :
    review check_1657d9fc1d42_26 x = .missing ↔ gap check_1657d9fc1d42_26 x :=
  missing_iff check_1657d9fc1d42_26 x
example : tests check_1657d9fc1d42_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强生活垃圾源头减量和分类工作，建立生活垃圾分类管理联席会议制度，协调解决生活垃圾分类管理工作中的重大事项。
并列三项任务
-/
def check_7f6cc3eec192_5 : Rule := ⟨"市、县（市、区）人民政府", "加强生活垃圾源头减量和分类工作", "建立生活垃圾分类管理联席会议制度", ["协调解决生活垃圾分类管理工作中的重大事项"]⟩
theorem rule_7f6cc3eec192_5 (x : Record) :
    review check_7f6cc3eec192_5 x = .missing ↔ gap check_7f6cc3eec192_5 x :=
  missing_iff check_7f6cc3eec192_5 x
example : tests check_7f6cc3eec192_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第十二条（节选）　市、县（市、区）城市管理主管部门应当建立激励机制，鼓励、引导单位和个人开展生活垃圾分类活动。
并列两项任务
-/
def check_7f6cc3eec192_12 : Rule := ⟨"市、县（市、区）城市管理主管部门", "建立激励机制", "鼓励、引导单位和个人开展生活垃圾分类活动", []⟩
theorem rule_7f6cc3eec192_12 (x : Record) :
    review check_7f6cc3eec192_12 x = .missing ↔ gap check_7f6cc3eec192_12 x :=
  missing_iff check_7f6cc3eec192_12 x
example : tests check_7f6cc3eec192_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第十三条（节选）　市、县（市、区）、乡（镇）人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制，鼓励单位和个人减少生活垃圾的产生。
并列两项任务
-/
def check_7f6cc3eec192_13 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制", "鼓励单位和个人减少生活垃圾的产生", []⟩
theorem rule_7f6cc3eec192_13 (x : Record) :
    review check_7f6cc3eec192_13 x = .missing ↔ gap check_7f6cc3eec192_13 x :=
  missing_iff check_7f6cc3eec192_13 x
example : tests check_7f6cc3eec192_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
