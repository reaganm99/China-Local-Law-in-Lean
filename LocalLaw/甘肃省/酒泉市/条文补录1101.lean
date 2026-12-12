import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第十五条（节选）　市、县（区）人民政府应当建立健全农田防护林建设多元化资金投入和保障机制，鼓励和支持企业、农（牧）民专业合作社、种植大户、个人参与农田防护林建设。
并列两项任务
-/
def check_e13c6e9a5fe4_15 : Rule := ⟨"市、县（区）人民政府", "建立健全农田防护林建设多元化资金投入和保障机制", "鼓励和支持企业、农（牧）民专业合作社、种植大户、个人参与农田防护林建设", []⟩
theorem rule_e13c6e9a5fe4_15 (x : Record) :
    review check_e13c6e9a5fe4_15 x = .missing ↔ gap check_e13c6e9a5fe4_15 x :=
  missing_iff check_e13c6e9a5fe4_15 x
example : tests check_e13c6e9a5fe4_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第十七条（节选）　县（市、区）人民政府应当加强同辖区相关流域机构的协作沟通，做好生态用水保障。
并列两项任务
-/
def check_e13c6e9a5fe4_17 : Rule := ⟨"县（市、区）人民政府", "加强同辖区相关流域机构的协作沟通", "做好生态用水保障", []⟩
theorem rule_e13c6e9a5fe4_17 (x : Record) :
    review check_e13c6e9a5fe4_17 x = .missing ↔ gap check_e13c6e9a5fe4_17 x :=
  missing_iff check_e13c6e9a5fe4_17 x
example : tests check_e13c6e9a5fe4_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第九条（节选）　使用电动车从事租赁、物流、配送、外卖等经营活动的企业应当落实安全管理主体责任，协助政府有关部门对本企业所属的电动车及其驾驶人、用于本企业业务经营的电动车及其驾驶人进行监督和管理。
并列两项任务
-/
def check_dd769864939c_9 : Rule := ⟨"使用电动车从事租赁、物流、配送、外卖等经营活动的企业", "落实安全管理主体责任", "协助政府有关部门对本企业所属的电动车及其驾驶人、用于本企业业务经营的电动车及其驾驶人进行监督和管理", []⟩
theorem rule_dd769864939c_9 (x : Record) :
    review check_dd769864939c_9 x = .missing ↔ gap check_dd769864939c_9 x :=
  missing_iff check_dd769864939c_9 x
example : tests check_dd769864939c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第七条（节选）　市、县（市、区）、乡镇人民政府、街道办事处及其有关部门应当组织开展饮用水水源地保护的宣传教育，普及相关法律法规和科学知识。
并列两项任务
-/
def check_0d34ae0a35ec_7 : Rule := ⟨"市、县（市、区）、乡镇人民政府、街道办事处及其有关部门", "组织开展饮用水水源地保护的宣传教育", "普及相关法律法规和科学知识", []⟩
theorem rule_0d34ae0a35ec_7 (x : Record) :
    review check_0d34ae0a35ec_7 x = .missing ↔ gap check_0d34ae0a35ec_7 x :=
  missing_iff check_0d34ae0a35ec_7 x
example : tests check_0d34ae0a35ec_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第二十八条（节选）　市、县（市、区）人民政府林业和草原行政主管部门应当加强饮用水水源保护区内水源涵养林、护岸林、防风固沙林和周边防护林的建设管理，强化林草植被保护，维护饮用水水源保护区生态安全。
并列三项任务
-/
def check_0d34ae0a35ec_28 : Rule := ⟨"市、县（市、区）人民政府林业和草原行政主管部门", "加强饮用水水源保护区内水源涵养林、护岸林、防风固沙林和周边防护林的建设管理", "强化林草植被保护", ["维护饮用水水源保护区生态安全"]⟩
theorem rule_0d34ae0a35ec_28 (x : Record) :
    review check_0d34ae0a35ec_28 x = .missing ↔ gap check_0d34ae0a35ec_28 x :=
  missing_iff check_0d34ae0a35ec_28 x
example : tests check_0d34ae0a35ec_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当组织生态环境、水行政、城乡建设、卫生健康等部门，建立饮用水水源信息管理系统和共享机制。
并列两项任务
-/
def check_0d34ae0a35ec_29 : Rule := ⟨"市、县（市、区）人民政府", "组织生态环境、水行政、城乡建设、卫生健康等部门", "建立饮用水水源信息管理系统和共享机制", []⟩
theorem rule_0d34ae0a35ec_29 (x : Record) :
    review check_0d34ae0a35ec_29 x = .missing ↔ gap check_0d34ae0a35ec_29 x :=
  missing_iff check_0d34ae0a35ec_29 x
example : tests check_0d34ae0a35ec_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当制定饮用水安全突发事件应急预案，建设应急物资储备库，完善预警机制和保障措施。
并列三项任务
-/
def check_0d34ae0a35ec_32 : Rule := ⟨"市、县（市、区）人民政府", "制定饮用水安全突发事件应急预案", "建设应急物资储备库", ["完善预警机制和保障措施"]⟩
theorem rule_0d34ae0a35ec_32 (x : Record) :
    review check_0d34ae0a35ec_32 x = .missing ↔ gap check_0d34ae0a35ec_32 x :=
  missing_iff check_0d34ae0a35ec_32 x
example : tests check_0d34ae0a35ec_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
