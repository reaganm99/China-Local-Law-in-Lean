import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第十二条（节选）　教育和体育、卫生健康部门应当建立体育与医疗卫生领域人才资源协同配置机制，
建立或设立事项
-/
def check_b5d95046d618_12 : Rule := ⟨.establish, "教育和体育、卫生健康部门", "体育与医疗卫生领域人才资源协同配置机制"⟩
theorem rule_b5d95046d618_12 (e : Evidence) :
    review check_b5d95046d618_12 e = .missing ↔ gap check_b5d95046d618_12 e :=
  gap_iff check_b5d95046d618_12 e
example : tests check_b5d95046d618_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二十条（节选）　市、县（市、区）人民政府教育和体育部门应当建立分学段的青少年体育赛事体系，
建立或设立事项
-/
def check_b5d95046d618_20 : Rule := ⟨.establish, "市、县（市、区）人民政府教育和体育部门", "分学段的青少年体育赛事体系"⟩
theorem rule_b5d95046d618_20 (e : Evidence) :
    review check_b5d95046d618_20 e = .missing ↔ gap check_b5d95046d618_20 e :=
  gap_iff check_b5d95046d618_20 e
example : tests check_b5d95046d618_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二十一条（节选）　市、县（市、区）人民政府教育和体育部门应当建立健全青少年运动员选拔、培养、输送体系。
建立与健全事项
-/
def check_b5d95046d618_21 : Rule := ⟨.both, "市、县（市、区）人民政府教育和体育部门", "青少年运动员选拔、培养、输送体系"⟩
theorem rule_b5d95046d618_21 (e : Evidence) :
    review check_b5d95046d618_21 e = .missing ↔ gap check_b5d95046d618_21 e :=
  gap_iff check_b5d95046d618_21 e
example : tests check_b5d95046d618_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第四十三条（节选）　市、县（市、区）人民政府教育和体育部门应当建立健全体育赛事活动监管工作机制，
建立与健全事项
-/
def check_b5d95046d618_43 : Rule := ⟨.both, "市、县（市、区）人民政府教育和体育部门", "体育赛事活动监管工作机制"⟩
theorem rule_b5d95046d618_43 (e : Evidence) :
    review check_b5d95046d618_43 e = .missing ↔ gap check_b5d95046d618_43 e :=
  gap_iff check_b5d95046d618_43 e
example : tests check_b5d95046d618_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第三十四条（节选）　供热企业、热源企业应当建立健全安全生产责任制，
建立与健全事项
-/
def check_4e48627bf47d_34 : Rule := ⟨.both, "供热企业、热源企业", "安全生产责任制"⟩
theorem rule_4e48627bf47d_34 (e : Evidence) :
    review check_4e48627bf47d_34 e = .missing ↔ gap check_4e48627bf47d_34 e :=
  gap_iff check_4e48627bf47d_34 e
example : tests check_4e48627bf47d_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将危险废物污染应急处置纳入突发事件应急管理体系。
纳入或列入事项
-/
def check_3bbf19720111_12 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、县（市、区）人民政府", "危险废物污染应急处置"⟩
theorem rule_3bbf19720111_12 (e : Evidence) :
    review check_3bbf19720111_12 e = .missing ↔ gap check_3bbf19720111_12 e :=
  gap_iff check_3bbf19720111_12 e
example : tests check_3bbf19720111_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第二十条（节选）　各级网格化服务管理机构应当建立健全信息安全保障机制，
建立与健全事项
-/
def check_2e5a840703cc_20 : Rule := ⟨.both, "各级网格化服务管理机构", "信息安全保障机制"⟩
theorem rule_2e5a840703cc_20 (e : Evidence) :
    review check_2e5a840703cc_20 e = .missing ↔ gap check_2e5a840703cc_20 e :=
  gap_iff check_2e5a840703cc_20 e
example : tests check_2e5a840703cc_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第二十一条（节选）　建立健全市、县（市、区）分级负担的网格化服务管理经费保障机制，市、县（市、区）人民政府应当将网格化服务管理经费纳入本级财政预算，
纳入或列入事项
-/
def check_2e5a840703cc_21 : Rule := ⟨.includeIn "本级财政预算", "建立健全市、县（市、区）分级负担的网格化服务管理经费保障机制，市、县（市、区）人民政府", "网格化服务管理经费"⟩
theorem rule_2e5a840703cc_21 (e : Evidence) :
    review check_2e5a840703cc_21 e = .missing ↔ gap check_2e5a840703cc_21 e :=
  gap_iff check_2e5a840703cc_21 e
example : tests check_2e5a840703cc_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第二十四条（节选）　市、县（市、区）、乡镇（街道）网格化服务管理机构应当建立健全网格员考核奖惩机制、退出机制，
建立与健全事项
-/
def check_2e5a840703cc_24 : Rule := ⟨.both, "市、县（市、区）、乡镇（街道）网格化服务管理机构", "网格员考核奖惩机制、退出机制"⟩
theorem rule_2e5a840703cc_24 (e : Evidence) :
    review check_2e5a840703cc_24 e = .missing ↔ gap check_2e5a840703cc_24 e :=
  gap_iff check_2e5a840703cc_24 e
example : tests check_2e5a840703cc_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第七条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f51297b3b9c9_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_f51297b3b9c9_7 (e : Evidence) :
    review check_f51297b3b9c9_7 e = .missing ↔ gap check_f51297b3b9c9_7 e :=
  gap_iff check_f51297b3b9c9_7 e
example : tests check_f51297b3b9c9_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三十二条（节选）　生态环境主管部门应当建立机动车排气污染投诉和举报受理工作制度。
建立或设立事项
-/
def check_f51297b3b9c9_32 : Rule := ⟨.establish, "生态环境主管部门", "机动车排气污染投诉和举报受理工作制度"⟩
theorem rule_f51297b3b9c9_32 (e : Evidence) :
    review check_f51297b3b9c9_32 e = .missing ↔ gap check_f51297b3b9c9_32 e :=
  gap_iff check_f51297b3b9c9_32 e
example : tests check_f51297b3b9c9_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十九条（节选）　市、大运河沿线县（市、区）人民政府应当将大运河聊城段河道保护纳入河湖长工作范围。
纳入或列入事项
-/
def check_3f97e241c666_19 : Rule := ⟨.includeIn "河湖长工作范围", "市、大运河沿线县（市、区）人民政府", "大运河聊城段河道保护"⟩
theorem rule_3f97e241c666_19 (e : Evidence) :
    review check_3f97e241c666_19 e = .missing ↔ gap check_3f97e241c666_19 e :=
  gap_iff check_3f97e241c666_19 e
example : tests check_3f97e241c666_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全失能老年人基本信息统计制度，
建立与健全事项
-/
def check_ce119d5a9910_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "失能老年人基本信息统计制度"⟩
theorem rule_ce119d5a9910_7 (e : Evidence) :
    review check_ce119d5a9910_7 e = .missing ↔ gap check_ce119d5a9910_7 e :=
  gap_iff check_ce119d5a9910_7 e
example : tests check_ce119d5a9910_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立健全失能老年人照护服务人才培养引进、岗位（职务）晋升、评价激励机制。
建立与健全事项
-/
def check_ce119d5a9910_20 : Rule := ⟨.both, "市、县（市、区）人民政府", "失能老年人照护服务人才培养引进、岗位（职务）晋升、评价激励机制"⟩
theorem rule_ce119d5a9910_20 (e : Evidence) :
    review check_ce119d5a9910_20 e = .missing ↔ gap check_ce119d5a9910_20 e :=
  gap_iff check_ce119d5a9910_20 e
example : tests check_ce119d5a9910_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第二十六条（节选）　县（市、区）人民政府民政部门应当建立照护服务人员从业档案，
建立或设立事项
-/
def check_ce119d5a9910_26 : Rule := ⟨.establish, "县（市、区）人民政府民政部门", "照护服务人员从业档案"⟩
theorem rule_ce119d5a9910_26 (e : Evidence) :
    review check_ce119d5a9910_26 e = .missing ↔ gap check_ce119d5a9910_26 e :=
  gap_iff check_ce119d5a9910_26 e
example : tests check_ce119d5a9910_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立健全帮扶制度，
建立与健全事项
-/
def check_fe26c23acc48_30 : Rule := ⟨.both, "市、县（市、区）人民政府", "帮扶制度"⟩
theorem rule_fe26c23acc48_30 (e : Evidence) :
    review check_fe26c23acc48_30 e = .missing ↔ gap check_fe26c23acc48_30 e :=
  gap_iff check_fe26c23acc48_30 e
example : tests check_fe26c23acc48_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十二条（节选）　市、县（市、区）精神文明建设工作机构应当把文明行为促进工作纳入文明单位管理内容，
纳入或列入事项
-/
def check_fe26c23acc48_32 : Rule := ⟨.includeIn "文明单位管理内容", "市、县（市、区）精神文明建设工作机构", "文明行为促进工作"⟩
theorem rule_fe26c23acc48_32 (e : Evidence) :
    review check_fe26c23acc48_32 e = .missing ↔ gap check_fe26c23acc48_32 e :=
  gap_iff check_fe26c23acc48_32 e
example : tests check_fe26c23acc48_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内的文物保护管理工作，应当将文物保护管理事业纳入国民经济和社会发展规划、国土空间规划。
纳入或列入事项
-/
def check_306def16cd77_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县（市、区）人民政府负责本行政区域内的文物保护管理工作，", "文物保护管理事业"⟩
theorem rule_306def16cd77_4 (e : Evidence) :
    review check_306def16cd77_4 e = .missing ↔ gap check_306def16cd77_4 e :=
  gap_iff check_306def16cd77_4 e
example : tests check_306def16cd77_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第二十六条（节选）　对已经建成的合流制排水系统，市、县（市、区）、乡镇人民政府应当制定雨水、污水分流改造计划，
制定文件
-/
def check_c05b328b2e02_26 : Rule := ⟨.formulate, "对已经建成的合流制排水系统，市、县（市、区）、乡镇人民政府", "雨水、污水分流改造计划"⟩
theorem rule_c05b328b2e02_26 (e : Evidence) :
    review check_c05b328b2e02_26 e = .missing ↔ gap check_c05b328b2e02_26 e :=
  gap_iff check_c05b328b2e02_26 e
example : tests check_c05b328b2e02_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十二条（节选）　可能发生水污染事故的企业事业单位，应当制定有关水污染事故的应急预案，
制定文件
-/
def check_c05b328b2e02_32 : Rule := ⟨.formulate, "可能发生水污染事故的企业事业单位，", "有关水污染事故的应急预案"⟩
theorem rule_c05b328b2e02_32 (e : Evidence) :
    review check_c05b328b2e02_32 e = .missing ↔ gap check_c05b328b2e02_32 e :=
  gap_iff check_c05b328b2e02_32 e
example : tests check_c05b328b2e02_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当建立并完善水生态保护补偿机制。
建立与健全事项
-/
def check_c05b328b2e02_48 : Rule := ⟨.both, "市、县（市、区）人民政府", "水生态保护补偿机制"⟩
theorem rule_c05b328b2e02_48 (e : Evidence) :
    review check_c05b328b2e02_48 e = .missing ↔ gap check_c05b328b2e02_48 e :=
  gap_iff check_c05b328b2e02_48 e
example : tests check_c05b328b2e02_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当建立消防安全监督管理协作机制，
建立或设立事项
-/
def check_3c46f8904565_42 : Rule := ⟨.establish, "市、县（市、区）人民政府", "消防安全监督管理协作机制"⟩
theorem rule_3c46f8904565_42 (e : Evidence) :
    review check_3c46f8904565_42 e = .missing ↔ gap check_3c46f8904565_42 e :=
  gap_iff check_3c46f8904565_42 e
example : tests check_3c46f8904565_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第七条（节选）　教育体育部门应当将道路交通安全教育纳入学校法制教育的内容，
纳入或列入事项
-/
def check_c558358b5288_7 : Rule := ⟨.includeIn "学校法制教育的内容", "教育体育部门", "道路交通安全教育"⟩
theorem rule_c558358b5288_7 (e : Evidence) :
    review check_c558358b5288_7 e = .missing ↔ gap check_c558358b5288_7 e :=
  gap_iff check_c558358b5288_7 e
example : tests check_c558358b5288_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第三十条（节选）　临时占用道路举办大型群众性活动，承办者应当制定安全工作方案，
制定文件
-/
def check_c558358b5288_30 : Rule := ⟨.formulate, "临时占用道路举办大型群众性活动，承办者", "安全工作方案"⟩
theorem rule_c558358b5288_30 (e : Evidence) :
    review check_c558358b5288_30 e = .missing ↔ gap check_c558358b5288_30 e :=
  gap_iff check_c558358b5288_30 e
example : tests check_c558358b5288_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第六条（节选）　市、县（市、区）人民政府应当将现代水网建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6f6df8c23dc0_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "现代水网建设"⟩
theorem rule_6f6df8c23dc0_6 (e : Evidence) :
    review check_6f6df8c23dc0_6 e = .missing ↔ gap check_6f6df8c23dc0_6 e :=
  gap_iff check_6f6df8c23dc0_6 e
example : tests check_6f6df8c23dc0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
