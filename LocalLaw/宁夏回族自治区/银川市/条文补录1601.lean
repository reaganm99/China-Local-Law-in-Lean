import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第四条（节选）　市、县（市）区人民政府应当将全民健身事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_4e84499d2e10_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市）区人民政府", "全民健身事业"⟩
theorem rule_4e84499d2e10_4 (e : Evidence) :
    review check_4e84499d2e10_4 e = .missing ↔ gap check_4e84499d2e10_4 e :=
  gap_iff check_4e84499d2e10_4 e
example : tests check_4e84499d2e10_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第五条（节选）　街道办事处、乡镇人民政府应当将全民健身工作纳入基层公共服务体系，
纳入或列入事项
-/
def check_4e84499d2e10_5 : Rule := ⟨.includeIn "基层公共服务体系", "街道办事处、乡镇人民政府", "全民健身工作"⟩
theorem rule_4e84499d2e10_5 (e : Evidence) :
    review check_4e84499d2e10_5 e = .missing ↔ gap check_4e84499d2e10_5 e :=
  gap_iff check_4e84499d2e10_5 e
example : tests check_4e84499d2e10_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第五条（节选）　市、县（区、市）人民政府应当将公共消火栓的建设、维护费用列入本级财政预算。
纳入或列入事项
-/
def check_4396f13557cf_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区、市）人民政府", "公共消火栓的建设、维护费用"⟩
theorem rule_4396f13557cf_5 (e : Evidence) :
    review check_4396f13557cf_5 e = .missing ↔ gap check_4396f13557cf_5 e :=
  gap_iff check_4396f13557cf_5 e
example : tests check_4396f13557cf_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十四条（节选）　县（市）区人民政府综合执法部门应当建立养犬人违法养犬行为记录档案，
建立或设立事项
-/
def check_16373920787c_24 : Rule := ⟨.establish, "县（市）区人民政府综合执法部门", "养犬人违法养犬行为记录档案"⟩
theorem rule_16373920787c_24 (e : Evidence) :
    review check_16373920787c_24 e = .missing ↔ gap check_16373920787c_24 e :=
  gap_iff check_16373920787c_24 e
example : tests check_16373920787c_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十六条（节选）　犬只留检（收容）所应当建立犬只领养制度，
建立或设立事项
-/
def check_16373920787c_26 : Rule := ⟨.establish, "犬只留检（收容）所", "犬只领养制度"⟩
theorem rule_16373920787c_26 (e : Evidence) :
    review check_16373920787c_26 e = .missing ↔ gap check_16373920787c_26 e :=
  gap_iff check_16373920787c_26 e
example : tests check_16373920787c_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第四条（节选）　市、县（市）人民政府应当将地下管线的测绘、普查及信息管理系统建设经费纳入财政预算。
纳入或列入事项
-/
def check_42b2fb308f78_4 : Rule := ⟨.includeIn "财政预算", "市、县（市）人民政府", "地下管线的测绘、普查及信息管理系统建设经费"⟩
theorem rule_42b2fb308f78_4 (e : Evidence) :
    review check_42b2fb308f78_4 e = .missing ↔ gap check_42b2fb308f78_4 e :=
  gap_iff check_42b2fb308f78_4 e
example : tests check_42b2fb308f78_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第六条（节选）　市、县（市）人民政府应当设立城乡规划建设专家委员会。
建立或设立事项
-/
def check_1b8f1ea5abd0_6 : Rule := ⟨.establish, "市、县（市）人民政府", "城乡规划建设专家委员会"⟩
theorem rule_1b8f1ea5abd0_6 (e : Evidence) :
    review check_1b8f1ea5abd0_6 e = .missing ↔ gap check_1b8f1ea5abd0_6 e :=
  gap_iff check_1b8f1ea5abd0_6 e
example : tests check_1b8f1ea5abd0_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第八条（节选）　市、县（市）人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_1b8f1ea5abd0_8 : Rule := ⟨.includeIn "本级财政预算", "市、县（市）人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_1b8f1ea5abd0_8 (e : Evidence) :
    review check_1b8f1ea5abd0_8 e = .missing ↔ gap check_1b8f1ea5abd0_8 e :=
  gap_iff check_1b8f1ea5abd0_8 e
example : tests check_1b8f1ea5abd0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第五条（节选）　市、县（市）人民政府应当将发展城市供水节水事业纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_148f56f02fb0_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市）人民政府", "发展城市供水节水事业"⟩
theorem rule_148f56f02fb0_5 (e : Evidence) :
    review check_148f56f02fb0_5 e = .missing ↔ gap check_148f56f02fb0_5 e :=
  gap_iff check_148f56f02fb0_5 e
example : tests check_148f56f02fb0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第二十条（节选）　交通运输主管部门应当建立投诉受理制度，
建立或设立事项
-/
def check_c8cff48f3701_20 : Rule := ⟨.establish, "交通运输主管部门", "投诉受理制度"⟩
theorem rule_c8cff48f3701_20 (e : Evidence) :
    review check_c8cff48f3701_20 e = .missing ↔ gap check_c8cff48f3701_20 e :=
  gap_iff check_c8cff48f3701_20 e
example : tests check_c8cff48f3701_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第十三条（节选）　学生校外就餐休息场所应当制定食品安全和卫生管理制度，
制定文件
-/
def check_d3559e3e08d8_13 : Rule := ⟨.formulate, "学生校外就餐休息场所", "食品安全和卫生管理制度"⟩
theorem rule_d3559e3e08d8_13 (e : Evidence) :
    review check_d3559e3e08d8_13 e = .missing ↔ gap check_d3559e3e08d8_13 e :=
  gap_iff check_d3559e3e08d8_13 e
example : tests check_d3559e3e08d8_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当制定生产、销售、使用建筑垃圾综合利用产品的优惠政策。
制定文件
-/
def check_254ddd4837d0_25 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "生产、销售、使用建筑垃圾综合利用产品的优惠政策"⟩
theorem rule_254ddd4837d0_25 (e : Evidence) :
    review check_254ddd4837d0_25 e = .missing ↔ gap check_254ddd4837d0_25 e :=
  gap_iff check_254ddd4837d0_25 e
example : tests check_254ddd4837d0_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第四条（节选）　市、县（市、区）人民政府应当将志愿服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ce6b0e3ee5d8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "志愿服务事业"⟩
theorem rule_ce6b0e3ee5d8_4 (e : Evidence) :
    review check_ce6b0e3ee5d8_4 e = .missing ↔ gap check_ce6b0e3ee5d8_4 e :=
  gap_iff check_ce6b0e3ee5d8_4 e
example : tests check_ce6b0e3ee5d8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第七条（节选）　市、县（市、区）人民政府应当将志愿服务纳入突发事件应急管理体系，
纳入或列入事项
-/
def check_ce6b0e3ee5d8_7 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、县（市、区）人民政府", "志愿服务"⟩
theorem rule_ce6b0e3ee5d8_7 (e : Evidence) :
    review check_ce6b0e3ee5d8_7 e = .missing ↔ gap check_ce6b0e3ee5d8_7 e :=
  gap_iff check_ce6b0e3ee5d8_7 e
example : tests check_ce6b0e3ee5d8_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第三十二条（节选）　市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门应当建立日常巡查制度，
建立或设立事项
-/
def check_eb1a1ed4a351_32 : Rule := ⟨.establish, "市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门", "日常巡查制度"⟩
theorem rule_eb1a1ed4a351_32 (e : Evidence) :
    review check_eb1a1ed4a351_32 e = .missing ↔ gap check_eb1a1ed4a351_32 e :=
  gap_iff check_eb1a1ed4a351_32 e
example : tests check_eb1a1ed4a351_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第十九条（节选）　房地产经纪机构应当建立业务记录，
建立或设立事项
-/
def check_8ceb8cde86d1_19 : Rule := ⟨.establish, "房地产经纪机构", "业务记录"⟩
theorem rule_8ceb8cde86d1_19 (e : Evidence) :
    review check_8ceb8cde86d1_19 e = .missing ↔ gap check_8ceb8cde86d1_19 e :=
  gap_iff check_8ceb8cde86d1_19 e
example : tests check_8ceb8cde86d1_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十七条（节选）　国家机关、企业事业单位、社会组织应当将文明行为规范纳入入职培训、岗位培训内容。
纳入或列入事项
-/
def check_c8cd96b0ebe2_27 : Rule := ⟨.includeIn "入职培训、岗位培训内容", "国家机关、企业事业单位、社会组织", "文明行为规范"⟩
theorem rule_c8cd96b0ebe2_27 (e : Evidence) :
    review check_c8cd96b0ebe2_27 e = .missing ↔ gap check_c8cd96b0ebe2_27 e :=
  gap_iff check_c8cd96b0ebe2_27 e
example : tests check_c8cd96b0ebe2_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十八条（节选）　行政审批服务、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆等窗口服务行业应当制定服务标准和行业规范，
制定文件
-/
def check_c8cd96b0ebe2_28 : Rule := ⟨.formulate, "行政审批服务、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆等窗口服务行业", "服务标准和行业规范"⟩
theorem rule_c8cd96b0ebe2_28 (e : Evidence) :
    review check_c8cd96b0ebe2_28 e = .missing ↔ gap check_c8cd96b0ebe2_28 e :=
  gap_iff check_c8cd96b0ebe2_28 e
example : tests check_c8cd96b0ebe2_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三十条（节选）　市、县（市）区人民政府及精神文明建设工作机构应当建立文明行为促进目标责任制和考评制度，
建立或设立事项
-/
def check_c8cd96b0ebe2_30 : Rule := ⟨.establish, "市、县（市）区人民政府及精神文明建设工作机构", "文明行为促进目标责任制和考评制度"⟩
theorem rule_c8cd96b0ebe2_30 (e : Evidence) :
    review check_c8cd96b0ebe2_30 e = .missing ↔ gap check_c8cd96b0ebe2_30 e :=
  gap_iff check_c8cd96b0ebe2_30 e
example : tests check_c8cd96b0ebe2_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第五条（节选）　市、县（市）区人民政府应当将旅游业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1f28022bcdd8_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "旅游业发展"⟩
theorem rule_1f28022bcdd8_5 (e : Evidence) :
    review check_1f28022bcdd8_5 e = .missing ↔ gap check_1f28022bcdd8_5 e :=
  gap_iff check_1f28022bcdd8_5 e
example : tests check_1f28022bcdd8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第十五条（节选）　市、县（市）区人民政府应当建立奖励制度。
建立或设立事项
-/
def check_1f28022bcdd8_15 : Rule := ⟨.establish, "市、县（市）区人民政府", "奖励制度"⟩
theorem rule_1f28022bcdd8_15 (e : Evidence) :
    review check_1f28022bcdd8_15 e = .missing ↔ gap check_1f28022bcdd8_15 e :=
  gap_iff check_1f28022bcdd8_15 e
example : tests check_1f28022bcdd8_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第五条（节选）　市、县（市）区人民政府应当将智慧城市建设及其管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_92b08fe211a7_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "智慧城市建设及其管理"⟩
theorem rule_92b08fe211a7_5 (e : Evidence) :
    review check_92b08fe211a7_5 e = .missing ↔ gap check_92b08fe211a7_5 e :=
  gap_iff check_92b08fe211a7_5 e
example : tests check_92b08fe211a7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第三条（节选）　市、县（市）人民政府应当将机动车排气污染防治纳入生态环境保护规划和综合交通规划，
纳入或列入事项
-/
def check_ea280a278b33_3 : Rule := ⟨.includeIn "生态环境保护规划和综合交通规划", "市、县（市）人民政府", "机动车排气污染防治"⟩
theorem rule_ea280a278b33_3 (e : Evidence) :
    review check_ea280a278b33_3 e = .missing ↔ gap check_ea280a278b33_3 e :=
  gap_iff check_ea280a278b33_3 e
example : tests check_ea280a278b33_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十一条（节选）　新建、改建、扩建的建设项目，应当制定节水措施方案，
制定文件
-/
def check_7a952116babf_31 : Rule := ⟨.formulate, "新建、改建、扩建的建设项目，", "节水措施方案"⟩
theorem rule_7a952116babf_31 (e : Evidence) :
    review check_7a952116babf_31 e = .missing ↔ gap check_7a952116babf_31 e :=
  gap_iff check_7a952116babf_31 e
example : tests check_7a952116babf_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第四条（节选）　市、县（市）区人民政府应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3d73bede9706_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "海绵城市建设"⟩
theorem rule_3d73bede9706_4 (e : Evidence) :
    review check_3d73bede9706_4 e = .missing ↔ gap check_3d73bede9706_4 e :=
  gap_iff check_3d73bede9706_4 e
example : tests check_3d73bede9706_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第四十四条（节选）　市、县（市）区人民政府燃气管理部门应当建立健全燃气经营企业信用评价体系，
建立与健全事项
-/
def check_874ad26f884a_44 : Rule := ⟨.both, "市、县（市）区人民政府燃气管理部门", "燃气经营企业信用评价体系"⟩
theorem rule_874ad26f884a_44 (e : Evidence) :
    review check_874ad26f884a_44 e = .missing ↔ gap check_874ad26f884a_44 e :=
  gap_iff check_874ad26f884a_44 e
example : tests check_874ad26f884a_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第六条（节选）　市、县（市、区）人民政府应当把生活垃圾分类管理工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_2ca310dfe2c6_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_2ca310dfe2c6_6 (e : Evidence) :
    review check_2ca310dfe2c6_6 e = .missing ↔ gap check_2ca310dfe2c6_6 e :=
  gap_iff check_2ca310dfe2c6_6 e
example : tests check_2ca310dfe2c6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第四十二条（节选）　市、县（市、区）生活垃圾主管部门应当建立和完善生活垃圾分类监督检查制度，
建立与健全事项
-/
def check_2ca310dfe2c6_42 : Rule := ⟨.both, "市、县（市、区）生活垃圾主管部门", "生活垃圾分类监督检查制度"⟩
theorem rule_2ca310dfe2c6_42 (e : Evidence) :
    review check_2ca310dfe2c6_42 e = .missing ↔ gap check_2ca310dfe2c6_42 e :=
  gap_iff check_2ca310dfe2c6_42 e
example : tests check_2ca310dfe2c6_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第四条（节选）　各级行政执法主体应当制定行政执法责任制实施方案，
制定文件
-/
def check_2ce60144cea6_4 : Rule := ⟨.formulate, "各级行政执法主体", "行政执法责任制实施方案"⟩
theorem rule_2ce60144cea6_4 (e : Evidence) :
    review check_2ce60144cea6_4 e = .missing ↔ gap check_2ce60144cea6_4 e :=
  gap_iff check_2ce60144cea6_4 e
example : tests check_2ce60144cea6_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第六条（节选）　行政执法主体应当建立法律、法规的学习宣传制度，
建立或设立事项
-/
def check_2ce60144cea6_6 : Rule := ⟨.establish, "行政执法主体", "法律、法规的学习宣传制度"⟩
theorem rule_2ce60144cea6_6 (e : Evidence) :
    review check_2ce60144cea6_6 e = .missing ↔ gap check_2ce60144cea6_6 e :=
  gap_iff check_2ce60144cea6_6 e
example : tests check_2ce60144cea6_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第九条（节选）　行政执法主体应当建立举报、控告制度，
建立或设立事项
-/
def check_2ce60144cea6_9 : Rule := ⟨.establish, "行政执法主体", "举报、控告制度"⟩
theorem rule_2ce60144cea6_9 (e : Evidence) :
    review check_2ce60144cea6_9 e = .missing ↔ gap check_2ce60144cea6_9 e :=
  gap_iff check_2ce60144cea6_9 e
example : tests check_2ce60144cea6_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十条（节选）　行政执法主体应当建立行政执法过错责任追究制度，
建立或设立事项
-/
def check_2ce60144cea6_10 : Rule := ⟨.establish, "行政执法主体", "行政执法过错责任追究制度"⟩
theorem rule_2ce60144cea6_10 (e : Evidence) :
    review check_2ce60144cea6_10 e = .missing ↔ gap check_2ce60144cea6_10 e :=
  gap_iff check_2ce60144cea6_10 e
example : tests check_2ce60144cea6_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十一条（节选）　行政执法主体应当建立行政执法情况报告制度，
建立或设立事项
-/
def check_2ce60144cea6_11 : Rule := ⟨.establish, "行政执法主体", "行政执法情况报告制度"⟩
theorem rule_2ce60144cea6_11 (e : Evidence) :
    review check_2ce60144cea6_11 e = .missing ↔ gap check_2ce60144cea6_11 e :=
  gap_iff check_2ce60144cea6_11 e
example : tests check_2ce60144cea6_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十二条（节选）　行政执法主体应当建立行政执法考核评议制度。
建立或设立事项
-/
def check_2ce60144cea6_12 : Rule := ⟨.establish, "行政执法主体", "行政执法考核评议制度"⟩
theorem rule_2ce60144cea6_12 (e : Evidence) :
    review check_2ce60144cea6_12 e = .missing ↔ gap check_2ce60144cea6_12 e :=
  gap_iff check_2ce60144cea6_12 e
example : tests check_2ce60144cea6_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
