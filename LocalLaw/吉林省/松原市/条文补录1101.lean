import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四条（节选）　市人民政府应当加强本行政区域内农村人居环境治理工作的组织领导，做好统筹协调和督促检查等工作，及时处理农村人居环境治理中的重大事项。
并列三项任务
-/
def check_9ba7285563b9_4 : Rule := ⟨"市人民政府", "加强本行政区域内农村人居环境治理工作的组织领导", "做好统筹协调和督促检查等工作", ["及时处理农村人居环境治理中的重大事项"]⟩
theorem rule_9ba7285563b9_4 (x : Record) :
    review check_9ba7285563b9_4 x = .missing ↔ gap check_9ba7285563b9_4 x :=
  missing_iff check_9ba7285563b9_4 x
example : tests check_9ba7285563b9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第七条（节选）　市、县（市、区）人民政府应当推进农村清洁能源高效利用，鼓励使用电能、太阳能、风能、燃气、沼气、地热等清洁能源。
并列两项任务
-/
def check_9ba7285563b9_7 : Rule := ⟨"市、县（市、区）人民政府", "推进农村清洁能源高效利用", "鼓励使用电能、太阳能、风能、燃气、沼气、地热等清洁能源", []⟩
theorem rule_9ba7285563b9_7 (x : Record) :
    review check_9ba7285563b9_7 x = .missing ↔ gap check_9ba7285563b9_7 x :=
  missing_iff check_9ba7285563b9_7 x
example : tests check_9ba7285563b9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第八条（节选）　市、县（市、区）人民政府、乡（镇）人民政府应当加强农村人居环境治理的宣传教育，提高公众参与农村人居环境治理活动的意识。
并列两项任务
-/
def check_9ba7285563b9_8 : Rule := ⟨"市、县（市、区）人民政府、乡（镇）人民政府", "加强农村人居环境治理的宣传教育", "提高公众参与农村人居环境治理活动的意识", []⟩
theorem rule_9ba7285563b9_8 (x : Record) :
    review check_9ba7285563b9_8 x = .missing ↔ gap check_9ba7285563b9_8 x :=
  missing_iff check_9ba7285563b9_8 x
example : tests check_9ba7285563b9_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当加强对畜禽养殖污染防治工作的组织领导，采取有效措施，加大资金投入，扶持畜禽养殖污染防治以及畜禽养殖废弃物综合利用。
并列四项任务
-/
def check_9ba7285563b9_41 : Rule := ⟨"市、县（市、区）人民政府", "加强对畜禽养殖污染防治工作的组织领导", "采取有效措施", ["加大资金投入", "扶持畜禽养殖污染防治以及畜禽养殖废弃物综合利用"]⟩
theorem rule_9ba7285563b9_41 (x : Record) :
    review check_9ba7285563b9_41 x = .missing ↔ gap check_9ba7285563b9_41 x :=
  missing_iff check_9ba7285563b9_41 x
example : tests check_9ba7285563b9_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第六条（节选）　县（市、区）人民政府应当落实本辖区内农村道路交通安全工作，强化有关部门和乡镇人民政府农村道路交通安全责任，加强乡镇交通安全治理工作站、行政村交通安全劝导站建设，组织配备乡镇交通安全员、行政村交通安全劝导员、驻村辅警，并落实相关责任。
并列五项任务
-/
def check_76077ec60450_6 : Rule := ⟨"县（市、区）人民政府", "落实本辖区内农村道路交通安全工作", "强化有关部门和乡镇人民政府农村道路交通安全责任", ["加强乡镇交通安全治理工作站、行政村交通安全劝导站建设", "组织配备乡镇交通安全员、行政村交通安全劝导员、驻村辅警", "并落实相关责任"]⟩
theorem rule_76077ec60450_6 (x : Record) :
    review check_76077ec60450_6 x = .missing ↔ gap check_76077ec60450_6 x :=
  missing_iff check_76077ec60450_6 x
example : tests check_76077ec60450_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第十八条（节选）　市、县（市、区）人民政府农业农村部门应当加强政策引导、宣传教育、监督执法，引导机主对拖拉机挂车和联合收割机粘贴反光标识；
并列两项任务
-/
def check_76077ec60450_18 : Rule := ⟨"市、县（市、区）人民政府农业农村部门", "加强政策引导、宣传教育、监督执法", "引导机主对拖拉机挂车和联合收割机粘贴反光标识", []⟩
theorem rule_76077ec60450_18 (x : Record) :
    review check_76077ec60450_18 x = .missing ↔ gap check_76077ec60450_18 x :=
  missing_iff check_76077ec60450_18 x
example : tests check_76077ec60450_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第十三条（节选）　市、县（市）人民政府城市绿化主管部门应当加强市树、市花的培育，扩大市树、市花的栽植面积。
并列两项任务
-/
def check_30543a89d603_13 : Rule := ⟨"市、县（市）人民政府城市绿化主管部门", "加强市树、市花的培育", "扩大市树、市花的栽植面积", []⟩
theorem rule_30543a89d603_13 (x : Record) :
    review check_30543a89d603_13 x = .missing ↔ gap check_30543a89d603_13 x :=
  missing_iff check_30543a89d603_13 x
example : tests check_30543a89d603_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织应当加强生活垃圾分类的宣传教育，普及生活垃圾分类知识，倡导绿色低碳的生活方式。
并列三项任务
-/
def check_ce6447a3e0bb_6 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织", "加强生活垃圾分类的宣传教育", "普及生活垃圾分类知识", ["倡导绿色低碳的生活方式"]⟩
theorem rule_ce6447a3e0bb_6 (x : Record) :
    review check_ce6447a3e0bb_6 x = .missing ↔ gap check_ce6447a3e0bb_6 x :=
  missing_iff check_ce6447a3e0bb_6 x
example : tests check_ce6447a3e0bb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织开展饮用水水源保护宣传，普及饮用水水源保护的法律法规和科学知识。
并列两项任务
-/
def check_b01c60b5529a_8 : Rule := ⟨"市、县（市、区）人民政府", "组织开展饮用水水源保护宣传", "普及饮用水水源保护的法律法规和科学知识", []⟩
theorem rule_b01c60b5529a_8 (x : Record) :
    review check_b01c60b5529a_8 x = .missing ↔ gap check_b01c60b5529a_8 x :=
  missing_iff check_b01c60b5529a_8 x
example : tests check_b01c60b5529a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加强饮用水水源污染事故应急处理工作，组织编制饮用水水源安全突发事件应急预案。
并列两项任务
-/
def check_b01c60b5529a_17 : Rule := ⟨"市、县（市、区）人民政府", "加强饮用水水源污染事故应急处理工作", "组织编制饮用水水源安全突发事件应急预案", []⟩
theorem rule_b01c60b5529a_17 (x : Record) :
    review check_b01c60b5529a_17 x = .missing ↔ gap check_b01c60b5529a_17 x :=
  missing_iff check_b01c60b5529a_17 x
example : tests check_b01c60b5529a_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
