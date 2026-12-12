import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第六条（节选）　市人民政府应当建立五象岭生态环境补偿机制，
建立或设立事项
-/
def check_ae646ead47a4_6 : Rule := ⟨.establish, "市人民政府", "五象岭生态环境补偿机制"⟩
theorem rule_ae646ead47a4_6 (e : Evidence) :
    review check_ae646ead47a4_6 e = .missing ↔ gap check_ae646ead47a4_6 e :=
  gap_iff check_ae646ead47a4_6 e
example : tests check_ae646ead47a4_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第六条（节选）　市、县（区）人民政府应当将公园规划、建设、保护和管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_53f630ee850d_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "公园规划、建设、保护和管理"⟩
theorem rule_53f630ee850d_6 (e : Evidence) :
    review check_53f630ee850d_6 e = .missing ↔ gap check_53f630ee850d_6 e :=
  gap_iff check_53f630ee850d_6 e
example : tests check_53f630ee850d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第五条（节选）　市、县（区）人民政府应当将公益林建设作为社会公益事业纳入地方经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_849f0217b32c_5 : Rule := ⟨.includeIn "地方经济和社会发展规划及年度计划", "市、县（区）人民政府", "公益林建设作为社会公益事业"⟩
theorem rule_849f0217b32c_5 (e : Evidence) :
    review check_849f0217b32c_5 e = .missing ↔ gap check_849f0217b32c_5 e :=
  gap_iff check_849f0217b32c_5 e
example : tests check_849f0217b32c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第二十七条（节选）　犬只收容救助场所应当建立统一的收容救助犬只信息查询平台，
建立或设立事项
-/
def check_858182c09009_27 : Rule := ⟨.establish, "犬只收容救助场所", "统一的收容救助犬只信息查询平台"⟩
theorem rule_858182c09009_27 (e : Evidence) :
    review check_858182c09009_27 e = .missing ↔ gap check_858182c09009_27 e :=
  gap_iff check_858182c09009_27 e
example : tests check_858182c09009_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第三十一条（节选）　市、县人民政府应当将出租汽车综合服务区、停靠站、候客泊位等设施纳入城市基础设施建设规划。
纳入或列入事项
-/
def check_402b60b11e76_31 : Rule := ⟨.includeIn "城市基础设施建设规划", "市、县人民政府", "出租汽车综合服务区、停靠站、候客泊位等设施"⟩
theorem rule_402b60b11e76_31 (e : Evidence) :
    review check_402b60b11e76_31 e = .missing ↔ gap check_402b60b11e76_31 e :=
  gap_iff check_402b60b11e76_31 e
example : tests check_402b60b11e76_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第四十三条（节选）　市、县交通运输主管部门应当建立和完善出租汽车企业、驾驶员信用管理和服务质量信誉考核制度，
建立与健全事项
-/
def check_402b60b11e76_43 : Rule := ⟨.both, "市、县交通运输主管部门", "出租汽车企业、驾驶员信用管理和服务质量信誉考核制度"⟩
theorem rule_402b60b11e76_43 (e : Evidence) :
    review check_402b60b11e76_43 e = .missing ↔ gap check_402b60b11e76_43 e :=
  gap_iff check_402b60b11e76_43 e
example : tests check_402b60b11e76_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全历史文化街区和历史建筑保护资金多渠道筹集机制，
建立与健全事项
-/
def check_341b2698eb44_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "历史文化街区和历史建筑保护资金多渠道筹集机制"⟩
theorem rule_341b2698eb44_7 (e : Evidence) :
    review check_341b2698eb44_7 e = .missing ↔ gap check_341b2698eb44_7 e :=
  gap_iff check_341b2698eb44_7 e
example : tests check_341b2698eb44_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第十六条（节选）　市、县（市）人民政府住房和城乡建设部门应当建立历史文化街区和历史建筑保护档案，
建立或设立事项
-/
def check_341b2698eb44_16 : Rule := ⟨.establish, "市、县（市）人民政府住房和城乡建设部门", "历史文化街区和历史建筑保护档案"⟩
theorem rule_341b2698eb44_16 (e : Evidence) :
    review check_341b2698eb44_16 e = .missing ↔ gap check_341b2698eb44_16 e :=
  gap_iff check_341b2698eb44_16 e
example : tests check_341b2698eb44_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第六条（节选）　市、县（区）人民政府应当将城乡容貌和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_51533e75f860_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "城乡容貌和环境卫生事业"⟩
theorem rule_51533e75f860_6 (e : Evidence) :
    review check_51533e75f860_6 e = .missing ↔ gap check_51533e75f860_6 e :=
  gap_iff check_51533e75f860_6 e
example : tests check_51533e75f860_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第四十四条（节选）　村庄应当建立日常卫生保洁制度，
建立或设立事项
-/
def check_51533e75f860_44 : Rule := ⟨.establish, "村庄", "日常卫生保洁制度"⟩
theorem rule_51533e75f860_44 (e : Evidence) :
    review check_51533e75f860_44 e = .missing ↔ gap check_51533e75f860_44 e :=
  gap_iff check_51533e75f860_44 e
example : tests check_51533e75f860_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第三十九条（节选）　市交通运输行政主管部门应当建立第三方运营安全评估制度，
建立或设立事项
-/
def check_809b243de5be_39 : Rule := ⟨.establish, "市交通运输行政主管部门", "第三方运营安全评估制度"⟩
theorem rule_809b243de5be_39 (e : Evidence) :
    review check_809b243de5be_39 e = .missing ↔ gap check_809b243de5be_39 e :=
  gap_iff check_809b243de5be_39 e
example : tests check_809b243de5be_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第八条（节选）　市、大明山所在地的县（区）人民政府应当建立健全生态保护补偿机制，
建立与健全事项
-/
def check_594d0714b7a3_8 : Rule := ⟨.both, "市、大明山所在地的县（区）人民政府", "生态保护补偿机制"⟩
theorem rule_594d0714b7a3_8 (e : Evidence) :
    review check_594d0714b7a3_8 e = .missing ↔ gap check_594d0714b7a3_8 e :=
  gap_iff check_594d0714b7a3_8 e
example : tests check_594d0714b7a3_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第七条（节选）　市人民政府、湿地公园所在地的城区人民政府应当将湿地公园的保护管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_73f5c7c48a90_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、湿地公园所在地的城区人民政府", "湿地公园的保护管理工作"⟩
theorem rule_73f5c7c48a90_7 (e : Evidence) :
    review check_73f5c7c48a90_7 e = .missing ↔ gap check_73f5c7c48a90_7 e :=
  gap_iff check_73f5c7c48a90_7 e
example : tests check_73f5c7c48a90_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第五条（节选）　市、县（市、区）人民政府以及有关部门应当制定具体措施，
制定文件
-/
def check_d3a0b07802f0_5 : Rule := ⟨.formulate, "市、县（市、区）人民政府以及有关部门", "具体措施"⟩
theorem rule_d3a0b07802f0_5 (e : Evidence) :
    review check_d3a0b07802f0_5 e = .missing ↔ gap check_d3a0b07802f0_5 e :=
  gap_iff check_d3a0b07802f0_5 e
example : tests check_d3a0b07802f0_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第九条（节选）　宾阳县人民政府应当建立宾阳炮龙文化项目清单，
建立或设立事项
-/
def check_b451cc6968c0_9 : Rule := ⟨.establish, "宾阳县人民政府", "宾阳炮龙文化项目清单"⟩
theorem rule_b451cc6968c0_9 (e : Evidence) :
    review check_b451cc6968c0_9 e = .missing ↔ gap check_b451cc6968c0_9 e :=
  gap_iff check_b451cc6968c0_9 e
example : tests check_b451cc6968c0_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第十八条（节选）　昆仑关管理机构应当建立健全旅游安全保障制度，
建立与健全事项
-/
def check_7ffb79c0b015_18 : Rule := ⟨.both, "昆仑关管理机构", "旅游安全保障制度"⟩
theorem rule_7ffb79c0b015_18 (e : Evidence) :
    review check_7ffb79c0b015_18 e = .missing ↔ gap check_7ffb79c0b015_18 e :=
  gap_iff check_7ffb79c0b015_18 e
example : tests check_7ffb79c0b015_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第三条（节选）　市、县(区)人民政府应当将民族教育事业及其基本建设纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_e5cc2164df2d_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县(区)人民政府", "民族教育事业及其基本建设"⟩
theorem rule_e5cc2164df2d_3 (e : Evidence) :
    review check_e5cc2164df2d_3 e = .missing ↔ gap check_e5cc2164df2d_3 e :=
  gap_iff check_e5cc2164df2d_3 e
example : tests check_e5cc2164df2d_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第九条（节选）　在未改造前应当制定相应的消防防范措施。
制定文件
-/
def check_4ce3e9d15f02_9 : Rule := ⟨.formulate, "在未改造前", "相应的消防防范措施"⟩
theorem rule_4ce3e9d15f02_9 (e : Evidence) :
    review check_4ce3e9d15f02_9 e = .missing ↔ gap check_4ce3e9d15f02_9 e :=
  gap_iff check_4ce3e9d15f02_9 e
example : tests check_4ce3e9d15f02_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立灭火救援装备和物资储备制度，
建立或设立事项
-/
def check_4ce3e9d15f02_22 : Rule := ⟨.establish, "市、县（区）人民政府", "灭火救援装备和物资储备制度"⟩
theorem rule_4ce3e9d15f02_22 (e : Evidence) :
    review check_4ce3e9d15f02_22 e = .missing ↔ gap check_4ce3e9d15f02_22 e :=
  gap_iff check_4ce3e9d15f02_22 e
example : tests check_4ce3e9d15f02_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第四条（节选）　市、县（市、区）人民政府、乡镇人民政府、街道办事处应当建立爱国卫生工作考核评价制度，
建立或设立事项
-/
def check_5c3f6b84805c_4 : Rule := ⟨.establish, "市、县（市、区）人民政府、乡镇人民政府、街道办事处", "爱国卫生工作考核评价制度"⟩
theorem rule_5c3f6b84805c_4 (e : Evidence) :
    review check_5c3f6b84805c_4 e = .missing ↔ gap check_5c3f6b84805c_4 e :=
  gap_iff check_5c3f6b84805c_4 e
example : tests check_5c3f6b84805c_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第九条（节选）　国家机关、企事业单位和其他组织应当建立健全卫生管理制度，
建立与健全事项
-/
def check_5c3f6b84805c_9 : Rule := ⟨.both, "国家机关、企事业单位和其他组织", "卫生管理制度"⟩
theorem rule_5c3f6b84805c_9 (e : Evidence) :
    review check_5c3f6b84805c_9 e = .missing ↔ gap check_5c3f6b84805c_9 e :=
  gap_iff check_5c3f6b84805c_9 e
example : tests check_5c3f6b84805c_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十三条（节选）　市、县（市、区）人民政府应当建立健全健康促进与教育工作机制，
建立与健全事项
-/
def check_5c3f6b84805c_13 : Rule := ⟨.both, "市、县（市、区）人民政府", "健康促进与教育工作机制"⟩
theorem rule_5c3f6b84805c_13 (e : Evidence) :
    review check_5c3f6b84805c_13 e = .missing ↔ gap check_5c3f6b84805c_13 e :=
  gap_iff check_5c3f6b84805c_13 e
example : tests check_5c3f6b84805c_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三十八条（节选）　各单位应当建立日常病媒生物预防控制制度，
建立或设立事项
-/
def check_5c3f6b84805c_38 : Rule := ⟨.establish, "各单位", "日常病媒生物预防控制制度"⟩
theorem rule_5c3f6b84805c_38 (e : Evidence) :
    review check_5c3f6b84805c_38 e = .missing ↔ gap check_5c3f6b84805c_38 e :=
  gap_iff check_5c3f6b84805c_38 e
example : tests check_5c3f6b84805c_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第五条（节选）　市、县（区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6a263c1c4962_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_6a263c1c4962_5 (e : Evidence) :
    review check_6a263c1c4962_5 e = .missing ↔ gap check_6a263c1c4962_5 e :=
  gap_iff check_6a263c1c4962_5 e
example : tests check_6a263c1c4962_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第二十八条（节选）　国家机关、社会团体、企事业单位及其他组织，应当把学习掌握生活垃圾分类知识和履行分类投放义务等内容纳入本系统、本单位对工作人员日常教育、管理的内容，
纳入或列入事项
-/
def check_6a263c1c4962_28 : Rule := ⟨.includeIn "本系统、本单位对工作人员日常教育、管理的内容", "国家机关、社会团体、企事业单位及其他组织，", "学习掌握生活垃圾分类知识和履行分类投放义务等内容"⟩
theorem rule_6a263c1c4962_28 (e : Evidence) :
    review check_6a263c1c4962_28 e = .missing ↔ gap check_6a263c1c4962_28 e :=
  gap_iff check_6a263c1c4962_28 e
example : tests check_6a263c1c4962_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第四十一条（节选）　市、县（区）人民政府应当将生活垃圾分类管理纳入本级政府目标责任制考核内容，
纳入或列入事项
-/
def check_6a263c1c4962_41 : Rule := ⟨.includeIn "本级政府目标责任制考核内容", "市、县（区）人民政府", "生活垃圾分类管理"⟩
theorem rule_6a263c1c4962_41 (e : Evidence) :
    review check_6a263c1c4962_41 e = .missing ↔ gap check_6a263c1c4962_41 e :=
  gap_iff check_6a263c1c4962_41 e
example : tests check_6a263c1c4962_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第二十八条（节选）　市、县（区）人民政府应当将非机动车（电动自行车）集中停放场所的建设纳入城镇规划。
纳入或列入事项
-/
def check_35a80e532b79_28 : Rule := ⟨.includeIn "城镇规划", "市、县（区）人民政府", "非机动车（电动自行车）集中停放场所的建设"⟩
theorem rule_35a80e532b79_28 (e : Evidence) :
    review check_35a80e532b79_28 e = .missing ↔ gap check_35a80e532b79_28 e :=
  gap_iff check_35a80e532b79_28 e
example : tests check_35a80e532b79_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第五条（节选）　市、县（区）人民政府应当把社会急救医疗事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_22dd605bb453_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "社会急救医疗事业"⟩
theorem rule_22dd605bb453_5 (e : Evidence) :
    review check_22dd605bb453_5 e = .missing ↔ gap check_22dd605bb453_5 e :=
  gap_iff check_22dd605bb453_5 e
example : tests check_22dd605bb453_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第八条（节选）　市、县（市、区）人民政府科学技术行政部门和有关行业主管部门应当建立、完善财政性科学技术经费的申请和审核机制，
建立与健全事项
-/
def check_2148dbf131d9_8 : Rule := ⟨.both, "市、县（市、区）人民政府科学技术行政部门和有关行业主管部门", "财政性科学技术经费的申请和审核机制"⟩
theorem rule_2148dbf131d9_8 (e : Evidence) :
    review check_2148dbf131d9_8 e = .missing ↔ gap check_2148dbf131d9_8 e :=
  gap_iff check_2148dbf131d9_8 e
example : tests check_2148dbf131d9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第十四条（节选）　市、县（市、区）人民政府应当完善科技创新人才的培养、引进、使用、流动、评价、激励等机制。
健全或完善事项
-/
def check_2148dbf131d9_14 : Rule := ⟨.improve, "市、县（市、区）人民政府", "科技创新人才的培养、引进、使用、流动、评价、激励等机制"⟩
theorem rule_2148dbf131d9_14 (e : Evidence) :
    review check_2148dbf131d9_14 e = .missing ↔ gap check_2148dbf131d9_14 e :=
  gap_iff check_2148dbf131d9_14 e
example : tests check_2148dbf131d9_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第六条（节选）　市、沿岸城区人民政府应当将邕江滨水区域相关工作经费列入本级预算，
纳入或列入事项
-/
def check_720546f42490_6 : Rule := ⟨.includeIn "本级预算", "市、沿岸城区人民政府", "邕江滨水区域相关工作经费"⟩
theorem rule_720546f42490_6 (e : Evidence) :
    review check_720546f42490_6 e = .missing ↔ gap check_720546f42490_6 e :=
  gap_iff check_720546f42490_6 e
example : tests check_720546f42490_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第八条（节选）　市、沿岸城区人民政府应当建立健全邕江滨水区域共建共治共享工作机制，
建立与健全事项
-/
def check_720546f42490_8 : Rule := ⟨.both, "市、沿岸城区人民政府", "邕江滨水区域共建共治共享工作机制"⟩
theorem rule_720546f42490_8 (e : Evidence) :
    review check_720546f42490_8 e = .missing ↔ gap check_720546f42490_8 e :=
  gap_iff check_720546f42490_8 e
example : tests check_720546f42490_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第四条（节选）　市、县（区）人民政府应当将流域水污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_04302eb74247_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "流域水污染防治工作"⟩
theorem rule_04302eb74247_4 (e : Evidence) :
    review check_04302eb74247_4 e = .missing ↔ gap check_04302eb74247_4 e :=
  gap_iff check_04302eb74247_4 e
example : tests check_04302eb74247_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第三条（节选）　经济技术开发区应当建立符合市场经济要求的管理体制和运行机制，
建立或设立事项
-/
def check_be165f0c0486_3 : Rule := ⟨.establish, "经济技术开发区", "符合市场经济要求的管理体制和运行机制"⟩
theorem rule_be165f0c0486_3 (e : Evidence) :
    review check_be165f0c0486_3 e = .missing ↔ gap check_be165f0c0486_3 e :=
  gap_iff check_be165f0c0486_3 e
example : tests check_be165f0c0486_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
