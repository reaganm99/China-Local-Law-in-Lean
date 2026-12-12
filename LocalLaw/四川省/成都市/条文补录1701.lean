import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文节选
第七条（节选）　学校应当开展献血知识教育。
开展活动
-/
def check_a6da7749e7e3_7 : Rule := ⟨"学校", .conduct, "献血知识教育"⟩
theorem rule_a6da7749e7e3_7 (e : Evidence) :
    review check_a6da7749e7e3_7 e = .missing ↔ gap check_a6da7749e7e3_7 e :=
  gap_iff check_a6da7749e7e3_7 e
example : tests check_a6da7749e7e3_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六十九条（节选）　市和区（市）县人民政府及其有关部门应当加强组织领导，
加强工作
-/
def check_aafa900937ca_69 : Rule := ⟨"市和区（市）县人民政府及其有关部门", .strengthen, "组织领导"⟩
theorem rule_aafa900937ca_69 (e : Evidence) :
    review check_aafa900937ca_69 e = .missing ↔ gap check_aafa900937ca_69 e :=
  gap_iff check_aafa900937ca_69 e
example : tests check_aafa900937ca_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第十九条（节选）　市和县（市、区）人民政府住建主管部门应当组织住房租赁企业、住房租赁经纪机构对从业人员实行实名管理、全员入库、统一编号，
组织活动
-/
def check_5fd4f1b8ea7f_19 : Rule := ⟨"市和县（市、区）人民政府住建主管部门", .organize, "住房租赁企业、住房租赁经纪机构对从业人员实行实名管理、全员入库、统一编号"⟩
theorem rule_5fd4f1b8ea7f_19 (e : Evidence) :
    review check_5fd4f1b8ea7f_19 e = .missing ↔ gap check_5fd4f1b8ea7f_19 e :=
  gap_iff check_5fd4f1b8ea7f_19 e
example : tests check_5fd4f1b8ea7f_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第四条（节选）　市和县（市、区）人民政府应当加强对供水工作的组织领导，
加强工作
-/
def check_2b41c3236617_4 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对供水工作的组织领导"⟩
theorem rule_2b41c3236617_4 (e : Evidence) :
    review check_2b41c3236617_4 e = .missing ↔ gap check_2b41c3236617_4 e :=
  gap_iff check_2b41c3236617_4 e
example : tests check_2b41c3236617_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第四条（节选）　市和县（市、区）人民政府应当加强对旅游业融合发展工作的组织和领导，
加强工作
-/
def check_81eb5e09953f_4 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对旅游业融合发展工作的组织和领导"⟩
theorem rule_81eb5e09953f_4 (e : Evidence) :
    review check_81eb5e09953f_4 e = .missing ↔ gap check_81eb5e09953f_4 e :=
  gap_iff check_81eb5e09953f_4 e
example : tests check_81eb5e09953f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十九条（节选）　县（市、区）人民政府及有关部门应当加强对未开发、未开放区域的管理，
加强工作
-/
def check_81eb5e09953f_29 : Rule := ⟨"县（市、区）人民政府及有关部门", .strengthen, "对未开发、未开放区域的管理"⟩
theorem rule_81eb5e09953f_29 (e : Evidence) :
    review check_81eb5e09953f_29 e = .missing ↔ gap check_81eb5e09953f_29 e :=
  gap_iff check_81eb5e09953f_29 e
example : tests check_81eb5e09953f_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第五条（节选）　市和县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_ee8c05b55d4d_5 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_ee8c05b55d4d_5 (e : Evidence) :
    review check_ee8c05b55d4d_5 e = .missing ↔ gap check_ee8c05b55d4d_5 e :=
  gap_iff check_ee8c05b55d4d_5 e
example : tests check_ee8c05b55d4d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第六条（节选）　市和区（市）县人民政府应当组织相关部门开展地下空间普查，
组织活动
-/
def check_0b453f2f8185_6 : Rule := ⟨"市和区（市）县人民政府", .organize, "相关部门开展地下空间普查"⟩
theorem rule_0b453f2f8185_6 (e : Evidence) :
    review check_0b453f2f8185_6 e = .missing ↔ gap check_0b453f2f8185_6 e :=
  gap_iff check_0b453f2f8185_6 e
example : tests check_0b453f2f8185_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第二十七条（节选）　市和区（市）县人民政府应当加强对历史地名保护工作的领导，
加强工作
-/
def check_9d4a7a2729ee_27 : Rule := ⟨"市和区（市）县人民政府", .strengthen, "对历史地名保护工作的领导"⟩
theorem rule_9d4a7a2729ee_27 (e : Evidence) :
    review check_9d4a7a2729ee_27 e = .missing ↔ gap check_9d4a7a2729ee_27 e :=
  gap_iff check_9d4a7a2729ee_27 e
example : tests check_9d4a7a2729ee_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第九条（节选）　市和区（市）县人民政府应当加强都江堰、青城山、武侯祠、杜甫草堂、宽窄巷子等文化遗迹的保护工作，
加强工作
-/
def check_e8fa2328d344_9 : Rule := ⟨"市和区（市）县人民政府", .strengthen, "都江堰、青城山、武侯祠、杜甫草堂、宽窄巷子等文化遗迹的保护工作"⟩
theorem rule_e8fa2328d344_9 (e : Evidence) :
    review check_e8fa2328d344_9 e = .missing ↔ gap check_e8fa2328d344_9 e :=
  gap_iff check_e8fa2328d344_9 e
example : tests check_e8fa2328d344_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第三十六条（节选）　建设、城市管理、经信等主管部门应当加强对架空管线、过街天桥、桥梁、通信基站、地铁出入口等地上市政公用设施的风貌管理，
加强工作
-/
def check_9bd4cf5abcf3_36 : Rule := ⟨"建设、城市管理、经信等主管部门", .strengthen, "对架空管线、过街天桥、桥梁、通信基站、地铁出入口等地上市政公用设施的风貌管理"⟩
theorem rule_9bd4cf5abcf3_36 (e : Evidence) :
    review check_9bd4cf5abcf3_36 e = .missing ↔ gap check_9bd4cf5abcf3_36 e :=
  gap_iff check_9bd4cf5abcf3_36 e
example : tests check_9bd4cf5abcf3_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十七条（节选）　市和县（市、区）人民政府应当组织对城市更新项目实施情况和更新效果进行评估，
组织活动
-/
def check_8b551e7085db_27 : Rule := ⟨"市和县（市、区）人民政府", .organize, "对城市更新项目实施情况和更新效果进行评估"⟩
theorem rule_8b551e7085db_27 (e : Evidence) :
    review check_8b551e7085db_27 e = .missing ↔ gap check_8b551e7085db_27 e :=
  gap_iff check_8b551e7085db_27 e
example : tests check_8b551e7085db_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十八条（节选）　市和县（市、区）人民政府应当组织发展改革、规划和自然资源、住建、城市管理等部门，
组织活动
-/
def check_8b551e7085db_28 : Rule := ⟨"市和县（市、区）人民政府", .organize, "发展改革、规划和自然资源、住建、城市管理等部门"⟩
theorem rule_8b551e7085db_28 (e : Evidence) :
    review check_8b551e7085db_28 e = .missing ↔ gap check_8b551e7085db_28 e :=
  gap_iff check_8b551e7085db_28 e
example : tests check_8b551e7085db_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十八条（节选）　市和县（市、区）人民政府及其有关部门应当加强对本辖区城市更新活动的监督。
加强工作
-/
def check_8b551e7085db_38 : Rule := ⟨"市和县（市、区）人民政府及其有关部门", .strengthen, "对本辖区城市更新活动的监督"⟩
theorem rule_8b551e7085db_38 (e : Evidence) :
    review check_8b551e7085db_38 e = .missing ↔ gap check_8b551e7085db_38 e :=
  gap_iff check_8b551e7085db_38 e
example : tests check_8b551e7085db_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第四十一条（节选）　市和区（市）县人民政府应当加强对城市管理综合行政执法工作的监督，
加强工作
-/
def check_0828bd8d83dc_41 : Rule := ⟨"市和区（市）县人民政府", .strengthen, "对城市管理综合行政执法工作的监督"⟩
theorem rule_0828bd8d83dc_41 (e : Evidence) :
    review check_0828bd8d83dc_41 e = .missing ↔ gap check_0828bd8d83dc_41 e :=
  gap_iff check_0828bd8d83dc_41 e
example : tests check_0828bd8d83dc_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十六条（节选）　行业主管部门应当加强本行业非道路移动机械排放备案登记、标志管理、进出场和燃油使用台账管理的监督检查。
加强工作
-/
def check_e5d34c41c2db_26 : Rule := ⟨"行业主管部门", .strengthen, "本行业非道路移动机械排放备案登记、标志管理、进出场和燃油使用台账管理的监督检查"⟩
theorem rule_e5d34c41c2db_26 (e : Evidence) :
    review check_e5d34c41c2db_26 e = .missing ↔ gap check_e5d34c41c2db_26 e :=
  gap_iff check_e5d34c41c2db_26 e
example : tests check_e5d34c41c2db_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位应当加强对女干部的培养。
加强工作
-/
def check_02a158a1f9fd_9 : Rule := ⟨"国家机关、社会团体、企业事业单位", .strengthen, "对女干部的培养"⟩
theorem rule_02a158a1f9fd_9 (e : Evidence) :
    review check_02a158a1f9fd_9 e = .missing ↔ gap check_02a158a1f9fd_9 e :=
  gap_iff check_02a158a1f9fd_9 e
example : tests check_02a158a1f9fd_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三条（节选）　市和区(市)县人民政府应当实施积极的就业政策，
实施事项
-/
def check_b038cac912cf_3 : Rule := ⟨"市和区(市)县人民政府", .implement, "积极的就业政策"⟩
theorem rule_b038cac912cf_3 (e : Evidence) :
    review check_b038cac912cf_3 e = .missing ↔ gap check_b038cac912cf_3 e :=
  gap_iff check_b038cac912cf_3 e
example : tests check_b038cac912cf_3 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十九条（节选）　市和区(市)县人民政府应当开展人力资源市场监测，
开展活动
-/
def check_b038cac912cf_39 : Rule := ⟨"市和区(市)县人民政府", .conduct, "人力资源市场监测"⟩
theorem rule_b038cac912cf_39 (e : Evidence) :
    review check_b038cac912cf_39 e = .missing ↔ gap check_b038cac912cf_39 e :=
  gap_iff check_b038cac912cf_39 e
example : tests check_b038cac912cf_39 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第二十一条（节选）　市房屋使用安全管理部门应当加强房屋安全鉴定、白蚁防治的统一管理，
加强工作
-/
def check_fdf4e9e1e583_21 : Rule := ⟨"市房屋使用安全管理部门", .strengthen, "房屋安全鉴定、白蚁防治的统一管理"⟩
theorem rule_fdf4e9e1e583_21 (e : Evidence) :
    review check_fdf4e9e1e583_21 e = .missing ↔ gap check_fdf4e9e1e583_21 e :=
  gap_iff check_fdf4e9e1e583_21 e
example : tests check_fdf4e9e1e583_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第五条（节选）　市和区（市）县人民政府应当加强对数据工作的领导，
加强工作
-/
def check_d102e837a934_5 : Rule := ⟨"市和区（市）县人民政府", .strengthen, "对数据工作的领导"⟩
theorem rule_d102e837a934_5 (e : Evidence) :
    review check_d102e837a934_5 e = .missing ↔ gap check_d102e837a934_5 e :=
  gap_iff check_d102e837a934_5 e
example : tests check_d102e837a934_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第四条（节选）　市和县（市、区）人民政府应当加强对智慧蓉城工作的领导，
加强工作
-/
def check_ebf144c54044_4 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对智慧蓉城工作的领导"⟩
theorem rule_ebf144c54044_4 (e : Evidence) :
    review check_ebf144c54044_4 e = .missing ↔ gap check_ebf144c54044_4 e :=
  gap_iff check_ebf144c54044_4 e
example : tests check_ebf144c54044_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第八条（节选）　市和县（市、区）人民政府及有关部门应当加强智慧蓉城项目的全生命周期管理，
加强工作
-/
def check_ebf144c54044_8 : Rule := ⟨"市和县（市、区）人民政府及有关部门", .strengthen, "智慧蓉城项目的全生命周期管理"⟩
theorem rule_ebf144c54044_8 (e : Evidence) :
    review check_ebf144c54044_8 e = .missing ↔ gap check_ebf144c54044_8 e :=
  gap_iff check_ebf144c54044_8 e
example : tests check_ebf144c54044_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第四十二条（节选）　教育行政主管部门应当加强学校未成年人安全保护工作的检查监督，
加强工作
-/
def check_999769ae7558_42 : Rule := ⟨"教育行政主管部门", .strengthen, "学校未成年人安全保护工作的检查监督"⟩
theorem rule_999769ae7558_42 (e : Evidence) :
    review check_999769ae7558_42 e = .missing ↔ gap check_999769ae7558_42 e :=
  gap_iff check_999769ae7558_42 e
example : tests check_999769ae7558_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第四十九条（节选）　消防部门应当加强对学校场所的消防安全检查，
加强工作
-/
def check_999769ae7558_49 : Rule := ⟨"消防部门", .strengthen, "对学校场所的消防安全检查"⟩
theorem rule_999769ae7558_49 (e : Evidence) :
    review check_999769ae7558_49 e = .missing ↔ gap check_999769ae7558_49 e :=
  gap_iff check_999769ae7558_49 e
example : tests check_999769ae7558_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十二条（节选）　市和县（市、区）人民政府住建主管部门应当加强对建设工程消防设计审查验收技术服务活动的监督管理，
加强工作
-/
def check_1fe73089caaf_12 : Rule := ⟨"市和县（市、区）人民政府住建主管部门", .strengthen, "对建设工程消防设计审查验收技术服务活动的监督管理"⟩
theorem rule_1fe73089caaf_12 (e : Evidence) :
    review check_1fe73089caaf_12 e = .missing ↔ gap check_1fe73089caaf_12 e :=
  gap_iff check_1fe73089caaf_12 e
example : tests check_1fe73089caaf_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二十九条（节选）　市和县（市、区）人民政府应当加强消防救援装备建设，
加强工作
-/
def check_1fe73089caaf_29 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "消防救援装备建设"⟩
theorem rule_1fe73089caaf_29 (e : Evidence) :
    review check_1fe73089caaf_29 e = .missing ↔ gap check_1fe73089caaf_29 e :=
  gap_iff check_1fe73089caaf_29 e
example : tests check_1fe73089caaf_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第八十六条（节选）　区（市）县住建主管部门应当开展辖区内物业管理服务信用信息的采集、评价等工作，
开展活动
-/
def check_82d30cd49249_86 : Rule := ⟨"区（市）县住建主管部门", .conduct, "辖区内物业管理服务信用信息的采集、评价等工作"⟩
theorem rule_82d30cd49249_86 (e : Evidence) :
    review check_82d30cd49249_86 e = .missing ↔ gap check_82d30cd49249_86 e :=
  gap_iff check_82d30cd49249_86 e
example : tests check_82d30cd49249_86 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第九十七条（节选）　监察机关应当加强对居（村）民委员会、物业管理委员会中履行职责的公职人员的监察。
加强工作
-/
def check_82d30cd49249_97 : Rule := ⟨"监察机关", .strengthen, "对居（村）民委员会、物业管理委员会中履行职责的公职人员的监察"⟩
theorem rule_82d30cd49249_97 (e : Evidence) :
    review check_82d30cd49249_97 e = .missing ↔ gap check_82d30cd49249_97 e :=
  gap_iff check_82d30cd49249_97 e
example : tests check_82d30cd49249_97 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十五条（节选）　市和区（市）县人民政府应当加强社区公共文化服务体系建设，
加强工作
-/
def check_67152250d4cb_15 : Rule := ⟨"市和区（市）县人民政府", .strengthen, "社区公共文化服务体系建设"⟩
theorem rule_67152250d4cb_15 (e : Evidence) :
    review check_67152250d4cb_15 e = .missing ↔ gap check_67152250d4cb_15 e :=
  gap_iff check_67152250d4cb_15 e
example : tests check_67152250d4cb_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十二条（节选）　农耕文化旅游项目所在地的区（市）县人民政府应当开展特色农耕文化、节约用水、环境保护等宣传，
开展活动
-/
def check_54ccddac04ca_22 : Rule := ⟨"农耕文化旅游项目所在地的区（市）县人民政府", .conduct, "特色农耕文化、节约用水、环境保护等宣传"⟩
theorem rule_54ccddac04ca_22 (e : Evidence) :
    review check_54ccddac04ca_22 e = .missing ↔ gap check_54ccddac04ca_22 e :=
  gap_iff check_54ccddac04ca_22 e
example : tests check_54ccddac04ca_22 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第三十一条（节选）　市和区（市）县农业农村行政主管部门应当加强对饮用水水源保护区内种植业和畜禽养殖业的监督管理；
加强工作
-/
def check_316db6803b46_31 : Rule := ⟨"市和区（市）县农业农村行政主管部门", .strengthen, "对饮用水水源保护区内种植业和畜禽养殖业的监督管理"⟩
theorem rule_316db6803b46_31 (e : Evidence) :
    review check_316db6803b46_31 e = .missing ↔ gap check_316db6803b46_31 e :=
  gap_iff check_316db6803b46_31 e
example : tests check_316db6803b46_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第三十二条（节选）　市和区（市）县公园城市行政主管部门应当组织对饮用水水源保护区内的林业、花卉苗木等农药化肥施用情况进行监督管理；
组织活动
-/
def check_316db6803b46_32 : Rule := ⟨"市和区（市）县公园城市行政主管部门", .organize, "对饮用水水源保护区内的林业、花卉苗木等农药化肥施用情况进行监督管理"⟩
theorem rule_316db6803b46_32 (e : Evidence) :
    review check_316db6803b46_32 e = .missing ↔ gap check_316db6803b46_32 e :=
  gap_iff check_316db6803b46_32 e
example : tests check_316db6803b46_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
