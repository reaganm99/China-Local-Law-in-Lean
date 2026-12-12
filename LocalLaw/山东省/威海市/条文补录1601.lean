import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第四条（节选）　市、区（县级市）人民政府应当将传统村落保护经费列入本级财政预算，
纳入或列入事项
-/
def check_820066c043cf_4 : Rule := ⟨.includeIn "本级财政预算", "市、区（县级市）人民政府", "传统村落保护经费"⟩
theorem rule_820066c043cf_4 (e : Evidence) :
    review check_820066c043cf_4 e = .missing ↔ gap check_820066c043cf_4 e :=
  gap_iff check_820066c043cf_4 e
example : tests check_820066c043cf_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第二十一条（节选）　刘公岛管理机构应当建立严格的供用电设施设备和用电线路安全检查制度，
建立或设立事项
-/
def check_c4c35e0d212c_21 : Rule := ⟨.establish, "刘公岛管理机构", "严格的供用电设施设备和用电线路安全检查制度"⟩
theorem rule_c4c35e0d212c_21 (e : Evidence) :
    review check_c4c35e0d212c_21 e = .missing ↔ gap check_c4c35e0d212c_21 e :=
  gap_iff check_c4c35e0d212c_21 e
example : tests check_c4c35e0d212c_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第二十三条（节选）　岛上应当建立标准化污水处理系统，
建立或设立事项
-/
def check_c4c35e0d212c_23 : Rule := ⟨.establish, "岛上", "标准化污水处理系统"⟩
theorem rule_c4c35e0d212c_23 (e : Evidence) :
    review check_c4c35e0d212c_23 e = .missing ↔ gap check_c4c35e0d212c_23 e :=
  gap_iff check_c4c35e0d212c_23 e
example : tests check_c4c35e0d212c_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第五条（节选）　市、区（县级市）人民政府应当将危险废物管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_95c2a9fe0e96_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县级市）人民政府", "危险废物管理工作"⟩
theorem rule_95c2a9fe0e96_5 (e : Evidence) :
    review check_95c2a9fe0e96_5 e = .missing ↔ gap check_95c2a9fe0e96_5 e :=
  gap_iff check_95c2a9fe0e96_5 e
example : tests check_95c2a9fe0e96_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第二十八条（节选）　机动车及船舶制造、维修企业，应当建立健全危险废物管理制度，
建立与健全事项
-/
def check_95c2a9fe0e96_28 : Rule := ⟨.both, "机动车及船舶制造、维修企业，", "危险废物管理制度"⟩
theorem rule_95c2a9fe0e96_28 (e : Evidence) :
    review check_95c2a9fe0e96_28 e = .missing ↔ gap check_95c2a9fe0e96_28 e :=
  gap_iff check_95c2a9fe0e96_28 e
example : tests check_95c2a9fe0e96_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第四条（节选）　市、区（县级市）人民政府应当将城乡供水安全纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0aad0ee87cbc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县级市）人民政府", "城乡供水安全"⟩
theorem rule_0aad0ee87cbc_4 (e : Evidence) :
    review check_0aad0ee87cbc_4 e = .missing ↔ gap check_0aad0ee87cbc_4 e :=
  gap_iff check_0aad0ee87cbc_4 e
example : tests check_0aad0ee87cbc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十二条（节选）　市、区（县级市）人民政府应当制定扶持会展产业发展的政策措施，
制定文件
-/
def check_7ab13944d29f_42 : Rule := ⟨.formulate, "市、区（县级市）人民政府", "扶持会展产业发展的政策措施"⟩
theorem rule_7ab13944d29f_42 (e : Evidence) :
    review check_7ab13944d29f_42 e = .missing ↔ gap check_7ab13944d29f_42 e :=
  gap_iff check_7ab13944d29f_42 e
example : tests check_7ab13944d29f_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第四条（节选）　市、区（县级市）人民政府应当将居民养老服务保障纳入国民经济和社会发展规划、年度计划以及财政预算，
纳入或列入事项
-/
def check_f9d788f9021c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划以及财政预算", "市、区（县级市）人民政府", "居民养老服务保障"⟩
theorem rule_f9d788f9021c_4 (e : Evidence) :
    review check_f9d788f9021c_4 e = .missing ↔ gap check_f9d788f9021c_4 e :=
  gap_iff check_f9d788f9021c_4 e
example : tests check_f9d788f9021c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第六条（节选）　市、区（县级市）人民政府应当将老年教育纳入终身教育体系。
纳入或列入事项
-/
def check_f9d788f9021c_6 : Rule := ⟨.includeIn "终身教育体系", "市、区（县级市）人民政府", "老年教育"⟩
theorem rule_f9d788f9021c_6 (e : Evidence) :
    review check_f9d788f9021c_6 e = .missing ↔ gap check_f9d788f9021c_6 e :=
  gap_iff check_f9d788f9021c_6 e
example : tests check_f9d788f9021c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十条（节选）　镇人民政府、街道办事处应当将农村养老服务设施纳入农村公共服务设施统一规划，
纳入或列入事项
-/
def check_f9d788f9021c_10 : Rule := ⟨.includeIn "农村公共服务设施统一规划", "镇人民政府、街道办事处", "农村养老服务设施"⟩
theorem rule_f9d788f9021c_10 (e : Evidence) :
    review check_f9d788f9021c_10 e = .missing ↔ gap check_f9d788f9021c_10 e :=
  gap_iff check_f9d788f9021c_10 e
example : tests check_f9d788f9021c_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十一条（节选）　市、区（县级市）人民政府应当将养老服务设施建设用地纳入国土空间规划和年度用地计划。
纳入或列入事项
-/
def check_f9d788f9021c_11 : Rule := ⟨.includeIn "国土空间规划和年度用地计划", "市、区（县级市）人民政府", "养老服务设施建设用地"⟩
theorem rule_f9d788f9021c_11 (e : Evidence) :
    review check_f9d788f9021c_11 e = .missing ↔ gap check_f9d788f9021c_11 e :=
  gap_iff check_f9d788f9021c_11 e
example : tests check_f9d788f9021c_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第四十五条（节选）　市、区（县级市）民政部门应当建立养老机构诚信档案，
建立或设立事项
-/
def check_f9d788f9021c_45 : Rule := ⟨.establish, "市、区（县级市）民政部门", "养老机构诚信档案"⟩
theorem rule_f9d788f9021c_45 (e : Evidence) :
    review check_f9d788f9021c_45 e = .missing ↔ gap check_f9d788f9021c_45 e :=
  gap_iff check_f9d788f9021c_45 e
example : tests check_f9d788f9021c_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第十九条（节选）　山体保护责任主体应当建立健全保护制度，
建立与健全事项
-/
def check_59c3e7be575d_19 : Rule := ⟨.both, "山体保护责任主体", "保护制度"⟩
theorem rule_59c3e7be575d_19 (e : Evidence) :
    review check_59c3e7be575d_19 e = .missing ↔ gap check_59c3e7be575d_19 e :=
  gap_iff check_59c3e7be575d_19 e
example : tests check_59c3e7be575d_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第四条（节选）　市人民政府应当建立气瓶信息追溯平台，
建立或设立事项
-/
def check_1dd54055c470_4 : Rule := ⟨.establish, "市人民政府", "气瓶信息追溯平台"⟩
theorem rule_1dd54055c470_4 (e : Evidence) :
    review check_1dd54055c470_4 e = .missing ↔ gap check_1dd54055c470_4 e :=
  gap_iff check_1dd54055c470_4 e
example : tests check_1dd54055c470_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第八条（节选）　从事气瓶充装、检验和瓶装气体销售、储存、运输活动的单位，应当建立健全气瓶安全事故应急预案，
建立与健全事项
-/
def check_1dd54055c470_8 : Rule := ⟨.both, "从事气瓶充装、检验和瓶装气体销售、储存、运输活动的单位，", "气瓶安全事故应急预案"⟩
theorem rule_1dd54055c470_8 (e : Evidence) :
    review check_1dd54055c470_8 e = .missing ↔ gap check_1dd54055c470_8 e :=
  gap_iff check_1dd54055c470_8 e
example : tests check_1dd54055c470_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第二十九条（节选）　使用瓶装气体的非居民用户，应当建立健全安全管理制度，
建立与健全事项
-/
def check_1dd54055c470_29 : Rule := ⟨.both, "使用瓶装气体的非居民用户，", "安全管理制度"⟩
theorem rule_1dd54055c470_29 (e : Evidence) :
    review check_1dd54055c470_29 e = .missing ↔ gap check_1dd54055c470_29 e :=
  gap_iff check_1dd54055c470_29 e
example : tests check_1dd54055c470_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四条（节选）　市、区（县级市）人民政府应当将海上交通安全管理工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_8fc48d1f0467_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、区（县级市）人民政府", "海上交通安全管理工作"⟩
theorem rule_8fc48d1f0467_4 (e : Evidence) :
    review check_8fc48d1f0467_4 e = .missing ↔ gap check_8fc48d1f0467_4 e :=
  gap_iff check_8fc48d1f0467_4 e
example : tests check_8fc48d1f0467_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第五条（节选）　市、区（县级市）人民政府应当建立海上交通安全管理联席会议制度，
建立或设立事项
-/
def check_8fc48d1f0467_5 : Rule := ⟨.establish, "市、区（县级市）人民政府", "海上交通安全管理联席会议制度"⟩
theorem rule_8fc48d1f0467_5 (e : Evidence) :
    review check_8fc48d1f0467_5 e = .missing ↔ gap check_8fc48d1f0467_5 e :=
  gap_iff check_8fc48d1f0467_5 e
example : tests check_8fc48d1f0467_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第五条（节选）　市、区（县级市）人民政府应当将海岸带保护、利用与管理纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_329ec2c4b1d8_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、区（县级市）人民政府", "海岸带保护、利用与管理"⟩
theorem rule_329ec2c4b1d8_5 (e : Evidence) :
    review check_329ec2c4b1d8_5 e = .missing ↔ gap check_329ec2c4b1d8_5 e :=
  gap_iff check_329ec2c4b1d8_5 e
example : tests check_329ec2c4b1d8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第七条（节选）　市、区（县级市）人民政府应当建立海岸带状况动态监测检查制度，
建立或设立事项
-/
def check_329ec2c4b1d8_7 : Rule := ⟨.establish, "市、区（县级市）人民政府", "海岸带状况动态监测检查制度"⟩
theorem rule_329ec2c4b1d8_7 (e : Evidence) :
    review check_329ec2c4b1d8_7 e = .missing ↔ gap check_329ec2c4b1d8_7 e :=
  gap_iff check_329ec2c4b1d8_7 e
example : tests check_329ec2c4b1d8_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第十二条（节选）　市、区（县级市）人民政府应当建立多元化投入机制，
建立或设立事项
-/
def check_d5cae19aab85_12 : Rule := ⟨.establish, "市、区（县级市）人民政府", "多元化投入机制"⟩
theorem rule_d5cae19aab85_12 (e : Evidence) :
    review check_d5cae19aab85_12 e = .missing ↔ gap check_d5cae19aab85_12 e :=
  gap_iff check_d5cae19aab85_12 e
example : tests check_d5cae19aab85_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第六条（节选）　环境卫生、物业服务、餐饮住宿、商业零售、快递服务、再生资源回收利用等相关行业协会，应当制定行业自律规范，
制定文件
-/
def check_4bcd00716b3e_6 : Rule := ⟨.formulate, "环境卫生、物业服务、餐饮住宿、商业零售、快递服务、再生资源回收利用等相关行业协会，", "行业自律规范"⟩
theorem rule_4bcd00716b3e_6 (e : Evidence) :
    review check_4bcd00716b3e_6 e = .missing ↔ gap check_4bcd00716b3e_6 e :=
  gap_iff check_4bcd00716b3e_6 e
example : tests check_4bcd00716b3e_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十条（节选）　市、区（县级市）人民政府应当编制水资源保护和利用规划，
编制文件
-/
def check_a351da003a05_20 : Rule := ⟨.compile, "市、区（县级市）人民政府", "水资源保护和利用规划"⟩
theorem rule_a351da003a05_20 (e : Evidence) :
    review check_a351da003a05_20 e = .missing ↔ gap check_a351da003a05_20 e :=
  gap_iff check_a351da003a05_20 e
example : tests check_a351da003a05_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十二条（节选）　市、县级市人民政府应当制定完善海岸带、山体和水体保护专项规划，
制定文件
-/
def check_a351da003a05_22 : Rule := ⟨.formulate, "市、县级市人民政府", "完善海岸带、山体和水体保护专项规划"⟩
theorem rule_a351da003a05_22 (e : Evidence) :
    review check_a351da003a05_22 e = .missing ↔ gap check_a351da003a05_22 e :=
  gap_iff check_a351da003a05_22 e
example : tests check_a351da003a05_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十二条（节选）　市、区（县级市）人民政府应当建立城市综合管理平台，
建立或设立事项
-/
def check_a351da003a05_32 : Rule := ⟨.establish, "市、区（县级市）人民政府", "城市综合管理平台"⟩
theorem rule_a351da003a05_32 (e : Evidence) :
    review check_a351da003a05_32 e = .missing ↔ gap check_a351da003a05_32 e :=
  gap_iff check_a351da003a05_32 e
example : tests check_a351da003a05_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十四条（节选）　全民健身设施所在场所的管理单位应当制定设施的使用、安全和卫生等管理制度，
制定文件
-/
def check_a351da003a05_44 : Rule := ⟨.formulate, "全民健身设施所在场所的管理单位", "设施的使用、安全和卫生等管理制度"⟩
theorem rule_a351da003a05_44 (e : Evidence) :
    review check_a351da003a05_44 e = .missing ↔ gap check_a351da003a05_44 e :=
  gap_iff check_a351da003a05_44 e
example : tests check_a351da003a05_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十二条（节选）　区、县级市人民政府应当制定邻里中心建设规划，
制定文件
-/
def check_a351da003a05_62 : Rule := ⟨.formulate, "区、县级市人民政府", "邻里中心建设规划"⟩
theorem rule_a351da003a05_62 (e : Evidence) :
    review check_a351da003a05_62 e = .missing ↔ gap check_a351da003a05_62 e :=
  gap_iff check_a351da003a05_62 e
example : tests check_a351da003a05_62 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十五条（节选）　市、区（县级市）人民政府应当建立健全保障公众参与精致城市建设的体制和机制，
建立与健全事项
-/
def check_a351da003a05_75 : Rule := ⟨.both, "市、区（县级市）人民政府", "保障公众参与精致城市建设的体制和机制"⟩
theorem rule_a351da003a05_75 (e : Evidence) :
    review check_a351da003a05_75 e = .missing ↔ gap check_a351da003a05_75 e :=
  gap_iff check_a351da003a05_75 e
example : tests check_a351da003a05_75 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十六条（节选）　市、县级市人民政府应当建立城市体检评估制度，
建立或设立事项
-/
def check_a351da003a05_76 : Rule := ⟨.establish, "市、县级市人民政府", "城市体检评估制度"⟩
theorem rule_a351da003a05_76 (e : Evidence) :
    review check_a351da003a05_76 e = .missing ↔ gap check_a351da003a05_76 e :=
  gap_iff check_a351da003a05_76 e
example : tests check_a351da003a05_76 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四条（节选）　市、区（县级市）人民政府应当把节水工作纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_96c2df1d4fe3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市、区（县级市）人民政府", "节水工作"⟩
theorem rule_96c2df1d4fe3_4 (e : Evidence) :
    review check_96c2df1d4fe3_4 e = .missing ↔ gap check_96c2df1d4fe3_4 e :=
  gap_iff check_96c2df1d4fe3_4 e
example : tests check_96c2df1d4fe3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第十九条（节选）　市、区（县级市）人民政府应当将地热水、矿泉水纳入矿产资源规划，
纳入或列入事项
-/
def check_96c2df1d4fe3_19 : Rule := ⟨.includeIn "矿产资源规划", "市、区（县级市）人民政府", "地热水、矿泉水"⟩
theorem rule_96c2df1d4fe3_19 (e : Evidence) :
    review check_96c2df1d4fe3_19 e = .missing ↔ gap check_96c2df1d4fe3_19 e :=
  gap_iff check_96c2df1d4fe3_19 e
example : tests check_96c2df1d4fe3_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第二十二条（节选）　新建、改建、扩建建设项目，应当制定节水措施方案，
制定文件
-/
def check_96c2df1d4fe3_22 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，", "节水措施方案"⟩
theorem rule_96c2df1d4fe3_22 (e : Evidence) :
    review check_96c2df1d4fe3_22 e = .missing ↔ gap check_96c2df1d4fe3_22 e :=
  gap_iff check_96c2df1d4fe3_22 e
example : tests check_96c2df1d4fe3_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第二十七条（节选）　市、区（县级市）人民政府应当建立健全饮用水保护专项补偿机制。
建立与健全事项
-/
def check_ccbaa8488601_27 : Rule := ⟨.both, "市、区（县级市）人民政府", "饮用水保护专项补偿机制"⟩
theorem rule_ccbaa8488601_27 (e : Evidence) :
    review check_ccbaa8488601_27 e = .missing ↔ gap check_ccbaa8488601_27 e :=
  gap_iff check_ccbaa8488601_27 e
example : tests check_ccbaa8488601_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
