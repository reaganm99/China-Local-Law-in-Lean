import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第六条（节选）　市、县两级人民政府应当将人参产业高质量发展规划纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_85df2b7f3237_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县两级人民政府", "人参产业高质量发展规划"⟩
theorem rule_85df2b7f3237_6 (e : Evidence) :
    review check_85df2b7f3237_6 e = .missing ↔ gap check_85df2b7f3237_6 e :=
  gap_iff check_85df2b7f3237_6 e
example : tests check_85df2b7f3237_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第四条（节选）　市、县（市、区）人民政府应当将人才发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_34d62b761880_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "人才发展"⟩
theorem rule_34d62b761880_4 (e : Evidence) :
    review check_34d62b761880_4 e = .missing ↔ gap check_34d62b761880_4 e :=
  gap_iff check_34d62b761880_4 e
example : tests check_34d62b761880_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十一条（节选）　组织实施人才工程项目应当健全评选机制，
健全或完善事项
-/
def check_34d62b761880_31 : Rule := ⟨.improve, "组织实施人才工程项目", "评选机制"⟩
theorem rule_34d62b761880_31 (e : Evidence) :
    review check_34d62b761880_31 e = .missing ↔ gap check_34d62b761880_31 e :=
  gap_iff check_34d62b761880_31 e
example : tests check_34d62b761880_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当建立人才管理服务权力清单和责任清单。
建立或设立事项
-/
def check_34d62b761880_37 : Rule := ⟨.establish, "市、县（市、区）人民政府", "人才管理服务权力清单和责任清单"⟩
theorem rule_34d62b761880_37 (e : Evidence) :
    review check_34d62b761880_37 e = .missing ↔ gap check_34d62b761880_37 e :=
  gap_iff check_34d62b761880_37 e
example : tests check_34d62b761880_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当建立支持创新创业容错免责机制，
建立或设立事项
-/
def check_34d62b761880_42 : Rule := ⟨.establish, "市、县（市、区）人民政府", "支持创新创业容错免责机制"⟩
theorem rule_34d62b761880_42 (e : Evidence) :
    review check_34d62b761880_42 e = .missing ↔ gap check_34d62b761880_42 e :=
  gap_iff check_34d62b761880_42 e
example : tests check_34d62b761880_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十九条（节选）　市、县两级人民政府应当建立应急物业服务机制。
建立或设立事项
-/
def check_60b93c32470a_49 : Rule := ⟨.establish, "市、县两级人民政府", "应急物业服务机制"⟩
theorem rule_60b93c32470a_49 (e : Evidence) :
    review check_60b93c32470a_49 e = .missing ↔ gap check_60b93c32470a_49 e :=
  gap_iff check_60b93c32470a_49 e
example : tests check_60b93c32470a_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十六条（节选）　市、县两级人民政府应当建立健全物业消防安全工作机制，
建立与健全事项
-/
def check_60b93c32470a_56 : Rule := ⟨.both, "市、县两级人民政府", "物业消防安全工作机制"⟩
theorem rule_60b93c32470a_56 (e : Evidence) :
    review check_60b93c32470a_56 e = .missing ↔ gap check_60b93c32470a_56 e :=
  gap_iff check_60b93c32470a_56 e
example : tests check_60b93c32470a_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第二十六条（节选）　犬只留检场所应当建立犬只领养制度。
建立或设立事项
-/
def check_d1a1f976935f_26 : Rule := ⟨.establish, "犬只留检场所", "犬只领养制度"⟩
theorem rule_d1a1f976935f_26 (e : Evidence) :
    review check_d1a1f976935f_26 e = .missing ↔ gap check_d1a1f976935f_26 e :=
  gap_iff check_d1a1f976935f_26 e
example : tests check_d1a1f976935f_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第七条（节选）　市、区人民政府应当将房屋征收与补偿工作经费纳入本级预算。
纳入或列入事项
-/
def check_bd5c2bb2fe08_7 : Rule := ⟨.includeIn "本级预算", "市、区人民政府", "房屋征收与补偿工作经费"⟩
theorem rule_bd5c2bb2fe08_7 (e : Evidence) :
    review check_bd5c2bb2fe08_7 e = .missing ↔ gap check_bd5c2bb2fe08_7 e :=
  gap_iff check_bd5c2bb2fe08_7 e
example : tests check_bd5c2bb2fe08_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第九条（节选）　房屋征收部门、房屋征收实施单位应当建立和完善房屋征收与补偿档案管理制度，
建立与健全事项
-/
def check_bd5c2bb2fe08_9 : Rule := ⟨.both, "房屋征收部门、房屋征收实施单位", "房屋征收与补偿档案管理制度"⟩
theorem rule_bd5c2bb2fe08_9 (e : Evidence) :
    review check_bd5c2bb2fe08_9 e = .missing ↔ gap check_bd5c2bb2fe08_9 e :=
  gap_iff check_bd5c2bb2fe08_9 e
example : tests check_bd5c2bb2fe08_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十六条（节选）　市、县（市）人民政府城乡规划主管部门应当制定城市规划技术管理规定，
制定文件
-/
def check_b6e1b55a61ba_16 : Rule := ⟨.formulate, "市、县（市）人民政府城乡规划主管部门", "城市规划技术管理规定"⟩
theorem rule_b6e1b55a61ba_16 (e : Evidence) :
    review check_b6e1b55a61ba_16 e = .missing ↔ gap check_b6e1b55a61ba_16 e :=
  gap_iff check_b6e1b55a61ba_16 e
example : tests check_b6e1b55a61ba_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第四条（节选）　市、县两级人民政府应当将社区治理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4c18786bd49a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县两级人民政府", "社区治理"⟩
theorem rule_4c18786bd49a_4 (e : Evidence) :
    review check_4c18786bd49a_4 e = .missing ↔ gap check_4c18786bd49a_4 e :=
  gap_iff check_4c18786bd49a_4 e
example : tests check_4c18786bd49a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十六条（节选）　社区应当建立定期协商、信息反馈、挂牌公示等制度，
建立或设立事项
-/
def check_4c18786bd49a_16 : Rule := ⟨.establish, "社区", "定期协商、信息反馈、挂牌公示等制度"⟩
theorem rule_4c18786bd49a_16 (e : Evidence) :
    review check_4c18786bd49a_16 e = .missing ↔ gap check_4c18786bd49a_16 e :=
  gap_iff check_4c18786bd49a_16 e
example : tests check_4c18786bd49a_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十四条（节选）　县（市、区）人民政府应当把社区治理工作纳入领导班子和领导干部推进社会治理实绩考核体系，
纳入或列入事项
-/
def check_4c18786bd49a_34 : Rule := ⟨.includeIn "领导班子和领导干部推进社会治理实绩考核体系", "县（市、区）人民政府", "社区治理工作"⟩
theorem rule_4c18786bd49a_34 (e : Evidence) :
    review check_4c18786bd49a_34 e = .missing ↔ gap check_4c18786bd49a_34 e :=
  gap_iff check_4c18786bd49a_34 e
example : tests check_4c18786bd49a_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十六条（节选）　县（市、区）人民政府应当将城市社区工作者队伍建设纳入本级人才发展规划，
纳入或列入事项
-/
def check_4c18786bd49a_36 : Rule := ⟨.includeIn "本级人才发展规划", "县（市、区）人民政府", "城市社区工作者队伍建设"⟩
theorem rule_4c18786bd49a_36 (e : Evidence) :
    review check_4c18786bd49a_36 e = .missing ↔ gap check_4c18786bd49a_36 e :=
  gap_iff check_4c18786bd49a_36 e
example : tests check_4c18786bd49a_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十三条（节选）　市、县两级人民政府应当制定红色旅游发展政策，
制定文件
-/
def check_910aefe264df_13 : Rule := ⟨.formulate, "市、县两级人民政府", "红色旅游发展政策"⟩
theorem rule_910aefe264df_13 (e : Evidence) :
    review check_910aefe264df_13 e = .missing ↔ gap check_910aefe264df_13 e :=
  gap_iff check_910aefe264df_13 e
example : tests check_910aefe264df_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十六条（节选）　红色旅游景区（点）应当建立完善红色主题陈列展览内容和解说词审查机制，
建立与健全事项
-/
def check_910aefe264df_26 : Rule := ⟨.both, "红色旅游景区（点）", "红色主题陈列展览内容和解说词审查机制"⟩
theorem rule_910aefe264df_26 (e : Evidence) :
    review check_910aefe264df_26 e = .missing ↔ gap check_910aefe264df_26 e :=
  gap_iff check_910aefe264df_26 e
example : tests check_910aefe264df_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第二十九条（节选）　红色旅游景区（点）应当建立和完善旅游公共服务体系，
建立与健全事项
-/
def check_910aefe264df_29 : Rule := ⟨.both, "红色旅游景区（点）", "旅游公共服务体系"⟩
theorem rule_910aefe264df_29 (e : Evidence) :
    review check_910aefe264df_29 e = .missing ↔ gap check_910aefe264df_29 e :=
  gap_iff check_910aefe264df_29 e
example : tests check_910aefe264df_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十五条（节选）　网络信息内容服务平台应当建立网络虚假信息投诉举报制度，
建立或设立事项
-/
def check_c0d975ff62b2_15 : Rule := ⟨.establish, "网络信息内容服务平台", "网络虚假信息投诉举报制度"⟩
theorem rule_c0d975ff62b2_15 (e : Evidence) :
    review check_c0d975ff62b2_15 e = .missing ↔ gap check_c0d975ff62b2_15 e :=
  gap_iff check_c0d975ff62b2_15 e
example : tests check_c0d975ff62b2_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十八条（节选）　网信、公安等部门应当建立健全网络虚假信息举报工作机制，
建立与健全事项
-/
def check_c0d975ff62b2_18 : Rule := ⟨.both, "网信、公安等部门", "网络虚假信息举报工作机制"⟩
theorem rule_c0d975ff62b2_18 (e : Evidence) :
    review check_c0d975ff62b2_18 e = .missing ↔ gap check_c0d975ff62b2_18 e :=
  gap_iff check_c0d975ff62b2_18 e
example : tests check_c0d975ff62b2_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
