import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第四条（节选）　市、县（区）人民政府应当将住宅专项维修资金管理工作经费列入本级财政预算,加强对住宅专项维修资金的监督管理。
纳入或列入事项
-/
def check_28d1f0f418bf_4 : Rule := ⟨.includeIn "本级财政预算,加强对住宅专项维修资金的监督管理", "市、县（区）人民政府", "住宅专项维修资金管理工作经费"⟩
theorem rule_28d1f0f418bf_4 (e : Evidence) :
    review check_28d1f0f418bf_4 e = .missing ↔ gap check_28d1f0f418bf_4 e :=
  gap_iff check_28d1f0f418bf_4 e
example : tests check_28d1f0f418bf_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第三十四条（节选）　市、县（区）人民政府住房和城乡建设行政主管部门代为管理住宅专项维修资金的，应当建立维修资金公告制度，
建立或设立事项
-/
def check_28d1f0f418bf_34 : Rule := ⟨.establish, "市、县（区）人民政府住房和城乡建设行政主管部门代为管理住宅专项维修资金的，", "维修资金公告制度"⟩
theorem rule_28d1f0f418bf_34 (e : Evidence) :
    review check_28d1f0f418bf_34 e = .missing ↔ gap check_28d1f0f418bf_34 e :=
  gap_iff check_28d1f0f418bf_34 e
example : tests check_28d1f0f418bf_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第四条（节选）　市、县（区）人民政府应当将城市供水和节约用水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f00cbfab531b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市供水和节约用水事业"⟩
theorem rule_f00cbfab531b_4 (e : Evidence) :
    review check_f00cbfab531b_4 e = .missing ↔ gap check_f00cbfab531b_4 e :=
  gap_iff check_f00cbfab531b_4 e
example : tests check_f00cbfab531b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第四十条（节选）　市、县（区）人民政府应当制定重污染天气应急预案，
制定文件
-/
def check_e7df511470a1_40 : Rule := ⟨.formulate, "市、县（区）人民政府", "重污染天气应急预案"⟩
theorem rule_e7df511470a1_40 (e : Evidence) :
    review check_e7df511470a1_40 e = .missing ↔ gap check_e7df511470a1_40 e :=
  gap_iff check_e7df511470a1_40 e
example : tests check_e7df511470a1_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当建立硒资源保护体系，
建立或设立事项
-/
def check_ae9c86965c4f_7 : Rule := ⟨.establish, "市、县（区）人民政府及其有关部门", "硒资源保护体系"⟩
theorem rule_ae9c86965c4f_7 (e : Evidence) :
    review check_ae9c86965c4f_7 e = .missing ↔ gap check_ae9c86965c4f_7 e :=
  gap_iff check_ae9c86965c4f_7 e
example : tests check_ae9c86965c4f_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_4a9ba984cbda_4 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_4a9ba984cbda_4 (e : Evidence) :
    review check_4a9ba984cbda_4 e = .missing ↔ gap check_4a9ba984cbda_4 e :=
  gap_iff check_4a9ba984cbda_4 e
example : tests check_4a9ba984cbda_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第二十五条（节选）　行政审批服务管理、供气、供水、供电、供热以及金融、邮政、通信、医院、交通、宾馆、商业零售等提供公共服务的行业，应当制定优质服务标准和行业规范，
制定文件
-/
def check_4a9ba984cbda_25 : Rule := ⟨.formulate, "行政审批服务管理、供气、供水、供电、供热以及金融、邮政、通信、医院、交通、宾馆、商业零售等提供公共服务的行业，", "优质服务标准和行业规范"⟩
theorem rule_4a9ba984cbda_25 (e : Evidence) :
    review check_4a9ba984cbda_25 e = .missing ↔ gap check_4a9ba984cbda_25 e :=
  gap_iff check_4a9ba984cbda_25 e
example : tests check_4a9ba984cbda_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立文明行为表扬和奖励制度，
建立或设立事项
-/
def check_4a9ba984cbda_28 : Rule := ⟨.establish, "市、县（区）人民政府", "文明行为表扬和奖励制度"⟩
theorem rule_4a9ba984cbda_28 (e : Evidence) :
    review check_4a9ba984cbda_28 e = .missing ↔ gap check_4a9ba984cbda_28 e :=
  gap_iff check_4a9ba984cbda_28 e
example : tests check_4a9ba984cbda_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第三条（节选）　市、县（区）人民政府应当把爱国卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3ae52e018cc5_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "爱国卫生工作"⟩
theorem rule_3ae52e018cc5_3 (e : Evidence) :
    review check_3ae52e018cc5_3 e = .missing ↔ gap check_3ae52e018cc5_3 e :=
  gap_iff check_3ae52e018cc5_3 e
example : tests check_3ae52e018cc5_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第十九条（节选）　国家机关、社会团体、企业事业单位以及其他组织应当建立病媒生物预防和控制制度，
建立或设立事项
-/
def check_3ae52e018cc5_19 : Rule := ⟨.establish, "国家机关、社会团体、企业事业单位以及其他组织", "病媒生物预防和控制制度"⟩
theorem rule_3ae52e018cc5_19 (e : Evidence) :
    review check_3ae52e018cc5_19 e = .missing ↔ gap check_3ae52e018cc5_19 e :=
  gap_iff check_3ae52e018cc5_19 e
example : tests check_3ae52e018cc5_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十九条（节选）　市、县（区）人民政府应当将爱国卫生工作管理信息纳入数字化城市管理信息系统，
纳入或列入事项
-/
def check_3ae52e018cc5_29 : Rule := ⟨.includeIn "数字化城市管理信息系统", "市、县（区）人民政府", "爱国卫生工作管理信息"⟩
theorem rule_3ae52e018cc5_29 (e : Evidence) :
    review check_3ae52e018cc5_29 e = .missing ↔ gap check_3ae52e018cc5_29 e :=
  gap_iff check_3ae52e018cc5_29 e
example : tests check_3ae52e018cc5_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第四条（节选）　市、县（区）人民政府应当将物业管理纳入基层治理体系和现代服务业发展规划，
纳入或列入事项
-/
def check_464a96bedbd1_4 : Rule := ⟨.includeIn "基层治理体系和现代服务业发展规划", "市、县（区）人民政府", "物业管理"⟩
theorem rule_464a96bedbd1_4 (e : Evidence) :
    review check_464a96bedbd1_4 e = .missing ↔ gap check_464a96bedbd1_4 e :=
  gap_iff check_464a96bedbd1_4 e
example : tests check_464a96bedbd1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第七条（节选）　教育行政部门、学校应当将电动自行车道路交通安全和消防安全教育纳入学校教育内容。
纳入或列入事项
-/
def check_6d4f4192b9b5_7 : Rule := ⟨.includeIn "学校教育内容", "教育行政部门、学校", "电动自行车道路交通安全和消防安全教育"⟩
theorem rule_6d4f4192b9b5_7 (e : Evidence) :
    review check_6d4f4192b9b5_7 e = .missing ↔ gap check_6d4f4192b9b5_7 e :=
  gap_iff check_6d4f4192b9b5_7 e
example : tests check_6d4f4192b9b5_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第十二条（节选）　电动自行车维修者应当建立维修台账，
建立或设立事项
-/
def check_6d4f4192b9b5_12 : Rule := ⟨.establish, "电动自行车维修者", "维修台账"⟩
theorem rule_6d4f4192b9b5_12 (e : Evidence) :
    review check_6d4f4192b9b5_12 e = .missing ↔ gap check_6d4f4192b9b5_12 e :=
  gap_iff check_6d4f4192b9b5_12 e
example : tests check_6d4f4192b9b5_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第三条（节选）　市、县（区）人民政府应当将电梯应急救援纳入本级突发事件应急救援体系，
纳入或列入事项
-/
def check_5b0652b90ba5_3 : Rule := ⟨.includeIn "本级突发事件应急救援体系", "市、县（区）人民政府", "电梯应急救援"⟩
theorem rule_5b0652b90ba5_3 (e : Evidence) :
    review check_5b0652b90ba5_3 e = .missing ↔ gap check_5b0652b90ba5_3 e :=
  gap_iff check_5b0652b90ba5_3 e
example : tests check_5b0652b90ba5_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第九条（节选）　市、县（区）人民政府文化和旅游行政主管部门应当建立红色文化资源保护信息管理数据库。
建立或设立事项
-/
def check_c71f2b232db9_9 : Rule := ⟨.establish, "市、县（区）人民政府文化和旅游行政主管部门", "红色文化资源保护信息管理数据库"⟩
theorem rule_c71f2b232db9_9 (e : Evidence) :
    review check_c71f2b232db9_9 e = .missing ↔ gap check_c71f2b232db9_9 e :=
  gap_iff check_c71f2b232db9_9 e
example : tests check_c71f2b232db9_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二十四条（节选）　教育行政主管部门、各级各类学校应当将红色文化资源纳入教育教学内容，
纳入或列入事项
-/
def check_c71f2b232db9_24 : Rule := ⟨.includeIn "教育教学内容", "教育行政主管部门、各级各类学校", "红色文化资源"⟩
theorem rule_c71f2b232db9_24 (e : Evidence) :
    review check_c71f2b232db9_24 e = .missing ↔ gap check_c71f2b232db9_24 e :=
  gap_iff check_c71f2b232db9_24 e
example : tests check_c71f2b232db9_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第三十二条（节选）　市、县（区）人民政府应当制定完善应对自然灾害、恶劣气象条件以及其他影响道路交通安全突发事件的应急预案。
制定文件
-/
def check_aaa2613985c0_32 : Rule := ⟨.formulate, "市、县（区）人民政府", "完善应对自然灾害、恶劣气象条件以及其他影响道路交通安全突发事件的应急预案"⟩
theorem rule_aaa2613985c0_32 (e : Evidence) :
    review check_aaa2613985c0_32 e = .missing ↔ gap check_aaa2613985c0_32 e :=
  gap_iff check_aaa2613985c0_32 e
example : tests check_aaa2613985c0_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第十一条（节选）　穿越森林、草原、林地及其边缘的公路、铁路、输电、通讯、油气输送、新能源发电等防火责任单位，应当制定用火防火安全管理制度，
制定文件
-/
def check_f817f495db3f_11 : Rule := ⟨.formulate, "穿越森林、草原、林地及其边缘的公路、铁路、输电、通讯、油气输送、新能源发电等防火责任单位，", "用火防火安全管理制度"⟩
theorem rule_f817f495db3f_11 (e : Evidence) :
    review check_f817f495db3f_11 e = .missing ↔ gap check_f817f495db3f_11 e :=
  gap_iff check_f817f495db3f_11 e
example : tests check_f817f495db3f_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第十四条（节选）　市、县（区）人民政府应当建立野外用火违法行为举报奖励制度。
建立或设立事项
-/
def check_f817f495db3f_14 : Rule := ⟨.establish, "市、县（区）人民政府", "野外用火违法行为举报奖励制度"⟩
theorem rule_f817f495db3f_14 (e : Evidence) :
    review check_f817f495db3f_14 e = .missing ↔ gap check_f817f495db3f_14 e :=
  gap_iff check_f817f495db3f_14 e
example : tests check_f817f495db3f_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第三条（节选）　市、县（区）人民政府应当将集中供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_574e8e95fe28_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "集中供热事业"⟩
theorem rule_574e8e95fe28_3 (e : Evidence) :
    review check_574e8e95fe28_3 e = .missing ↔ gap check_574e8e95fe28_3 e :=
  gap_iff check_574e8e95fe28_3 e
example : tests check_574e8e95fe28_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第三十一条（节选）　供热行政主管部门应当建立健全供热监督管理制度，
建立与健全事项
-/
def check_574e8e95fe28_31 : Rule := ⟨.both, "供热行政主管部门", "供热监督管理制度"⟩
theorem rule_574e8e95fe28_31 (e : Evidence) :
    review check_574e8e95fe28_31 e = .missing ↔ gap check_574e8e95fe28_31 e :=
  gap_iff check_574e8e95fe28_31 e
example : tests check_574e8e95fe28_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第八条（节选）　市、县（区）人民政府应当建立本级非物质文化遗产代表性项目名录，
建立或设立事项
-/
def check_3fc70492ab2d_8 : Rule := ⟨.establish, "市、县（区）人民政府", "本级非物质文化遗产代表性项目名录"⟩
theorem rule_3fc70492ab2d_8 (e : Evidence) :
    review check_3fc70492ab2d_8 e = .missing ↔ gap check_3fc70492ab2d_8 e :=
  gap_iff check_3fc70492ab2d_8 e
example : tests check_3fc70492ab2d_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十三条（节选）　市、县（区）人民政府文化和旅游主管部门应当建立非物质文化遗产档案库及相关数据库，
建立或设立事项
-/
def check_3fc70492ab2d_13 : Rule := ⟨.establish, "市、县（区）人民政府文化和旅游主管部门", "非物质文化遗产档案库及相关数据库"⟩
theorem rule_3fc70492ab2d_13 (e : Evidence) :
    review check_3fc70492ab2d_13 e = .missing ↔ gap check_3fc70492ab2d_13 e :=
  gap_iff check_3fc70492ab2d_13 e
example : tests check_3fc70492ab2d_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第二十三条（节选）　市、县（区）人民政府文化和旅游主管部门应当建立非物质文化遗产评估和代表性传承人退出机制，
建立或设立事项
-/
def check_3fc70492ab2d_23 : Rule := ⟨.establish, "市、县（区）人民政府文化和旅游主管部门", "非物质文化遗产评估和代表性传承人退出机制"⟩
theorem rule_3fc70492ab2d_23 (e : Evidence) :
    review check_3fc70492ab2d_23 e = .missing ↔ gap check_3fc70492ab2d_23 e :=
  gap_iff check_3fc70492ab2d_23 e
example : tests check_3fc70492ab2d_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
