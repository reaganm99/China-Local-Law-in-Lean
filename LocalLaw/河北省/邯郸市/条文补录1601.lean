import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第四条（节选）　市人民政府应当制定传统地方戏剧保护传承中长期发展规划。
制定文件
-/
def check_16727c12d46f_4 : Rule := ⟨.formulate, "市人民政府", "传统地方戏剧保护传承中长期发展规划"⟩
theorem rule_16727c12d46f_4 (e : Evidence) :
    review check_16727c12d46f_4 e = .missing ↔ gap check_16727c12d46f_4 e :=
  gap_iff check_16727c12d46f_4 e
example : tests check_16727c12d46f_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十五条（节选）　市、县级人民政府应当将传统地方戏剧演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_16727c12d46f_25 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县级人民政府", "传统地方戏剧演出"⟩
theorem rule_16727c12d46f_25 (e : Evidence) :
    review check_16727c12d46f_25 e = .missing ↔ gap check_16727c12d46f_25 e :=
  gap_iff check_16727c12d46f_25 e
example : tests check_16727c12d46f_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第七条（节选）　市、县级人民政府应当将历史文化名城、名镇、名村和传统村落保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_35a9ae37604f_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县级人民政府", "历史文化名城、名镇、名村和传统村落保护工作"⟩
theorem rule_35a9ae37604f_7 (e : Evidence) :
    review check_35a9ae37604f_7 e = .missing ↔ gap check_35a9ae37604f_7 e :=
  gap_iff check_35a9ae37604f_7 e
example : tests check_35a9ae37604f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第七条（节选）　市、县（市）人民政府应当设立城乡规划委员会，
建立或设立事项
-/
def check_9bed9089730c_7 : Rule := ⟨.establish, "市、县（市）人民政府", "城乡规划委员会"⟩
theorem rule_9bed9089730c_7 (e : Evidence) :
    review check_9bed9089730c_7 e = .missing ↔ gap check_9bed9089730c_7 e :=
  gap_iff check_9bed9089730c_7 e
example : tests check_9bed9089730c_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第四条（节选）　市、县级人民政府应当将发展城市供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f0c5a083d1f8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "发展城市供热事业"⟩
theorem rule_f0c5a083d1f8_4 (e : Evidence) :
    review check_f0c5a083d1f8_4 e = .missing ↔ gap check_f0c5a083d1f8_4 e :=
  gap_iff check_f0c5a083d1f8_4 e
example : tests check_f0c5a083d1f8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第三十五条（节选）　运营企业是城市公共汽车客运安全的责任主体，应当建立健全企业安全生产管理责任制和管理机构，
建立与健全事项
-/
def check_ff77a28c0f33_35 : Rule := ⟨.both, "运营企业是城市公共汽车客运安全的责任主体，", "企业安全生产管理责任制和管理机构"⟩
theorem rule_ff77a28c0f33_35 (e : Evidence) :
    review check_ff77a28c0f33_35 e = .missing ↔ gap check_ff77a28c0f33_35 e :=
  gap_iff check_ff77a28c0f33_35 e
example : tests check_ff77a28c0f33_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市排水与污水处理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b6fa0ff1c522_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市排水与污水处理"⟩
theorem rule_b6fa0ff1c522_4 (e : Evidence) :
    review check_b6fa0ff1c522_4 e = .missing ↔ gap check_b6fa0ff1c522_4 e :=
  gap_iff check_b6fa0ff1c522_4 e
example : tests check_b6fa0ff1c522_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第七条（节选）　市、县级人民政府应当建立城市更新社会参与机制，
建立或设立事项
-/
def check_6e7ba13f4f1d_7 : Rule := ⟨.establish, "市、县级人民政府", "城市更新社会参与机制"⟩
theorem rule_6e7ba13f4f1d_7 (e : Evidence) :
    review check_6e7ba13f4f1d_7 e = .missing ↔ gap check_6e7ba13f4f1d_7 e :=
  gap_iff check_6e7ba13f4f1d_7 e
example : tests check_6e7ba13f4f1d_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第九条（节选）　市、县级人民政府应当建立城市更新管理平台，
建立或设立事项
-/
def check_6e7ba13f4f1d_9 : Rule := ⟨.establish, "市、县级人民政府", "城市更新管理平台"⟩
theorem rule_6e7ba13f4f1d_9 (e : Evidence) :
    review check_6e7ba13f4f1d_9 e = .missing ↔ gap check_6e7ba13f4f1d_9 e :=
  gap_iff check_6e7ba13f4f1d_9 e
example : tests check_6e7ba13f4f1d_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第十条（节选）　市、县级人民政府应当将城市更新工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_6e7ba13f4f1d_10 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "城市更新工作"⟩
theorem rule_6e7ba13f4f1d_10 (e : Evidence) :
    review check_6e7ba13f4f1d_10 e = .missing ↔ gap check_6e7ba13f4f1d_10 e :=
  gap_iff check_6e7ba13f4f1d_10 e
example : tests check_6e7ba13f4f1d_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第十七条（节选）　项目实施主体应当编制城市更新项目实施方案，
编制文件
-/
def check_6e7ba13f4f1d_17 : Rule := ⟨.compile, "项目实施主体", "城市更新项目实施方案"⟩
theorem rule_6e7ba13f4f1d_17 (e : Evidence) :
    review check_6e7ba13f4f1d_17 e = .missing ↔ gap check_6e7ba13f4f1d_17 e :=
  gap_iff check_6e7ba13f4f1d_17 e
example : tests check_6e7ba13f4f1d_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十四条（节选）　市住房城乡建设部门应当建立房屋使用全生命周期安全管理制度，
建立或设立事项
-/
def check_6e7ba13f4f1d_44 : Rule := ⟨.establish, "市住房城乡建设部门", "房屋使用全生命周期安全管理制度"⟩
theorem rule_6e7ba13f4f1d_44 (e : Evidence) :
    review check_6e7ba13f4f1d_44 e = .missing ↔ gap check_6e7ba13f4f1d_44 e :=
  gap_iff check_6e7ba13f4f1d_44 e
example : tests check_6e7ba13f4f1d_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第十三条（节选）　城市各类工程建设项目应当将绿化费用纳入项目投资预算。
纳入或列入事项
-/
def check_1639ddf492bc_13 : Rule := ⟨.includeIn "项目投资预算", "城市各类工程建设项目", "绿化费用"⟩
theorem rule_1639ddf492bc_13 (e : Evidence) :
    review check_1639ddf492bc_13 e = .missing ↔ gap check_1639ddf492bc_13 e :=
  gap_iff check_1639ddf492bc_13 e
example : tests check_1639ddf492bc_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划以及年度工作计划。
纳入或列入事项
-/
def check_fe6e45bc579f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度工作计划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_fe6e45bc579f_4 (e : Evidence) :
    review check_fe6e45bc579f_4 e = .missing ↔ gap check_fe6e45bc579f_4 e :=
  gap_iff check_fe6e45bc579f_4 e
example : tests check_fe6e45bc579f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第四条（节选）　市、县（市、区）人民政府及其有关部门应当建立和健全人口信息库，
建立与健全事项
-/
def check_6a37607592b5_4 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "人口信息库"⟩
theorem rule_6a37607592b5_4 (e : Evidence) :
    review check_6a37607592b5_4 e = .missing ↔ gap check_6a37607592b5_4 e :=
  gap_iff check_6a37607592b5_4 e
example : tests check_6a37607592b5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第六条（节选）　市、县级人民政府应当将市政设施建设纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_5357dddde63f_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县级人民政府", "市政设施建设"⟩
theorem rule_5357dddde63f_6 (e : Evidence) :
    review check_5357dddde63f_6 e = .missing ↔ gap check_5357dddde63f_6 e :=
  gap_iff check_5357dddde63f_6 e
example : tests check_5357dddde63f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第二条（节选）　各级人民政府对本行政区域内的文物负有保护责任，应当把文物保护纳入当地经济和社会发展计划，
纳入或列入事项
-/
def check_57bc783eebab_2 : Rule := ⟨.includeIn "当地经济和社会发展计划", "各级人民政府对本行政区域内的文物负有保护责任，", "文物保护"⟩
theorem rule_57bc783eebab_2 (e : Evidence) :
    review check_57bc783eebab_2 e = .missing ↔ gap check_57bc783eebab_2 e :=
  gap_iff check_57bc783eebab_2 e
example : tests check_57bc783eebab_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第四条（节选）　市、县级人民政府应当将新型墙体材料与建筑保温材料工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_7c5832d1aa36_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "新型墙体材料与建筑保温材料工作"⟩
theorem rule_7c5832d1aa36_4 (e : Evidence) :
    review check_7c5832d1aa36_4 e = .missing ↔ gap check_7c5832d1aa36_4 e :=
  gap_iff check_7c5832d1aa36_4 e
example : tests check_7c5832d1aa36_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第七条（节选）　县（市、区）人民政府和乡（镇）人民政府应当将村庄建设纳入年度工作目标责任考核。
纳入或列入事项
-/
def check_77217e2e99d3_7 : Rule := ⟨.includeIn "年度工作目标责任考核", "县（市、区）人民政府和乡（镇）人民政府", "村庄建设"⟩
theorem rule_77217e2e99d3_7 (e : Evidence) :
    review check_77217e2e99d3_7 e = .missing ↔ gap check_77217e2e99d3_7 e :=
  gap_iff check_77217e2e99d3_7 e
example : tests check_77217e2e99d3_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二十条（节选）　村庄村口处应当设立体现村庄自然风貌和特色的村名标识。
建立或设立事项
-/
def check_77217e2e99d3_20 : Rule := ⟨.establish, "村庄村口处", "体现村庄自然风貌和特色的村名标识"⟩
theorem rule_77217e2e99d3_20 (e : Evidence) :
    review check_77217e2e99d3_20 e = .missing ↔ gap check_77217e2e99d3_20 e :=
  gap_iff check_77217e2e99d3_20 e
example : tests check_77217e2e99d3_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第五条（节选）　学校应当将气象灾害防御知识纳入教育内容，
纳入或列入事项
-/
def check_f1b305a135e4_5 : Rule := ⟨.includeIn "教育内容", "学校", "气象灾害防御知识"⟩
theorem rule_f1b305a135e4_5 (e : Evidence) :
    review check_f1b305a135e4_5 e = .missing ↔ gap check_f1b305a135e4_5 e :=
  gap_iff check_f1b305a135e4_5 e
example : tests check_f1b305a135e4_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十八条（节选）　新建水利工程在制定建设方案的同时应当制定管理方案，
制定文件
-/
def check_5c1e708df34f_18 : Rule := ⟨.formulate, "新建水利工程在制定建设方案的同时", "管理方案"⟩
theorem rule_5c1e708df34f_18 (e : Evidence) :
    review check_5c1e708df34f_18 e = .missing ↔ gap check_5c1e708df34f_18 e :=
  gap_iff check_5c1e708df34f_18 e
example : tests check_5c1e708df34f_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第八条（节选）　市和县（市、区）人民政府应当将污水处理及再生水回用设施建设纳入城市发展规划。
纳入或列入事项
-/
def check_f0d16e0372f3_8 : Rule := ⟨.includeIn "城市发展规划", "市和县（市、区）人民政府", "污水处理及再生水回用设施建设"⟩
theorem rule_f0d16e0372f3_8 (e : Evidence) :
    review check_f0d16e0372f3_8 e = .missing ↔ gap check_f0d16e0372f3_8 e :=
  gap_iff check_f0d16e0372f3_8 e
example : tests check_f0d16e0372f3_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第十九条（节选）　市和县（市、区）人民政府应当把节约用水工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_f0d16e0372f3_19 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市和县（市、区）人民政府", "节约用水工作"⟩
theorem rule_f0d16e0372f3_19 (e : Evidence) :
    review check_f0d16e0372f3_19 e = .missing ↔ gap check_f0d16e0372f3_19 e :=
  gap_iff check_f0d16e0372f3_19 e
example : tests check_f0d16e0372f3_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第十二条（节选）　消防救援、自然资源和规划、行政审批、住房城乡建设、城管执法、公安机关交通管理等有关部门，应当建立健全信息共享、线索移送、执法协作等工作机制，
建立与健全事项
-/
def check_27c0784fdc5b_12 : Rule := ⟨.both, "消防救援、自然资源和规划、行政审批、住房城乡建设、城管执法、公安机关交通管理等有关部门，", "信息共享、线索移送、执法协作等工作机制"⟩
theorem rule_27c0784fdc5b_12 (e : Evidence) :
    review check_27c0784fdc5b_12 e = .missing ↔ gap check_27c0784fdc5b_12 e :=
  gap_iff check_27c0784fdc5b_12 e
example : tests check_27c0784fdc5b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第六条（节选）　市、县级人民政府应当建立烈士纪念设施保护和管理工作协调机制，
建立或设立事项
-/
def check_25cd46befd3f_6 : Rule := ⟨.establish, "市、县级人民政府", "烈士纪念设施保护和管理工作协调机制"⟩
theorem rule_25cd46befd3f_6 (e : Evidence) :
    review check_25cd46befd3f_6 e = .missing ↔ gap check_25cd46befd3f_6 e :=
  gap_iff check_25cd46befd3f_6 e
example : tests check_25cd46befd3f_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第三十条（节选）　非居民燃气用户还应当建立健全安全管理制度，
建立与健全事项
-/
def check_d2e797ab5d2c_30 : Rule := ⟨.both, "非居民燃气用户还", "安全管理制度"⟩
theorem rule_d2e797ab5d2c_30 (e : Evidence) :
    review check_d2e797ab5d2c_30 e = .missing ↔ gap check_d2e797ab5d2c_30 e :=
  gap_iff check_d2e797ab5d2c_30 e
example : tests check_d2e797ab5d2c_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第二十一条（节选）　市、县级爱卫会应当建立日常防制和集中防制相结合、专业防制和常规防制相结合的工作机制，
建立或设立事项
-/
def check_6106e8ddad70_21 : Rule := ⟨.establish, "市、县级爱卫会", "日常防制和集中防制相结合、专业防制和常规防制相结合的工作机制"⟩
theorem rule_6106e8ddad70_21 (e : Evidence) :
    review check_6106e8ddad70_21 e = .missing ↔ gap check_6106e8ddad70_21 e :=
  gap_iff check_6106e8ddad70_21 e
example : tests check_6106e8ddad70_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第二十二条（节选）　各单位等应当建立日常的病媒生物预防控制制度，
建立或设立事项
-/
def check_6106e8ddad70_22 : Rule := ⟨.establish, "各单位等", "日常的病媒生物预防控制制度"⟩
theorem rule_6106e8ddad70_22 (e : Evidence) :
    review check_6106e8ddad70_22 e = .missing ↔ gap check_6106e8ddad70_22 e :=
  gap_iff check_6106e8ddad70_22 e
example : tests check_6106e8ddad70_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第二十三条（节选）　市、县级爱卫会应当建立健全委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度，
建立与健全事项
-/
def check_6106e8ddad70_23 : Rule := ⟨.both, "市、县级爱卫会", "委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度"⟩
theorem rule_6106e8ddad70_23 (e : Evidence) :
    review check_6106e8ddad70_23 e = .missing ↔ gap check_6106e8ddad70_23 e :=
  gap_iff check_6106e8ddad70_23 e
example : tests check_6106e8ddad70_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第二十九条（节选）　市和相关县级人民政府文化和旅游主管部门应当将磁州窑文化旅游纳入全域旅游专项规划，
纳入或列入事项
-/
def check_d3dc80683c58_29 : Rule := ⟨.includeIn "全域旅游专项规划", "市和相关县级人民政府文化和旅游主管部门", "磁州窑文化旅游"⟩
theorem rule_d3dc80683c58_29 (e : Evidence) :
    review check_d3dc80683c58_29 e = .missing ↔ gap check_d3dc80683c58_29 e :=
  gap_iff check_d3dc80683c58_29 e
example : tests check_d3dc80683c58_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第八条（节选）　职业院校应当建立实习风险责任管理机制，
建立或设立事项
-/
def check_68c7473b2872_8 : Rule := ⟨.establish, "职业院校", "实习风险责任管理机制"⟩
theorem rule_68c7473b2872_8 (e : Evidence) :
    review check_68c7473b2872_8 e = .missing ↔ gap check_68c7473b2872_8 e :=
  gap_iff check_68c7473b2872_8 e
example : tests check_68c7473b2872_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十条（节选）　市、县级人民政府应当建立见义勇为人身意外伤害无记名保险和获得见义勇为称号的人员大病医疗保险等制度。
建立或设立事项
-/
def check_4c1e339b97ca_20 : Rule := ⟨.establish, "市、县级人民政府", "见义勇为人身意外伤害无记名保险和获得见义勇为称号的人员大病医疗保险等制度"⟩
theorem rule_4c1e339b97ca_20 (e : Evidence) :
    review check_4c1e339b97ca_20 e = .missing ↔ gap check_4c1e339b97ca_20 e :=
  gap_iff check_4c1e339b97ca_20 e
example : tests check_4c1e339b97ca_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第十三条（节选）　县级人民政府及其有关部门、乡镇人民政府、街道办事处应当建立健全本行政区域内跃峰渠保洁责任制和保洁常态化巡查制度，
建立与健全事项
-/
def check_caa4d2abf55d_13 : Rule := ⟨.both, "县级人民政府及其有关部门、乡镇人民政府、街道办事处", "本行政区域内跃峰渠保洁责任制和保洁常态化巡查制度"⟩
theorem rule_caa4d2abf55d_13 (e : Evidence) :
    review check_caa4d2abf55d_13 e = .missing ↔ gap check_caa4d2abf55d_13 e :=
  gap_iff check_caa4d2abf55d_13 e
example : tests check_caa4d2abf55d_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第十三条（节选）　其他部门和单位应当制定防洪的自保预案。
制定文件
-/
def check_2870ed6439a8_13 : Rule := ⟨.formulate, "其他部门和单位", "防洪的自保预案"⟩
theorem rule_2870ed6439a8_13 (e : Evidence) :
    review check_2870ed6439a8_13 e = .missing ↔ gap check_2870ed6439a8_13 e :=
  gap_iff check_2870ed6439a8_13 e
example : tests check_2870ed6439a8_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二十二条（节选）　超过现状防洪标准、涉及防洪安全的重大建设项目，建设单位应当编制防洪影响评价报告，
编制文件
-/
def check_2870ed6439a8_22 : Rule := ⟨.compile, "超过现状防洪标准、涉及防洪安全的重大建设项目，建设单位", "防洪影响评价报告"⟩
theorem rule_2870ed6439a8_22 (e : Evidence) :
    review check_2870ed6439a8_22 e = .missing ↔ gap check_2870ed6439a8_22 e :=
  gap_iff check_2870ed6439a8_22 e
example : tests check_2870ed6439a8_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二十六条（节选）　市和县（市）、区防汛指挥机构和有关部门应当建立健全汛情、灾情报告制度。
建立与健全事项
-/
def check_2870ed6439a8_26 : Rule := ⟨.both, "市和县（市）、区防汛指挥机构和有关部门", "汛情、灾情报告制度"⟩
theorem rule_2870ed6439a8_26 (e : Evidence) :
    review check_2870ed6439a8_26 e = .missing ↔ gap check_2870ed6439a8_26 e :=
  gap_iff check_2870ed6439a8_26 e
example : tests check_2870ed6439a8_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第十四条（节选）　国有公司、企业应当建立和完善以厂务公开为基本要求、职工代表大会为基本形式的民主管理、民主监督制度，
建立与健全事项
-/
def check_a6cfcb8bb40d_14 : Rule := ⟨.both, "国有公司、企业", "以厂务公开为基本要求、职工代表大会为基本形式的民主管理、民主监督制度"⟩
theorem rule_a6cfcb8bb40d_14 (e : Evidence) :
    review check_a6cfcb8bb40d_14 e = .missing ↔ gap check_a6cfcb8bb40d_14 e :=
  gap_iff check_a6cfcb8bb40d_14 e
example : tests check_a6cfcb8bb40d_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
