import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十五条（节选）　市、县（市、区）人民政府应当制定扶持政策，
制定文件
-/
def check_97b272618250_15 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "扶持政策"⟩
theorem rule_97b272618250_15 (e : Evidence) :
    review check_97b272618250_15 e = .missing ↔ gap check_97b272618250_15 e :=
  gap_iff check_97b272618250_15 e
example : tests check_97b272618250_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立旅游综合监管机制，
建立或设立事项
-/
def check_97b272618250_39 : Rule := ⟨.establish, "市、县（市、区）人民政府", "旅游综合监管机制"⟩
theorem rule_97b272618250_39 (e : Evidence) :
    review check_97b272618250_39 e = .missing ↔ gap check_97b272618250_39 e :=
  gap_iff check_97b272618250_39 e
example : tests check_97b272618250_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第四十条（节选）　市、县（市、区）人民政府应当将全域旅游发展纳入目标考核体系，
纳入或列入事项
-/
def check_97b272618250_40 : Rule := ⟨.includeIn "目标考核体系", "市、县（市、区）人民政府", "全域旅游发展"⟩
theorem rule_97b272618250_40 (e : Evidence) :
    review check_97b272618250_40 e = .missing ↔ gap check_97b272618250_40 e :=
  gap_iff check_97b272618250_40 e
example : tests check_97b272618250_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第四十三条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当建立和完善旅游市场诚信体系，
建立与健全事项
-/
def check_97b272618250_43 : Rule := ⟨.both, "市、县（市、区）人民政府文化和旅游主管部门", "旅游市场诚信体系"⟩
theorem rule_97b272618250_43 (e : Evidence) :
    review check_97b272618250_43 e = .missing ↔ gap check_97b272618250_43 e :=
  gap_iff check_97b272618250_43 e
example : tests check_97b272618250_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第二十三条（节选）　市、县（市、区）人民政府体育行政主管部门应当建立全民健身公共服务信息平台，
建立或设立事项
-/
def check_3d0e9796345c_23 : Rule := ⟨.establish, "市、县（市、区）人民政府体育行政主管部门", "全民健身公共服务信息平台"⟩
theorem rule_3d0e9796345c_23 (e : Evidence) :
    review check_3d0e9796345c_23 e = .missing ↔ gap check_3d0e9796345c_23 e :=
  gap_iff check_3d0e9796345c_23 e
example : tests check_3d0e9796345c_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当将公共交通事业经费纳入财政保障体系，
纳入或列入事项
-/
def check_efc1c5e5ae5d_33 : Rule := ⟨.includeIn "财政保障体系", "市、县（市、区）人民政府", "公共交通事业经费"⟩
theorem rule_efc1c5e5ae5d_33 (e : Evidence) :
    review check_efc1c5e5ae5d_33 e = .missing ↔ gap check_efc1c5e5ae5d_33 e :=
  gap_iff check_efc1c5e5ae5d_33 e
example : tests check_efc1c5e5ae5d_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立公共交通设施用地优先保障制度，
建立或设立事项
-/
def check_efc1c5e5ae5d_34 : Rule := ⟨.establish, "市、县（市、区）人民政府", "公共交通设施用地优先保障制度"⟩
theorem rule_efc1c5e5ae5d_34 (e : Evidence) :
    review check_efc1c5e5ae5d_34 e = .missing ↔ gap check_efc1c5e5ae5d_34 e :=
  gap_iff check_efc1c5e5ae5d_34 e
example : tests check_efc1c5e5ae5d_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立养老服务综合信息平台，
建立或设立事项
-/
def check_63739f6a5d7f_9 : Rule := ⟨.establish, "市、县（市、区）人民政府", "养老服务综合信息平台"⟩
theorem rule_63739f6a5d7f_9 (e : Evidence) :
    review check_63739f6a5d7f_9 e = .missing ↔ gap check_63739f6a5d7f_9 e :=
  gap_iff check_63739f6a5d7f_9 e
example : tests check_63739f6a5d7f_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第三十六条（节选）　市、县（市、区）人民政府卫生健康、民政、医疗保障等部门应当建立健全医养结合工作机制，
建立与健全事项
-/
def check_63739f6a5d7f_36 : Rule := ⟨.both, "市、县（市、区）人民政府卫生健康、民政、医疗保障等部门", "医养结合工作机制"⟩
theorem rule_63739f6a5d7f_36 (e : Evidence) :
    review check_63739f6a5d7f_36 e = .missing ↔ gap check_63739f6a5d7f_36 e :=
  gap_iff check_63739f6a5d7f_36 e
example : tests check_63739f6a5d7f_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当建立健全政府购买养老服务制度，
建立与健全事项
-/
def check_63739f6a5d7f_44 : Rule := ⟨.both, "市、县（市、区）人民政府", "政府购买养老服务制度"⟩
theorem rule_63739f6a5d7f_44 (e : Evidence) :
    review check_63739f6a5d7f_44 e = .missing ↔ gap check_63739f6a5d7f_44 e :=
  gap_iff check_63739f6a5d7f_44 e
example : tests check_63739f6a5d7f_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五十四条（节选）　市、县（市、区）人民政府民政部门应当建立养老服务行业信用评价体系，
建立或设立事项
-/
def check_63739f6a5d7f_54 : Rule := ⟨.establish, "市、县（市、区）人民政府民政部门", "养老服务行业信用评价体系"⟩
theorem rule_63739f6a5d7f_54 (e : Evidence) :
    review check_63739f6a5d7f_54 e = .missing ↔ gap check_63739f6a5d7f_54 e :=
  gap_iff check_63739f6a5d7f_54 e
example : tests check_63739f6a5d7f_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五十六条（节选）　市、县（市、区）人民政府民政部门应当建立养老服务质量监督举报投诉制度，
建立或设立事项
-/
def check_63739f6a5d7f_56 : Rule := ⟨.establish, "市、县（市、区）人民政府民政部门", "养老服务质量监督举报投诉制度"⟩
theorem rule_63739f6a5d7f_56 (e : Evidence) :
    review check_63739f6a5d7f_56 e = .missing ↔ gap check_63739f6a5d7f_56 e :=
  gap_iff check_63739f6a5d7f_56 e
example : tests check_63739f6a5d7f_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十四条（节选）　乡（镇）人民政府、街道办事处应当建立农村自建房建设管理巡查制度，
建立或设立事项
-/
def check_f22978287496_34 : Rule := ⟨.establish, "乡（镇）人民政府、街道办事处", "农村自建房建设管理巡查制度"⟩
theorem rule_f22978287496_34 (e : Evidence) :
    review check_f22978287496_34 e = .missing ↔ gap check_f22978287496_34 e :=
  gap_iff check_f22978287496_34 e
example : tests check_f22978287496_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第四条（节选）　市、县（市、区）人民政府应当将发展城市供水用水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5800c291cb21_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "发展城市供水用水事业"⟩
theorem rule_5800c291cb21_4 (e : Evidence) :
    review check_5800c291cb21_4 e = .missing ↔ gap check_5800c291cb21_4 e :=
  gap_iff check_5800c291cb21_4 e
example : tests check_5800c291cb21_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第十条（节选）　市、县（市、区）人民政府应当制定城市绿线管理办法。
制定文件
-/
def check_2d6f0502d85c_10 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "城市绿线管理办法"⟩
theorem rule_2d6f0502d85c_10 (e : Evidence) :
    review check_2d6f0502d85c_10 e = .missing ↔ gap check_2d6f0502d85c_10 e :=
  gap_iff check_2d6f0502d85c_10 e
example : tests check_2d6f0502d85c_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第十五条（节选）　市、县（市、区）人民政府应当制定立体绿化推广的鼓励办法、技术措施和实施方案，
制定文件
-/
def check_2d6f0502d85c_15 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "立体绿化推广的鼓励办法、技术措施和实施方案"⟩
theorem rule_2d6f0502d85c_15 (e : Evidence) :
    review check_2d6f0502d85c_15 e = .missing ↔ gap check_2d6f0502d85c_15 e :=
  gap_iff check_2d6f0502d85c_15 e
example : tests check_2d6f0502d85c_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十一条（节选）　市、县（市、区）人民政府应当制定鼓励医疗卫生人员到基层医疗卫生机构工作的优惠政策，
制定文件
-/
def check_e566fd6e885a_11 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "鼓励医疗卫生人员到基层医疗卫生机构工作的优惠政策"⟩
theorem rule_e566fd6e885a_11 (e : Evidence) :
    review check_e566fd6e885a_11 e = .missing ↔ gap check_e566fd6e885a_11 e :=
  gap_iff check_e566fd6e885a_11 e
example : tests check_e566fd6e885a_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十四条（节选）　市、县（市、区）人民政府及其相关部门应当建立基层医疗卫生技术人员参加培训、继续教育、定期进修和全科医生培养制度。
建立或设立事项
-/
def check_e566fd6e885a_14 : Rule := ⟨.establish, "市、县（市、区）人民政府及其相关部门", "基层医疗卫生技术人员参加培训、继续教育、定期进修和全科医生培养制度"⟩
theorem rule_e566fd6e885a_14 (e : Evidence) :
    review check_e566fd6e885a_14 e = .missing ↔ gap check_e566fd6e885a_14 e :=
  gap_iff check_e566fd6e885a_14 e
example : tests check_e566fd6e885a_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大气污染防治纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4a6dbf91c731_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治"⟩
theorem rule_4a6dbf91c731_4 (e : Evidence) :
    review check_4a6dbf91c731_4 e = .missing ↔ gap check_4a6dbf91c731_4 e :=
  gap_iff check_4a6dbf91c731_4 e
example : tests check_4a6dbf91c731_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第十四条（节选）　市、县（市、区）人民政府应当制定重污染天气应急预案，
制定文件
-/
def check_4a6dbf91c731_14 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "重污染天气应急预案"⟩
theorem rule_4a6dbf91c731_14 (e : Evidence) :
    review check_4a6dbf91c731_14 e = .missing ↔ gap check_4a6dbf91c731_14 e :=
  gap_iff check_4a6dbf91c731_14 e
example : tests check_4a6dbf91c731_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第十七条（节选）　市、县（市、区）人民政府应当制定优惠政策，
制定文件
-/
def check_4a6dbf91c731_17 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "优惠政策"⟩
theorem rule_4a6dbf91c731_17 (e : Evidence) :
    review check_4a6dbf91c731_17 e = .missing ↔ gap check_4a6dbf91c731_17 e :=
  gap_iff check_4a6dbf91c731_17 e
example : tests check_4a6dbf91c731_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立完善重型柴油车辆禁限行管控方案，
建立与健全事项
-/
def check_4a6dbf91c731_20 : Rule := ⟨.both, "市、县（市、区）人民政府", "重型柴油车辆禁限行管控方案"⟩
theorem rule_4a6dbf91c731_20 (e : Evidence) :
    review check_4a6dbf91c731_20 e = .missing ↔ gap check_4a6dbf91c731_20 e :=
  gap_iff check_4a6dbf91c731_20 e
example : tests check_4a6dbf91c731_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第二十四条（节选）　市人民政府应当制定能源结构调整规划，
制定文件
-/
def check_4a6dbf91c731_24 : Rule := ⟨.formulate, "市人民政府", "能源结构调整规划"⟩
theorem rule_4a6dbf91c731_24 (e : Evidence) :
    review check_4a6dbf91c731_24 e = .missing ↔ gap check_4a6dbf91c731_24 e :=
  gap_iff check_4a6dbf91c731_24 e
example : tests check_4a6dbf91c731_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第六条（节选）　市、县（市、区）人民政府应当把太行古堡群保护管理经费列入本级财政预算，
纳入或列入事项
-/
def check_ac4325271650_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "太行古堡群保护管理经费"⟩
theorem rule_ac4325271650_6 (e : Evidence) :
    review check_ac4325271650_6 e = .missing ↔ gap check_ac4325271650_6 e :=
  gap_iff check_ac4325271650_6 e
example : tests check_ac4325271650_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e810d1c5a589_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_e810d1c5a589_6 (e : Evidence) :
    review check_e810d1c5a589_6 e = .missing ↔ gap check_e810d1c5a589_6 e :=
  gap_iff check_e810d1c5a589_6 e
example : tests check_e810d1c5a589_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关行政主管部门应当建立文明行为表彰奖励和帮扶制度。
建立或设立事项
-/
def check_e810d1c5a589_14 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关行政主管部门", "文明行为表彰奖励和帮扶制度"⟩
theorem rule_e810d1c5a589_14 (e : Evidence) :
    review check_e810d1c5a589_14 e = .missing ↔ gap check_e810d1c5a589_14 e :=
  gap_iff check_e810d1c5a589_14 e
example : tests check_e810d1c5a589_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第二十五条（节选）　国家机关、企业事业单位、基层自治组织和社会团体应当将文明行为规范纳入入职培训、岗位培训内容。
纳入或列入事项
-/
def check_e810d1c5a589_25 : Rule := ⟨.includeIn "入职培训、岗位培训内容", "国家机关、企业事业单位、基层自治组织和社会团体", "文明行为规范"⟩
theorem rule_e810d1c5a589_25 (e : Evidence) :
    review check_e810d1c5a589_25 e = .missing ↔ gap check_e810d1c5a589_25 e :=
  gap_iff check_e810d1c5a589_25 e
example : tests check_e810d1c5a589_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第十一条（节选）　市、县（市、区）人民政府应当将促进民宿发展所需经费列入本级财政预算，
纳入或列入事项
-/
def check_2f93ba61a67d_11 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "促进民宿发展所需经费"⟩
theorem rule_2f93ba61a67d_11 (e : Evidence) :
    review check_2f93ba61a67d_11 e = .missing ↔ gap check_2f93ba61a67d_11 e :=
  gap_iff check_2f93ba61a67d_11 e
example : tests check_2f93ba61a67d_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第十六条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当将民宿宣传纳入年度旅游宣传推广计划，
纳入或列入事项
-/
def check_2f93ba61a67d_16 : Rule := ⟨.includeIn "年度旅游宣传推广计划", "市、县（市、区）人民政府文化和旅游主管部门", "民宿宣传"⟩
theorem rule_2f93ba61a67d_16 (e : Evidence) :
    review check_2f93ba61a67d_16 e = .missing ↔ gap check_2f93ba61a67d_16 e :=
  gap_iff check_2f93ba61a67d_16 e
example : tests check_2f93ba61a67d_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十条（节选）　市、县（市、区）人民政府应当将农村生活污水处理设施建设投资和运行费用列入财政预算。
纳入或列入事项
-/
def check_597826c4111f_30 : Rule := ⟨.includeIn "财政预算", "市、县（市、区）人民政府", "农村生活污水处理设施建设投资和运行费用"⟩
theorem rule_597826c4111f_30 (e : Evidence) :
    review check_597826c4111f_30 e = .missing ↔ gap check_597826c4111f_30 e :=
  gap_iff check_597826c4111f_30 e
example : tests check_597826c4111f_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当建立联合执法检查机制，
建立或设立事项
-/
def check_597826c4111f_48 : Rule := ⟨.establish, "市、县（市、区）人民政府", "联合执法检查机制"⟩
theorem rule_597826c4111f_48 (e : Evidence) :
    review check_597826c4111f_48 e = .missing ↔ gap check_597826c4111f_48 e :=
  gap_iff check_597826c4111f_48 e
example : tests check_597826c4111f_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第六条（节选）　市、县（市、区）人民政府应当将市政公用海绵城市建设及运行维护费用纳入本级财政预算，
纳入或列入事项
-/
def check_018d9e7c0ba6_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "市政公用海绵城市建设及运行维护费用"⟩
theorem rule_018d9e7c0ba6_6 (e : Evidence) :
    review check_018d9e7c0ba6_6 e = .missing ↔ gap check_018d9e7c0ba6_6 e :=
  gap_iff check_018d9e7c0ba6_6 e
example : tests check_018d9e7c0ba6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第七条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当建立海绵城市信息管理系统，
建立或设立事项
-/
def check_018d9e7c0ba6_7 : Rule := ⟨.establish, "市、县（市、区）人民政府住房和城乡建设主管部门", "海绵城市信息管理系统"⟩
theorem rule_018d9e7c0ba6_7 (e : Evidence) :
    review check_018d9e7c0ba6_7 e = .missing ↔ gap check_018d9e7c0ba6_7 e :=
  gap_iff check_018d9e7c0ba6_7 e
example : tests check_018d9e7c0ba6_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第十九条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当将海绵城市建设项目纳入建设工程质量监督管理范围，
纳入或列入事项
-/
def check_018d9e7c0ba6_19 : Rule := ⟨.includeIn "建设工程质量监督管理范围", "市、县（市、区）人民政府住房和城乡建设主管部门", "海绵城市建设项目"⟩
theorem rule_018d9e7c0ba6_19 (e : Evidence) :
    review check_018d9e7c0ba6_19 e = .missing ↔ gap check_018d9e7c0ba6_19 e :=
  gap_iff check_018d9e7c0ba6_19 e
example : tests check_018d9e7c0ba6_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立湿地公园保护和管理协调机制，
建立或设立事项
-/
def check_2b42f313ba9f_4 : Rule := ⟨.establish, "市、县（市、区）人民政府", "湿地公园保护和管理协调机制"⟩
theorem rule_2b42f313ba9f_4 (e : Evidence) :
    review check_2b42f313ba9f_4 e = .missing ↔ gap check_2b42f313ba9f_4 e :=
  gap_iff check_2b42f313ba9f_4 e
example : tests check_2b42f313ba9f_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第五十四条（节选）　县（市、区）住房和城乡建设主管部门应当建立物业服务人失信惩戒制度，
建立或设立事项
-/
def check_c1de956f4ed7_54 : Rule := ⟨.establish, "县（市、区）住房和城乡建设主管部门", "物业服务人失信惩戒制度"⟩
theorem rule_c1de956f4ed7_54 (e : Evidence) :
    review check_c1de956f4ed7_54 e = .missing ↔ gap check_c1de956f4ed7_54 e :=
  gap_iff check_c1de956f4ed7_54 e
example : tests check_c1de956f4ed7_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制，
建立或设立事项
-/
def check_f9da8cd4ec11_22 : Rule := ⟨.establish, "市、县（市、区）人民政府", "涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制"⟩
theorem rule_f9da8cd4ec11_22 (e : Evidence) :
    review check_f9da8cd4ec11_22 e = .missing ↔ gap check_f9da8cd4ec11_22 e :=
  gap_iff check_f9da8cd4ec11_22 e
example : tests check_f9da8cd4ec11_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当建立和完善生活垃圾管理的综合考核制度，
建立与健全事项
-/
def check_f9da8cd4ec11_44 : Rule := ⟨.both, "市、县（市、区）人民政府", "生活垃圾管理的综合考核制度"⟩
theorem rule_f9da8cd4ec11_44 (e : Evidence) :
    review check_f9da8cd4ec11_44 e = .missing ↔ gap check_f9da8cd4ec11_44 e :=
  gap_iff check_f9da8cd4ec11_44 e
example : tests check_f9da8cd4ec11_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当建立生活垃圾分类管理联动执法机制。
建立或设立事项
-/
def check_f9da8cd4ec11_45 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生活垃圾分类管理联动执法机制"⟩
theorem rule_f9da8cd4ec11_45 (e : Evidence) :
    review check_f9da8cd4ec11_45 e = .missing ↔ gap check_f9da8cd4ec11_45 e :=
  gap_iff check_f9da8cd4ec11_45 e
example : tests check_f9da8cd4ec11_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将电动车道路交通安全宣传教育、基础设施建设和维护、管理装备、牌证制作等所需经费列入同级财政预算。
纳入或列入事项
-/
def check_148d9875ddd9_29 : Rule := ⟨.includeIn "同级财政预算", "市、县（市、区）人民政府", "电动车道路交通安全宣传教育、基础设施建设和维护、管理装备、牌证制作等所需经费"⟩
theorem rule_148d9875ddd9_29 (e : Evidence) :
    review check_148d9875ddd9_29 e = .missing ↔ gap check_148d9875ddd9_29 e :=
  gap_iff check_148d9875ddd9_29 e
example : tests check_148d9875ddd9_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
