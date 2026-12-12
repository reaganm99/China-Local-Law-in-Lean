import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将布局专项规划纳入国土空间详细规划。
纳入或列入事项
-/
def check_937947e8bcaf_12 : Rule := ⟨.includeIn "国土空间详细规划", "市、县（市、区）人民政府", "布局专项规划"⟩
theorem rule_937947e8bcaf_12 (e : Evidence) :
    review check_937947e8bcaf_12 e = .missing ↔ gap check_937947e8bcaf_12 e :=
  gap_iff check_937947e8bcaf_12 e
example : tests check_937947e8bcaf_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第十八条（节选）　县（市、区）林草主管部门应当建立统一的乡村护林员管理制度，
建立或设立事项
-/
def check_9fe9c63433b4_18 : Rule := ⟨.establish, "县（市、区）林草主管部门", "统一的乡村护林员管理制度"⟩
theorem rule_9fe9c63433b4_18 (e : Evidence) :
    review check_9fe9c63433b4_18 e = .missing ↔ gap check_9fe9c63433b4_18 e :=
  gap_iff check_9fe9c63433b4_18 e
example : tests check_9fe9c63433b4_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十一条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当建立健全物业服务人考核体系和信用评价体系，
建立与健全事项
-/
def check_704841aea4cf_41 : Rule := ⟨.both, "市、县（市、区）人民政府住房和城乡建设主管部门", "物业服务人考核体系和信用评价体系"⟩
theorem rule_704841aea4cf_41 (e : Evidence) :
    review check_704841aea4cf_41 e = .missing ↔ gap check_704841aea4cf_41 e :=
  gap_iff check_704841aea4cf_41 e
example : tests check_704841aea4cf_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市绿化纳入国民经济和社会发展规划、国土空间总体规划，
纳入或列入事项
-/
def check_a7dab256e405_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间总体规划", "市、县（市、区）人民政府", "城市绿化"⟩
theorem rule_a7dab256e405_4 (e : Evidence) :
    review check_a7dab256e405_4 e = .missing ↔ gap check_a7dab256e405_4 e :=
  gap_iff check_a7dab256e405_4 e
example : tests check_a7dab256e405_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第十四条（节选）　市、县（市、区）人民政府市政管理部门应当建立健全道路挖掘工程责任追究问责机制，
建立与健全事项
-/
def check_05e8330a2d58_14 : Rule := ⟨.both, "市、县（市、区）人民政府市政管理部门", "道路挖掘工程责任追究问责机制"⟩
theorem rule_05e8330a2d58_14 (e : Evidence) :
    review check_05e8330a2d58_14 e = .missing ↔ gap check_05e8330a2d58_14 e :=
  gap_iff check_05e8330a2d58_14 e
example : tests check_05e8330a2d58_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全联席会议、信息共享、情况通报、联合惩戒等制度。
建立与健全事项
-/
def check_b0b99f4349c8_11 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "联席会议、信息共享、情况通报、联合惩戒等制度"⟩
theorem rule_b0b99f4349c8_11 (e : Evidence) :
    review check_b0b99f4349c8_11 e = .missing ↔ gap check_b0b99f4349c8_11 e :=
  gap_iff check_b0b99f4349c8_11 e
example : tests check_b0b99f4349c8_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第四条（节选）　市、县（市、区）人民政府应当将工业固体废物利用工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f4bb120028fc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "工业固体废物利用工作"⟩
theorem rule_f4bb120028fc_4 (e : Evidence) :
    review check_f4bb120028fc_4 e = .missing ↔ gap check_f4bb120028fc_4 e :=
  gap_iff check_f4bb120028fc_4 e
example : tests check_f4bb120028fc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第七条（节选）　市、县（市、区）人民政府应当将工业固体废物利用项目建设用地纳入国土空间规划，
纳入或列入事项
-/
def check_f4bb120028fc_7 : Rule := ⟨.includeIn "国土空间规划", "市、县（市、区）人民政府", "工业固体废物利用项目建设用地"⟩
theorem rule_f4bb120028fc_7 (e : Evidence) :
    review check_f4bb120028fc_7 e = .missing ↔ gap check_f4bb120028fc_7 e :=
  gap_iff check_f4bb120028fc_7 e
example : tests check_f4bb120028fc_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第九条（节选）　政府采购主管部门应当将符合相关标准的工业固体废物利用产品列入政府优先采购的范围。
纳入或列入事项
-/
def check_f4bb120028fc_9 : Rule := ⟨.includeIn "政府优先采购的范围", "政府采购主管部门", "符合相关标准的工业固体废物利用产品"⟩
theorem rule_f4bb120028fc_9 (e : Evidence) :
    review check_f4bb120028fc_9 e = .missing ↔ gap check_f4bb120028fc_9 e :=
  gap_iff check_f4bb120028fc_9 e
example : tests check_f4bb120028fc_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第三条（节选）　市、县（市、区）人民政府应当将志愿服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7909668449e0_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "志愿服务事业"⟩
theorem rule_7909668449e0_3 (e : Evidence) :
    review check_7909668449e0_3 e = .missing ↔ gap check_7909668449e0_3 e :=
  gap_iff check_7909668449e0_3 e
example : tests check_7909668449e0_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bc072e6bf9dd_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_bc072e6bf9dd_5 (e : Evidence) :
    review check_bc072e6bf9dd_5 e = .missing ↔ gap check_bc072e6bf9dd_5 e :=
  gap_iff check_bc072e6bf9dd_5 e
example : tests check_bc072e6bf9dd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第九条（节选）　窗口单位和服务行业应当制定文明服务规范，
制定文件
-/
def check_bc072e6bf9dd_9 : Rule := ⟨.formulate, "窗口单位和服务行业", "文明服务规范"⟩
theorem rule_bc072e6bf9dd_9 (e : Evidence) :
    review check_bc072e6bf9dd_9 e = .missing ↔ gap check_bc072e6bf9dd_9 e :=
  gap_iff check_bc072e6bf9dd_9 e
example : tests check_bc072e6bf9dd_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第十九条（节选）　学校应当制定教师文明教学规范，
制定文件
-/
def check_bc072e6bf9dd_19 : Rule := ⟨.formulate, "学校", "教师文明教学规范"⟩
theorem rule_bc072e6bf9dd_19 (e : Evidence) :
    review check_bc072e6bf9dd_19 e = .missing ↔ gap check_bc072e6bf9dd_19 e :=
  gap_iff check_bc072e6bf9dd_19 e
example : tests check_bc072e6bf9dd_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第五条（节选）　市、县（市、区）人民政府应当将节能环保型、清洁能源型机动车和非道路移动机械纳入政府采购名录。
纳入或列入事项
-/
def check_5b4100ec8d2b_5 : Rule := ⟨.includeIn "政府采购名录", "市、县（市、区）人民政府", "节能环保型、清洁能源型机动车和非道路移动机械"⟩
theorem rule_5b4100ec8d2b_5 (e : Evidence) :
    review check_5b4100ec8d2b_5 e = .missing ↔ gap check_5b4100ec8d2b_5 e :=
  gap_iff check_5b4100ec8d2b_5 e
example : tests check_5b4100ec8d2b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第十二条（节选）　市、县（市、区）人民政府发展改革、环境保护、公安交警、交通运输、市场监督、商务、人民银行等行政主管部门应当将车用燃料经营企业、机动车和非道路移动机械所有人、机动车检验、维修企业纳入征信系统。
纳入或列入事项
-/
def check_5b4100ec8d2b_12 : Rule := ⟨.includeIn "征信系统", "市、县（市、区）人民政府发展改革、环境保护、公安交警、交通运输、市场监督、商务、人民银行等行政主管部门", "车用燃料经营企业、机动车和非道路移动机械所有人、机动车检验、维修企业"⟩
theorem rule_5b4100ec8d2b_12 (e : Evidence) :
    review check_5b4100ec8d2b_12 e = .missing ↔ gap check_5b4100ec8d2b_12 e :=
  gap_iff check_5b4100ec8d2b_12 e
example : tests check_5b4100ec8d2b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第七条（节选）　市、县（市、区）人民政府应当制定奖励办法和优惠政策，
制定文件
-/
def check_c433522ff25f_7 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "奖励办法和优惠政策"⟩
theorem rule_c433522ff25f_7 (e : Evidence) :
    review check_c433522ff25f_7 e = .missing ↔ gap check_c433522ff25f_7 e :=
  gap_iff check_c433522ff25f_7 e
example : tests check_c433522ff25f_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当将小流域综合治理纳入经济社会发展规划和乡村振兴规划，
纳入或列入事项
-/
def check_c433522ff25f_24 : Rule := ⟨.includeIn "经济社会发展规划和乡村振兴规划", "市、县（市、区）人民政府", "小流域综合治理"⟩
theorem rule_c433522ff25f_24 (e : Evidence) :
    review check_c433522ff25f_24 e = .missing ↔ gap check_c433522ff25f_24 e :=
  gap_iff check_c433522ff25f_24 e
example : tests check_c433522ff25f_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第三十六条（节选）　市、县（市、区）人民政府水行政主管部门应当建立水土保持违法行为投诉举报受理制度，
建立或设立事项
-/
def check_c433522ff25f_36 : Rule := ⟨.establish, "市、县（市、区）人民政府水行政主管部门", "水土保持违法行为投诉举报受理制度"⟩
theorem rule_c433522ff25f_36 (e : Evidence) :
    review check_c433522ff25f_36 e = .missing ↔ gap check_c433522ff25f_36 e :=
  gap_iff check_c433522ff25f_36 e
example : tests check_c433522ff25f_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立健全对饮用水水源保护区、河流和水库上游地区、水源涵养区以及有关重要生态功能区的水环境生态保护补偿机制。
建立与健全事项
-/
def check_f9920f949fbf_8 : Rule := ⟨.both, "市、县（市、区）人民政府", "对饮用水水源保护区、河流和水库上游地区、水源涵养区以及有关重要生态功能区的水环境生态保护补偿机制"⟩
theorem rule_f9920f949fbf_8 (e : Evidence) :
    review check_f9920f949fbf_8 e = .missing ↔ gap check_f9920f949fbf_8 e :=
  gap_iff check_f9920f949fbf_8 e
example : tests check_f9920f949fbf_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十八条（节选）　市、县（市、区）人民政府水行政主管部门应当制定河道保洁年度计划及其实施方案，
制定文件
-/
def check_18b4a453138b_18 : Rule := ⟨.formulate, "市、县（市、区）人民政府水行政主管部门", "河道保洁年度计划及其实施方案"⟩
theorem rule_18b4a453138b_18 (e : Evidence) :
    review check_18b4a453138b_18 e = .missing ↔ gap check_18b4a453138b_18 e :=
  gap_iff check_18b4a453138b_18 e
example : tests check_18b4a453138b_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二十七条（节选）　暂时难以外迁的，应当编制滩区安全建设规划，
编制文件
-/
def check_18b4a453138b_27 : Rule := ⟨.compile, "暂时难以外迁的，", "滩区安全建设规划"⟩
theorem rule_18b4a453138b_27 (e : Evidence) :
    review check_18b4a453138b_27 e = .missing ↔ gap check_18b4a453138b_27 e :=
  gap_iff check_18b4a453138b_27 e
example : tests check_18b4a453138b_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第三十条（节选）　交通运输部门应当将公共区域电动自行车停放、充电场所建设纳入城市公共交通专项规划；
纳入或列入事项
-/
def check_a5576143d476_30 : Rule := ⟨.includeIn "城市公共交通专项规划", "交通运输部门", "公共区域电动自行车停放、充电场所建设"⟩
theorem rule_a5576143d476_30 (e : Evidence) :
    review check_a5576143d476_30 e = .missing ↔ gap check_a5576143d476_30 e :=
  gap_iff check_a5576143d476_30 e
example : tests check_a5576143d476_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第六条（节选）　教育行政主管部门应当将电梯安全常识列入幼儿园、中小学安全教育内容。
纳入或列入事项
-/
def check_b33ce7ed29b7_6 : Rule := ⟨.includeIn "幼儿园、中小学安全教育内容", "教育行政主管部门", "电梯安全常识"⟩
theorem rule_b33ce7ed29b7_6 (e : Evidence) :
    review check_b33ce7ed29b7_6 e = .missing ↔ gap check_b33ce7ed29b7_6 e :=
  gap_iff check_b33ce7ed29b7_6 e
example : tests check_b33ce7ed29b7_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第四条（节选）　相邻县（市、区）人民政府应当建立禁牧休牧工作协调联动机制，
建立或设立事项
-/
def check_8d38ffc76a67_4 : Rule := ⟨.establish, "相邻县（市、区）人民政府", "禁牧休牧工作协调联动机制"⟩
theorem rule_8d38ffc76a67_4 (e : Evidence) :
    review check_8d38ffc76a67_4 e = .missing ↔ gap check_8d38ffc76a67_4 e :=
  gap_iff check_8d38ffc76a67_4 e
example : tests check_8d38ffc76a67_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四条（节选）　市、县（市、区）人民政府应当将集中供热纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a3c4bd92e616_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "集中供热"⟩
theorem rule_a3c4bd92e616_4 (e : Evidence) :
    review check_a3c4bd92e616_4 e = .missing ↔ gap check_a3c4bd92e616_4 e :=
  gap_iff check_a3c4bd92e616_4 e
example : tests check_a3c4bd92e616_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当建立健全供热应急保障制度，
建立与健全事项
-/
def check_a3c4bd92e616_44 : Rule := ⟨.both, "市、县（市、区）人民政府", "供热应急保障制度"⟩
theorem rule_a3c4bd92e616_44 (e : Evidence) :
    review check_a3c4bd92e616_44 e = .missing ↔ gap check_a3c4bd92e616_44 e :=
  gap_iff check_a3c4bd92e616_44 e
example : tests check_a3c4bd92e616_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第五条（节选）　市、县（市、区）人民政府应当将非物质文化遗产保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_ee9e0fdf7f8b_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "非物质文化遗产保护工作"⟩
theorem rule_ee9e0fdf7f8b_5 (e : Evidence) :
    review check_ee9e0fdf7f8b_5 e = .missing ↔ gap check_ee9e0fdf7f8b_5 e :=
  gap_iff check_ee9e0fdf7f8b_5 e
example : tests check_ee9e0fdf7f8b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第十五条（节选）　对存续状态受到威胁、濒临消失的非物质文化遗产代表性项目,市、县（市、区）文化主管部门应当建立濒危项目名录，
建立或设立事项
-/
def check_ee9e0fdf7f8b_15 : Rule := ⟨.establish, "对存续状态受到威胁、濒临消失的非物质文化遗产代表性项目,市、县（市、区）文化主管部门", "濒危项目名录"⟩
theorem rule_ee9e0fdf7f8b_15 (e : Evidence) :
    review check_ee9e0fdf7f8b_15 e = .missing ↔ gap check_ee9e0fdf7f8b_15 e :=
  gap_iff check_ee9e0fdf7f8b_15 e
example : tests check_ee9e0fdf7f8b_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
