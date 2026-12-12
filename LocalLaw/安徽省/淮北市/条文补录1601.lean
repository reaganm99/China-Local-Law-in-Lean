import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第八条（节选）　人力资源和社会保障部门应当完善企业用工供需对接平台，
健全或完善事项
-/
def check_10063d1d9c6d_8 : Rule := ⟨.improve, "人力资源和社会保障部门", "企业用工供需对接平台"⟩
theorem rule_10063d1d9c6d_8 (e : Evidence) :
    review check_10063d1d9c6d_8 e = .missing ↔ gap check_10063d1d9c6d_8 e :=
  gap_iff check_10063d1d9c6d_8 e
example : tests check_10063d1d9c6d_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十四条（节选）　市、县（区）人民政府应当完善工业项目筛选机制，
健全或完善事项
-/
def check_10063d1d9c6d_24 : Rule := ⟨.improve, "市、县（区）人民政府", "工业项目筛选机制"⟩
theorem rule_10063d1d9c6d_24 (e : Evidence) :
    review check_10063d1d9c6d_24 e = .missing ↔ gap check_10063d1d9c6d_24 e :=
  gap_iff check_10063d1d9c6d_24 e
example : tests check_10063d1d9c6d_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第二十九条（节选）　对配套设施不齐全、环境较差的老旧住宅小区，市、县（区）人民政府应当制定整治改造计划，
制定文件
-/
def check_edf1389b5a53_29 : Rule := ⟨.formulate, "对配套设施不齐全、环境较差的老旧住宅小区，市、县（区）人民政府", "整治改造计划"⟩
theorem rule_edf1389b5a53_29 (e : Evidence) :
    review check_edf1389b5a53_29 e = .missing ↔ gap check_edf1389b5a53_29 e :=
  gap_iff check_edf1389b5a53_29 e
example : tests check_edf1389b5a53_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第十三条（节选）　城市总体规划、镇总体规划确定的建设用地范围，应当编制控制性详细规划，
编制文件
-/
def check_8f1c9dab5d9a_13 : Rule := ⟨.compile, "城市总体规划、镇总体规划确定的建设用地范围，", "控制性详细规划"⟩
theorem rule_8f1c9dab5d9a_13 (e : Evidence) :
    review check_8f1c9dab5d9a_13 e = .missing ↔ gap check_8f1c9dab5d9a_13 e :=
  gap_iff check_8f1c9dab5d9a_13 e
example : tests check_8f1c9dab5d9a_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第十三条（节选）　因建设工程施工需要拆除、改动城镇排水设施的，建设单位应当制定拆除、改动方案，
制定文件
-/
def check_2a9b5e9f7e0f_13 : Rule := ⟨.formulate, "因建设工程施工需要拆除、改动城镇排水设施的，建设单位", "拆除、改动方案"⟩
theorem rule_2a9b5e9f7e0f_13 (e : Evidence) :
    review check_2a9b5e9f7e0f_13 e = .missing ↔ gap check_2a9b5e9f7e0f_13 e :=
  gap_iff check_2a9b5e9f7e0f_13 e
example : tests check_2a9b5e9f7e0f_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立健全购买居家养老服务制度，
建立与健全事项
-/
def check_3ac151d1dd43_24 : Rule := ⟨.both, "市、县（区）人民政府", "购买居家养老服务制度"⟩
theorem rule_3ac151d1dd43_24 (e : Evidence) :
    review check_3ac151d1dd43_24 e = .missing ↔ gap check_3ac151d1dd43_24 e :=
  gap_iff check_3ac151d1dd43_24 e
example : tests check_3ac151d1dd43_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第二十六条（节选）　市、县（区）人民政府应当将居家养老服务人才培养纳入人才培养规划，
纳入或列入事项
-/
def check_3ac151d1dd43_26 : Rule := ⟨.includeIn "人才培养规划", "市、县（区）人民政府", "居家养老服务人才培养"⟩
theorem rule_3ac151d1dd43_26 (e : Evidence) :
    review check_3ac151d1dd43_26 e = .missing ↔ gap check_3ac151d1dd43_26 e :=
  gap_iff check_3ac151d1dd43_26 e
example : tests check_3ac151d1dd43_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第六条（节选）　国家机关、群团组织、企事业单位和其他社会组织应当将文明行为规范纳入职业道德规范教育，
纳入或列入事项
-/
def check_b46706248e9c_6 : Rule := ⟨.includeIn "职业道德规范教育", "国家机关、群团组织、企事业单位和其他社会组织", "文明行为规范"⟩
theorem rule_b46706248e9c_6 (e : Evidence) :
    review check_b46706248e9c_6 e = .missing ↔ gap check_b46706248e9c_6 e :=
  gap_iff check_b46706248e9c_6 e
example : tests check_b46706248e9c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第十一条（节选）　市、县（区）人民政府应当健全文明行为表彰奖励制度，
健全或完善事项
-/
def check_b46706248e9c_11 : Rule := ⟨.improve, "市、县（区）人民政府", "文明行为表彰奖励制度"⟩
theorem rule_b46706248e9c_11 (e : Evidence) :
    review check_b46706248e9c_11 e = .missing ↔ gap check_b46706248e9c_11 e :=
  gap_iff check_b46706248e9c_11 e
example : tests check_b46706248e9c_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第十八条（节选）　市、县（区）教育行政部门和教育机构应当将文明行为教育纳入法治和德育教育，
纳入或列入事项
-/
def check_b46706248e9c_18 : Rule := ⟨.includeIn "法治和德育教育", "市、县（区）教育行政部门和教育机构", "文明行为教育"⟩
theorem rule_b46706248e9c_18 (e : Evidence) :
    review check_b46706248e9c_18 e = .missing ↔ gap check_b46706248e9c_18 e :=
  gap_iff check_b46706248e9c_18 e
example : tests check_b46706248e9c_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十四条（节选）　市、县（区）人民政府应当将文明行为促进工作经费纳入预算，
纳入或列入事项
-/
def check_b46706248e9c_24 : Rule := ⟨.includeIn "预算", "市、县（区）人民政府", "文明行为促进工作经费"⟩
theorem rule_b46706248e9c_24 (e : Evidence) :
    review check_b46706248e9c_24 e = .missing ↔ gap check_b46706248e9c_24 e :=
  gap_iff check_b46706248e9c_24 e
example : tests check_b46706248e9c_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十五条（节选）　市、县（区）人民政府应当建立文明行为促进工作考核评价制度，
建立或设立事项
-/
def check_b46706248e9c_25 : Rule := ⟨.establish, "市、县（区）人民政府", "文明行为促进工作考核评价制度"⟩
theorem rule_b46706248e9c_25 (e : Evidence) :
    review check_b46706248e9c_25 e = .missing ↔ gap check_b46706248e9c_25 e :=
  gap_iff check_b46706248e9c_25 e
example : tests check_b46706248e9c_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十七条（节选）　公安、民政、自然资源和规划、生态环境、住房和城乡建设、交通运输、文化旅游体育、卫生健康、市场监管、城市管理等部门，应当完善检查监督、投诉举报、教育指导、奖励惩戒等文明行为促进工作机制，
健全或完善事项
-/
def check_b46706248e9c_27 : Rule := ⟨.improve, "公安、民政、自然资源和规划、生态环境、住房和城乡建设、交通运输、文化旅游体育、卫生健康、市场监管、城市管理等部门，", "检查监督、投诉举报、教育指导、奖励惩戒等文明行为促进工作机制"⟩
theorem rule_b46706248e9c_27 (e : Evidence) :
    review check_b46706248e9c_27 e = .missing ↔ gap check_b46706248e9c_27 e :=
  gap_iff check_b46706248e9c_27 e
example : tests check_b46706248e9c_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内淮海战役红色资源保护工作，应当将淮海战役红色资源保护工作纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_d47625cdd606_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县（区）人民政府负责本行政区域内淮海战役红色资源保护工作，", "淮海战役红色资源保护工作"⟩
theorem rule_d47625cdd606_5 (e : Evidence) :
    review check_d47625cdd606_5 e = .missing ↔ gap check_d47625cdd606_5 e :=
  gap_iff check_d47625cdd606_5 e
example : tests check_d47625cdd606_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十条（节选）　市、县（区）红色资源保护和传承联席会议应当建立淮海战役红色资源名录制度，
建立或设立事项
-/
def check_d47625cdd606_10 : Rule := ⟨.establish, "市、县（区）红色资源保护和传承联席会议", "淮海战役红色资源名录制度"⟩
theorem rule_d47625cdd606_10 (e : Evidence) :
    review check_d47625cdd606_10 e = .missing ↔ gap check_d47625cdd606_10 e :=
  gap_iff check_d47625cdd606_10 e
example : tests check_d47625cdd606_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十二条（节选）　市人民政府文化旅游（文物）主管部门应当建立淮海战役红色资源名录数据库，
建立或设立事项
-/
def check_d47625cdd606_12 : Rule := ⟨.establish, "市人民政府文化旅游（文物）主管部门", "淮海战役红色资源名录数据库"⟩
theorem rule_d47625cdd606_12 (e : Evidence) :
    review check_d47625cdd606_12 e = .missing ↔ gap check_d47625cdd606_12 e :=
  gap_iff check_d47625cdd606_12 e
example : tests check_d47625cdd606_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文节选
第五条（节选）　国家机关、社会团体、企业事业单位和其他组织应当建立健全爱国卫生工作管理制度，
建立与健全事项
-/
def check_3c05686791a6_5 : Rule := ⟨.both, "国家机关、社会团体、企业事业单位和其他组织", "爱国卫生工作管理制度"⟩
theorem rule_3c05686791a6_5 (e : Evidence) :
    review check_3c05686791a6_5 e = .missing ↔ gap check_3c05686791a6_5 e :=
  gap_iff check_3c05686791a6_5 e
example : tests check_3c05686791a6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文节选
第十六条（节选）　爱卫会应当建立委员会会议、工作报告、重大事项协调、分级督查考核等制度，
建立或设立事项
-/
def check_3c05686791a6_16 : Rule := ⟨.establish, "爱卫会", "委员会会议、工作报告、重大事项协调、分级督查考核等制度"⟩
theorem rule_3c05686791a6_16 (e : Evidence) :
    review check_3c05686791a6_16 e = .missing ↔ gap check_3c05686791a6_16 e :=
  gap_iff check_3c05686791a6_16 e
example : tests check_3c05686791a6_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立稳定长效的知识产权发展投入保障机制，
建立或设立事项
-/
def check_d14acd4ec34f_24 : Rule := ⟨.establish, "市、县（区）人民政府", "稳定长效的知识产权发展投入保障机制"⟩
theorem rule_d14acd4ec34f_24 (e : Evidence) :
    review check_d14acd4ec34f_24 e = .missing ↔ gap check_d14acd4ec34f_24 e :=
  gap_iff check_d14acd4ec34f_24 e
example : tests check_d14acd4ec34f_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第二十六条（节选）　市、县（区）人民政府应当完善科研管理机制，
健全或完善事项
-/
def check_d14acd4ec34f_26 : Rule := ⟨.improve, "市、县（区）人民政府", "科研管理机制"⟩
theorem rule_d14acd4ec34f_26 (e : Evidence) :
    review check_d14acd4ec34f_26 e = .missing ↔ gap check_d14acd4ec34f_26 e :=
  gap_iff check_d14acd4ec34f_26 e
example : tests check_d14acd4ec34f_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第三十六条（节选）　林木、林地的经营管理单位和个人应当建立森林防火责任制，
建立或设立事项
-/
def check_846c0842bf23_36 : Rule := ⟨.establish, "林木、林地的经营管理单位和个人", "森林防火责任制"⟩
theorem rule_846c0842bf23_36 (e : Evidence) :
    review check_846c0842bf23_36 e = .missing ↔ gap check_846c0842bf23_36 e :=
  gap_iff check_846c0842bf23_36 e
example : tests check_846c0842bf23_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第五条（节选）　学校应当将非机动车的交通安全教育纳入法治宣传教育内容。
纳入或列入事项
-/
def check_b6fb4ffae0f5_5 : Rule := ⟨.includeIn "法治宣传教育内容", "学校", "非机动车的交通安全教育"⟩
theorem rule_b6fb4ffae0f5_5 (e : Evidence) :
    review check_b6fb4ffae0f5_5 e = .missing ↔ gap check_b6fb4ffae0f5_5 e :=
  gap_iff check_b6fb4ffae0f5_5 e
example : tests check_b6fb4ffae0f5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
