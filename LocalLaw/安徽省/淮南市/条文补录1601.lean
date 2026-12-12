import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第四条（节选）　市、县（区）人民政府应当将中小学校、幼儿园的规划建设纳入国民经济与社会发展规划、城乡总体规划和土地利用总体规划。
纳入或列入事项
-/
def check_1ac784f9fbd1_4 : Rule := ⟨.includeIn "国民经济与社会发展规划、城乡总体规划和土地利用总体规划", "市、县（区）人民政府", "中小学校、幼儿园的规划建设"⟩
theorem rule_1ac784f9fbd1_4 (e : Evidence) :
    review check_1ac784f9fbd1_4 e = .missing ↔ gap check_1ac784f9fbd1_4 e :=
  gap_iff check_1ac784f9fbd1_4 e
example : tests check_1ac784f9fbd1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第四条（节选）　市和县、区人民政府应当把提高产品质量工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_59c390957df4_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县、区人民政府", "提高产品质量工作"⟩
theorem rule_59c390957df4_4 (e : Evidence) :
    review check_59c390957df4_4 e = .missing ↔ gap check_59c390957df4_4 e :=
  gap_iff check_59c390957df4_4 e
example : tests check_59c390957df4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第十一条（节选）　公共资源交易中心应当建立网络信息平台，
建立或设立事项
-/
def check_ce3e65f7da7d_11 : Rule := ⟨.establish, "公共资源交易中心", "网络信息平台"⟩
theorem rule_ce3e65f7da7d_11 (e : Evidence) :
    review check_ce3e65f7da7d_11 e = .missing ↔ gap check_ce3e65f7da7d_11 e :=
  gap_iff check_ce3e65f7da7d_11 e
example : tests check_ce3e65f7da7d_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第二十八条（节选）　公共资源交易中心应当建立健全公共资源交易档案管理制度，
建立与健全事项
-/
def check_ce3e65f7da7d_28 : Rule := ⟨.both, "公共资源交易中心", "公共资源交易档案管理制度"⟩
theorem rule_ce3e65f7da7d_28 (e : Evidence) :
    review check_ce3e65f7da7d_28 e = .missing ↔ gap check_ce3e65f7da7d_28 e :=
  gap_iff check_ce3e65f7da7d_28 e
example : tests check_ce3e65f7da7d_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第四条（节选）　市和县、区人民政府应当将公园的规划、建设、保护和管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_418d09fd4e43_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县、区人民政府", "公园的规划、建设、保护和管理"⟩
theorem rule_418d09fd4e43_4 (e : Evidence) :
    review check_418d09fd4e43_4 e = .missing ↔ gap check_418d09fd4e43_4 e :=
  gap_iff check_418d09fd4e43_4 e
example : tests check_418d09fd4e43_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第十六条（节选）　市、县、镇人民政府应当制定近期建设规划，
制定文件
-/
def check_52f23aa4c87d_16 : Rule := ⟨.formulate, "市、县、镇人民政府", "近期建设规划"⟩
theorem rule_52f23aa4c87d_16 (e : Evidence) :
    review check_52f23aa4c87d_16 e = .missing ↔ gap check_52f23aa4c87d_16 e :=
  gap_iff check_52f23aa4c87d_16 e
example : tests check_52f23aa4c87d_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第四条（节选）　市、县人民政府应当将城市供水事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_62594e7cd1ca_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县人民政府", "城市供水事业"⟩
theorem rule_62594e7cd1ca_4 (e : Evidence) :
    review check_62594e7cd1ca_4 e = .missing ↔ gap check_62594e7cd1ca_4 e :=
  gap_iff check_62594e7cd1ca_4 e
example : tests check_62594e7cd1ca_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第二十一条（节选）　市城市建设档案管理机构应当建立健全城市建设档案的保护、利用等制度，
建立与健全事项
-/
def check_55060b2510ec_21 : Rule := ⟨.both, "市城市建设档案管理机构", "城市建设档案的保护、利用等制度"⟩
theorem rule_55060b2510ec_21 (e : Evidence) :
    review check_55060b2510ec_21 e = .missing ↔ gap check_55060b2510ec_21 e :=
  gap_iff check_55060b2510ec_21 e
example : tests check_55060b2510ec_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第七条（节选）　市、区人民政府应当将城市管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_46977e581c83_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "城市管理工作"⟩
theorem rule_46977e581c83_7 (e : Evidence) :
    review check_46977e581c83_7 e = .missing ↔ gap check_46977e581c83_7 e :=
  gap_iff check_46977e581c83_7 e
example : tests check_46977e581c83_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第十六条（节选）　城市管理行政执法部门应当建立和完善城市管理行政执法日常巡查机制，
建立与健全事项
-/
def check_d5683fd7101c_16 : Rule := ⟨.both, "城市管理行政执法部门", "城市管理行政执法日常巡查机制"⟩
theorem rule_d5683fd7101c_16 (e : Evidence) :
    review check_d5683fd7101c_16 e = .missing ↔ gap check_d5683fd7101c_16 e :=
  gap_iff check_d5683fd7101c_16 e
example : tests check_d5683fd7101c_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第四条（节选）　市和县、区人民政府应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_108a9d5d5014_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县、区人民政府", "城市绿化建设"⟩
theorem rule_108a9d5d5014_4 (e : Evidence) :
    review check_108a9d5d5014_4 e = .missing ↔ gap check_108a9d5d5014_4 e :=
  gap_iff check_108a9d5d5014_4 e
example : tests check_108a9d5d5014_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第五条（节选）　市、县（区）人民政府应当将学前教育机构建设纳入城乡建设、新农村建设规划，
纳入或列入事项
-/
def check_ce006ee71984_5 : Rule := ⟨.includeIn "城乡建设、新农村建设规划", "市、县（区）人民政府", "学前教育机构建设"⟩
theorem rule_ce006ee71984_5 (e : Evidence) :
    review check_ce006ee71984_5 e = .missing ↔ gap check_ce006ee71984_5 e :=
  gap_iff check_ce006ee71984_5 e
example : tests check_ce006ee71984_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第七条（节选）　市、县（区）人民政府应当建立健全公办学前教育资产管理制度，
建立与健全事项
-/
def check_ce006ee71984_7 : Rule := ⟨.both, "市、县（区）人民政府", "公办学前教育资产管理制度"⟩
theorem rule_ce006ee71984_7 (e : Evidence) :
    review check_ce006ee71984_7 e = .missing ↔ gap check_ce006ee71984_7 e :=
  gap_iff check_ce006ee71984_7 e
example : tests check_ce006ee71984_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第二十四条（节选）　市、县（区）教育行政部门、学前教育机构应当制定学前教育师资队伍的培养和培训计划，
制定文件
-/
def check_ce006ee71984_24 : Rule := ⟨.formulate, "市、县（区）教育行政部门、学前教育机构", "学前教育师资队伍的培养和培训计划"⟩
theorem rule_ce006ee71984_24 (e : Evidence) :
    review check_ce006ee71984_24 e = .missing ↔ gap check_ce006ee71984_24 e :=
  gap_iff check_ce006ee71984_24 e
example : tests check_ce006ee71984_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第八条（节选）　城乡建设行政主管部门、市政设施管理机构应当建立突发事件的应急处置机制。
建立或设立事项
-/
def check_060a05c4725d_8 : Rule := ⟨.establish, "城乡建设行政主管部门、市政设施管理机构", "突发事件的应急处置机制"⟩
theorem rule_060a05c4725d_8 (e : Evidence) :
    review check_060a05c4725d_8 e = .missing ↔ gap check_060a05c4725d_8 e :=
  gap_iff check_060a05c4725d_8 e
example : tests check_060a05c4725d_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第四条（节选）　市和县、区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8331c10064b1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县、区人民政府", "文明行为促进工作"⟩
theorem rule_8331c10064b1_4 (e : Evidence) :
    review check_8331c10064b1_4 e = .missing ↔ gap check_8331c10064b1_4 e :=
  gap_iff check_8331c10064b1_4 e
example : tests check_8331c10064b1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十七条（节选）　市和县、区人民政府应当建立健全文明行为表彰奖励制度。
建立与健全事项
-/
def check_8331c10064b1_17 : Rule := ⟨.both, "市和县、区人民政府", "文明行为表彰奖励制度"⟩
theorem rule_8331c10064b1_17 (e : Evidence) :
    review check_8331c10064b1_17 e = .missing ↔ gap check_8331c10064b1_17 e :=
  gap_iff check_8331c10064b1_17 e
example : tests check_8331c10064b1_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十八条（节选）　市和县、区人民政府应当建立健全道德模范等文明行为先进人物的困难帮扶制度。
建立与健全事项
-/
def check_8331c10064b1_18 : Rule := ⟨.both, "市和县、区人民政府", "道德模范等文明行为先进人物的困难帮扶制度"⟩
theorem rule_8331c10064b1_18 (e : Evidence) :
    review check_8331c10064b1_18 e = .missing ↔ gap check_8331c10064b1_18 e :=
  gap_iff check_8331c10064b1_18 e
example : tests check_8331c10064b1_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第二十七条（节选）　市和县、区人民政府应当将文明行为促进工作经费纳入财政预算，
纳入或列入事项
-/
def check_8331c10064b1_27 : Rule := ⟨.includeIn "财政预算", "市和县、区人民政府", "文明行为促进工作经费"⟩
theorem rule_8331c10064b1_27 (e : Evidence) :
    review check_8331c10064b1_27 e = .missing ↔ gap check_8331c10064b1_27 e :=
  gap_iff check_8331c10064b1_27 e
example : tests check_8331c10064b1_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第二十九条（节选）　行政执法部门之间应当建立信息共享和执法合作机制。
建立或设立事项
-/
def check_8331c10064b1_29 : Rule := ⟨.establish, "行政执法部门之间", "信息共享和执法合作机制"⟩
theorem rule_8331c10064b1_29 (e : Evidence) :
    review check_8331c10064b1_29 e = .missing ↔ gap check_8331c10064b1_29 e :=
  gap_iff check_8331c10064b1_29 e
example : tests check_8331c10064b1_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第三条（节选）　市和县、区人民政府应当将机动车和非道路移动机械排放污染防治工作纳入环境保护规划，
纳入或列入事项
-/
def check_f7d4b1485ddf_3 : Rule := ⟨.includeIn "环境保护规划", "市和县、区人民政府", "机动车和非道路移动机械排放污染防治工作"⟩
theorem rule_f7d4b1485ddf_3 (e : Evidence) :
    review check_f7d4b1485ddf_3 e = .missing ↔ gap check_f7d4b1485ddf_3 e :=
  gap_iff check_f7d4b1485ddf_3 e
example : tests check_f7d4b1485ddf_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十三条（节选）　公安机关交通管理部门、农业农村管理部门和城市管理部门应当建立拖拉机登记管理等信息交换机制。
建立或设立事项
-/
def check_f7d4b1485ddf_13 : Rule := ⟨.establish, "公安机关交通管理部门、农业农村管理部门和城市管理部门", "拖拉机登记管理等信息交换机制"⟩
theorem rule_f7d4b1485ddf_13 (e : Evidence) :
    review check_f7d4b1485ddf_13 e = .missing ↔ gap check_f7d4b1485ddf_13 e :=
  gap_iff check_f7d4b1485ddf_13 e
example : tests check_f7d4b1485ddf_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十七条（节选）　市生态环境行政主管部门应当建立非道路移动机械信息管理平台，
建立或设立事项
-/
def check_f7d4b1485ddf_17 : Rule := ⟨.establish, "市生态环境行政主管部门", "非道路移动机械信息管理平台"⟩
theorem rule_f7d4b1485ddf_17 (e : Evidence) :
    review check_f7d4b1485ddf_17 e = .missing ↔ gap check_f7d4b1485ddf_17 e :=
  gap_iff check_f7d4b1485ddf_17 e
example : tests check_f7d4b1485ddf_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第三条（节选）　国家机关、企业事业单位、社会团体、基层自治组织和其他组织应当将法治宣传教育列入工作计划，
纳入或列入事项
-/
def check_ab71613475ed_3 : Rule := ⟨.includeIn "工作计划", "国家机关、企业事业单位、社会团体、基层自治组织和其他组织", "法治宣传教育"⟩
theorem rule_ab71613475ed_3 (e : Evidence) :
    review check_ab71613475ed_3 e = .missing ↔ gap check_ab71613475ed_3 e :=
  gap_iff check_ab71613475ed_3 e
example : tests check_ab71613475ed_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第十七条（节选）　人民法院应当建立法官以案释法制度，
建立或设立事项
-/
def check_ab71613475ed_17 : Rule := ⟨.establish, "人民法院", "法官以案释法制度"⟩
theorem rule_ab71613475ed_17 (e : Evidence) :
    review check_ab71613475ed_17 e = .missing ↔ gap check_ab71613475ed_17 e :=
  gap_iff check_ab71613475ed_17 e
example : tests check_ab71613475ed_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第四条（节选）　市和县、区人民政府应当建立健全淮南牛肉汤产业发展工作机制，
建立与健全事项
-/
def check_ee3e9f77467a_4 : Rule := ⟨.both, "市和县、区人民政府", "淮南牛肉汤产业发展工作机制"⟩
theorem rule_ee3e9f77467a_4 (e : Evidence) :
    review check_ee3e9f77467a_4 e = .missing ↔ gap check_ee3e9f77467a_4 e :=
  gap_iff check_ee3e9f77467a_4 e
example : tests check_ee3e9f77467a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第八条（节选）　机关、社会团体、企业事业单位和其他组织应当建立卫生管理制度，
建立或设立事项
-/
def check_0af7a851c4f7_8 : Rule := ⟨.establish, "机关、社会团体、企业事业单位和其他组织", "卫生管理制度"⟩
theorem rule_0af7a851c4f7_8 (e : Evidence) :
    review check_0af7a851c4f7_8 e = .missing ↔ gap check_0af7a851c4f7_8 e :=
  gap_iff check_0af7a851c4f7_8 e
example : tests check_0af7a851c4f7_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第二十二条（节选）　机关、社会团体、企业事业单位和其他组织应当建立日常病媒生物预防控制制度，
建立或设立事项
-/
def check_0af7a851c4f7_22 : Rule := ⟨.establish, "机关、社会团体、企业事业单位和其他组织", "日常病媒生物预防控制制度"⟩
theorem rule_0af7a851c4f7_22 (e : Evidence) :
    review check_0af7a851c4f7_22 e = .missing ↔ gap check_0af7a851c4f7_22 e :=
  gap_iff check_0af7a851c4f7_22 e
example : tests check_0af7a851c4f7_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第二十六条（节选）　爱卫会应当建立投诉举报制度，
建立或设立事项
-/
def check_0af7a851c4f7_26 : Rule := ⟨.establish, "爱卫会", "投诉举报制度"⟩
theorem rule_0af7a851c4f7_26 (e : Evidence) :
    review check_0af7a851c4f7_26 e = .missing ↔ gap check_0af7a851c4f7_26 e :=
  gap_iff check_0af7a851c4f7_26 e
example : tests check_0af7a851c4f7_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第四条（节选）　市人民政府应当编制科技创新发展专项规划，
编制文件
-/
def check_f6f7d46389e4_4 : Rule := ⟨.compile, "市人民政府", "科技创新发展专项规划"⟩
theorem rule_f6f7d46389e4_4 (e : Evidence) :
    review check_f6f7d46389e4_4 e = .missing ↔ gap check_f6f7d46389e4_4 e :=
  gap_iff check_f6f7d46389e4_4 e
example : tests check_f6f7d46389e4_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第十条（节选）　市科学技术行政部门应当将知识产权申请量纳入财政资金支持的市级科技计划项目验收内容。
纳入或列入事项
-/
def check_f6f7d46389e4_10 : Rule := ⟨.includeIn "财政资金支持的市级科技计划项目验收内容", "市科学技术行政部门", "知识产权申请量"⟩
theorem rule_f6f7d46389e4_10 (e : Evidence) :
    review check_f6f7d46389e4_10 e = .missing ↔ gap check_f6f7d46389e4_10 e :=
  gap_iff check_f6f7d46389e4_10 e
example : tests check_f6f7d46389e4_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第五条（节选）　学校应当将道路交通安全教育纳入法制教育的内容，
纳入或列入事项
-/
def check_1310f342a142_5 : Rule := ⟨.includeIn "法制教育的内容", "学校", "道路交通安全教育"⟩
theorem rule_1310f342a142_5 (e : Evidence) :
    review check_1310f342a142_5 e = .missing ↔ gap check_1310f342a142_5 e :=
  gap_iff check_1310f342a142_5 e
example : tests check_1310f342a142_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第四十三条（节选）　市、县（区）人民政府应当制定自然灾害、环境污染以及其他影响道路交通安全的突发事件的应急预案。
制定文件
-/
def check_1310f342a142_43 : Rule := ⟨.formulate, "市、县（区）人民政府", "自然灾害、环境污染以及其他影响道路交通安全的突发事件的应急预案"⟩
theorem rule_1310f342a142_43 (e : Evidence) :
    review check_1310f342a142_43 e = .missing ↔ gap check_1310f342a142_43 e :=
  gap_iff check_1310f342a142_43 e
example : tests check_1310f342a142_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
