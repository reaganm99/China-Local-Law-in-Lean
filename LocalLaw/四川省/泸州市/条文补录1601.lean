import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第五条（节选）　市、区人民政府应当将山体保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_351d3dfb8959_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "山体保护工作"⟩
theorem rule_351d3dfb8959_5 (e : Evidence) :
    review check_351d3dfb8959_5 e = .missing ↔ gap check_351d3dfb8959_5 e :=
  gap_iff check_351d3dfb8959_5 e
example : tests check_351d3dfb8959_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第十一条（节选）　市、区人民政府应当建立山体保护工作联席会议制度，
建立或设立事项
-/
def check_351d3dfb8959_11 : Rule := ⟨.establish, "市、区人民政府", "山体保护工作联席会议制度"⟩
theorem rule_351d3dfb8959_11 (e : Evidence) :
    review check_351d3dfb8959_11 e = .missing ↔ gap check_351d3dfb8959_11 e :=
  gap_iff check_351d3dfb8959_11 e
example : tests check_351d3dfb8959_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第十八条（节选）　市、县（区）人民政府应当将基层社会治理网格化服务管理经费纳入本级预算管理，
纳入或列入事项
-/
def check_d6dd2227706e_18 : Rule := ⟨.includeIn "本级预算管理", "市、县（区）人民政府", "基层社会治理网格化服务管理经费"⟩
theorem rule_d6dd2227706e_18 (e : Evidence) :
    review check_d6dd2227706e_18 e = .missing ↔ gap check_d6dd2227706e_18 e :=
  gap_iff check_d6dd2227706e_18 e
example : tests check_d6dd2227706e_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四条（节选）　市、县（区）人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_e4c724de63d9_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "市容和环境卫生事业"⟩
theorem rule_e4c724de63d9_4 (e : Evidence) :
    review check_e4c724de63d9_4 e = .missing ↔ gap check_e4c724de63d9_4 e :=
  gap_iff check_e4c724de63d9_4 e
example : tests check_e4c724de63d9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第六条（节选）　市、县（区）人民政府应当建立多元主体参与的宣传推广机制，
建立或设立事项
-/
def check_7794bf47bbd3_6 : Rule := ⟨.establish, "市、县（区）人民政府", "多元主体参与的宣传推广机制"⟩
theorem rule_7794bf47bbd3_6 (e : Evidence) :
    review check_7794bf47bbd3_6 e = .missing ↔ gap check_7794bf47bbd3_6 e :=
  gap_iff check_7794bf47bbd3_6 e
example : tests check_7794bf47bbd3_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第九条（节选）　市、县（区）人民政府应当完善文化旅游公共服务体系，
健全或完善事项
-/
def check_7794bf47bbd3_9 : Rule := ⟨.improve, "市、县（区）人民政府", "文化旅游公共服务体系"⟩
theorem rule_7794bf47bbd3_9 (e : Evidence) :
    review check_7794bf47bbd3_9 e = .missing ↔ gap check_7794bf47bbd3_9 e :=
  gap_iff check_7794bf47bbd3_9 e
example : tests check_7794bf47bbd3_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十七条（节选）　市、县（区）人民政府应当制定促进乡村旅游发展的政策措施，
制定文件
-/
def check_7794bf47bbd3_17 : Rule := ⟨.formulate, "市、县（区）人民政府", "促进乡村旅游发展的政策措施"⟩
theorem rule_7794bf47bbd3_17 (e : Evidence) :
    review check_7794bf47bbd3_17 e = .missing ↔ gap check_7794bf47bbd3_17 e :=
  gap_iff check_7794bf47bbd3_17 e
example : tests check_7794bf47bbd3_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立文化旅游从业人员职业技能培训制度，
建立或设立事项
-/
def check_7794bf47bbd3_23 : Rule := ⟨.establish, "市、县（区）人民政府", "文化旅游从业人员职业技能培训制度"⟩
theorem rule_7794bf47bbd3_23 (e : Evidence) :
    review check_7794bf47bbd3_23 e = .missing ↔ gap check_7794bf47bbd3_23 e :=
  gap_iff check_7794bf47bbd3_23 e
example : tests check_7794bf47bbd3_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第三十条（节选）　市、县（区）人民政府应当建立健全文化旅游投诉举报受理、处理和反馈工作机制，
建立与健全事项
-/
def check_7794bf47bbd3_30 : Rule := ⟨.both, "市、县（区）人民政府", "文化旅游投诉举报受理、处理和反馈工作机制"⟩
theorem rule_7794bf47bbd3_30 (e : Evidence) :
    review check_7794bf47bbd3_30 e = .missing ↔ gap check_7794bf47bbd3_30 e :=
  gap_iff check_7794bf47bbd3_30 e
example : tests check_7794bf47bbd3_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度工作计划，
纳入或列入事项
-/
def check_7271edafc76c_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度工作计划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_7271edafc76c_5 (e : Evidence) :
    review check_7271edafc76c_5 e = .missing ↔ gap check_7271edafc76c_5 e :=
  gap_iff check_7271edafc76c_5 e
example : tests check_7271edafc76c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第九条（节选）　市、县（区）人民政府应当建立健全文明行为促进工作的目标责任制和考评制度，
建立与健全事项
-/
def check_7271edafc76c_9 : Rule := ⟨.both, "市、县（区）人民政府", "文明行为促进工作的目标责任制和考评制度"⟩
theorem rule_7271edafc76c_9 (e : Evidence) :
    review check_7271edafc76c_9 e = .missing ↔ gap check_7271edafc76c_9 e :=
  gap_iff check_7271edafc76c_9 e
example : tests check_7271edafc76c_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第十三条（节选）　市、县（区）人民政府应当建立志愿服务、慈善公益、医学捐献和见义勇为等文明行为的保障和激励机制，
建立或设立事项
-/
def check_7271edafc76c_13 : Rule := ⟨.establish, "市、县（区）人民政府", "志愿服务、慈善公益、医学捐献和见义勇为等文明行为的保障和激励机制"⟩
theorem rule_7271edafc76c_13 (e : Evidence) :
    review check_7271edafc76c_13 e = .missing ↔ gap check_7271edafc76c_13 e :=
  gap_iff check_7271edafc76c_13 e
example : tests check_7271edafc76c_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第四条（节选）　市和区县人民政府是海绵城市建设管理的责任主体，负责统筹推进本行政区域内的海绵城市建设管理工作，应当将海绵城市建设专项规划有关要求和内容纳入国民经济和社会发展规划、国土空间规划；
纳入或列入事项
-/
def check_23566d75acb0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市和区县人民政府是海绵城市建设管理的责任主体，负责统筹推进本行政区域内的海绵城市建设管理工作，", "海绵城市建设专项规划有关要求和内容"⟩
theorem rule_23566d75acb0_4 (e : Evidence) :
    review check_23566d75acb0_4 e = .missing ↔ gap check_23566d75acb0_4 e :=
  gap_iff check_23566d75acb0_4 e
example : tests check_23566d75acb0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第十一条（节选）　市、县人民政府相关主管部门应当将海绵城市建设有关要求和内容纳入国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划，
纳入或列入事项
-/
def check_23566d75acb0_11 : Rule := ⟨.includeIn "国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划", "市、县人民政府相关主管部门", "海绵城市建设有关要求和内容"⟩
theorem rule_23566d75acb0_11 (e : Evidence) :
    review check_23566d75acb0_11 e = .missing ↔ gap check_23566d75acb0_11 e :=
  gap_iff check_23566d75acb0_11 e
example : tests check_23566d75acb0_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第十六条（节选）　对老旧小区、散居楼栋，县（区）人民政府应当制定改造规划和年度实施计划，
制定文件
-/
def check_a28ed77b1bf1_16 : Rule := ⟨.formulate, "对老旧小区、散居楼栋，县（区）人民政府", "改造规划和年度实施计划"⟩
theorem rule_a28ed77b1bf1_16 (e : Evidence) :
    review check_a28ed77b1bf1_16 e = .missing ↔ gap check_a28ed77b1bf1_16 e :=
  gap_iff check_a28ed77b1bf1_16 e
example : tests check_a28ed77b1bf1_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第五条（节选）　市、县（区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9ddc0d9a03f8_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_9ddc0d9a03f8_5 (e : Evidence) :
    review check_9ddc0d9a03f8_5 e = .missing ↔ gap check_9ddc0d9a03f8_5 e :=
  gap_iff check_9ddc0d9a03f8_5 e
example : tests check_9ddc0d9a03f8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第三十一条（节选）　市、县（区）人民政府环境卫生主管部门及相关管理部门应当健全生活垃圾分类管理信息共享机制，
健全或完善事项
-/
def check_9ddc0d9a03f8_31 : Rule := ⟨.improve, "市、县（区）人民政府环境卫生主管部门及相关管理部门", "生活垃圾分类管理信息共享机制"⟩
theorem rule_9ddc0d9a03f8_31 (e : Evidence) :
    review check_9ddc0d9a03f8_31 e = .missing ↔ gap check_9ddc0d9a03f8_31 e :=
  gap_iff check_9ddc0d9a03f8_31 e
example : tests check_9ddc0d9a03f8_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第五条（节选）　市、县（区）人民政府应当将白酒历史文化遗产保护和发展工作经费列入本级财政预算。
纳入或列入事项
-/
def check_98c468a8704c_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "白酒历史文化遗产保护和发展工作经费"⟩
theorem rule_98c468a8704c_5 (e : Evidence) :
    review check_98c468a8704c_5 e = .missing ↔ gap check_98c468a8704c_5 e :=
  gap_iff check_98c468a8704c_5 e
example : tests check_98c468a8704c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第三十七条（节选）　市、县（区）人民政府应当建立数据库和数字化保护系统平台，
建立或设立事项
-/
def check_98c468a8704c_37 : Rule := ⟨.establish, "市、县（区）人民政府", "数据库和数字化保护系统平台"⟩
theorem rule_98c468a8704c_37 (e : Evidence) :
    review check_98c468a8704c_37 e = .missing ↔ gap check_98c468a8704c_37 e :=
  gap_iff check_98c468a8704c_37 e
example : tests check_98c468a8704c_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第五条（节选）　市、县（区）承担红色资源保护传承指导工作的机构，应当建立工作协调机制，
建立或设立事项
-/
def check_4236045c0ac9_5 : Rule := ⟨.establish, "市、县（区）承担红色资源保护传承指导工作的机构，", "工作协调机制"⟩
theorem rule_4236045c0ac9_5 (e : Evidence) :
    review check_4236045c0ac9_5 e = .missing ↔ gap check_4236045c0ac9_5 e :=
  gap_iff check_4236045c0ac9_5 e
example : tests check_4236045c0ac9_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第八条（节选）　市、县（区）、乡（镇）人民政府应当将违法建设治理工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_c33ddbb2cd12_8 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）、乡（镇）人民政府", "违法建设治理工作经费"⟩
theorem rule_c33ddbb2cd12_8 (e : Evidence) :
    review check_c33ddbb2cd12_8 e = .missing ↔ gap check_c33ddbb2cd12_8 e :=
  gap_iff check_c33ddbb2cd12_8 e
example : tests check_c33ddbb2cd12_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第十条（节选）　市、县（区）人民政府应当建立健全违法建设举报制度，
建立与健全事项
-/
def check_c33ddbb2cd12_10 : Rule := ⟨.both, "市、县（区）人民政府", "违法建设举报制度"⟩
theorem rule_c33ddbb2cd12_10 (e : Evidence) :
    review check_c33ddbb2cd12_10 e = .missing ↔ gap check_c33ddbb2cd12_10 e :=
  gap_iff check_c33ddbb2cd12_10 e
example : tests check_c33ddbb2cd12_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
