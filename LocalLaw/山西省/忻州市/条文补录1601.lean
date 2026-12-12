import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第九条（节选）　市、县（市、区）人民政府应当编制乡村人居环境治理专项规划，
编制文件
-/
def check_e42f7b6b9aee_9 : Rule := ⟨.compile, "市、县（市、区）人民政府", "乡村人居环境治理专项规划"⟩
theorem rule_e42f7b6b9aee_9 (e : Evidence) :
    review check_e42f7b6b9aee_9 e = .missing ↔ gap check_e42f7b6b9aee_9 e :=
  gap_iff check_e42f7b6b9aee_9 e
example : tests check_e42f7b6b9aee_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第十三条（节选）　市、县（市、区）人民政府乡村人居环境治理有关部门和乡（镇）人民政府、街道办事处应当建立联合巡查机制，
建立或设立事项
-/
def check_e42f7b6b9aee_13 : Rule := ⟨.establish, "市、县（市、区）人民政府乡村人居环境治理有关部门和乡（镇）人民政府、街道办事处", "联合巡查机制"⟩
theorem rule_e42f7b6b9aee_13 (e : Evidence) :
    review check_e42f7b6b9aee_13 e = .missing ↔ gap check_e42f7b6b9aee_13 e :=
  gap_iff check_e42f7b6b9aee_13 e
example : tests check_e42f7b6b9aee_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第十九条（节选）　县（市、区）人民政府应当建立健全适合本地实际的乡村生活垃圾收集、分类、转运、处理机制，
建立与健全事项
-/
def check_e42f7b6b9aee_19 : Rule := ⟨.both, "县（市、区）人民政府", "适合本地实际的乡村生活垃圾收集、分类、转运、处理机制"⟩
theorem rule_e42f7b6b9aee_19 (e : Evidence) :
    review check_e42f7b6b9aee_19 e = .missing ↔ gap check_e42f7b6b9aee_19 e :=
  gap_iff check_e42f7b6b9aee_19 e
example : tests check_e42f7b6b9aee_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第十四条（节选）　寺庙管委会应当建立健全文物寺庙安全保护管理工作制度，
建立与健全事项
-/
def check_0862ef7bf1b2_14 : Rule := ⟨.both, "寺庙管委会", "文物寺庙安全保护管理工作制度"⟩
theorem rule_0862ef7bf1b2_14 (e : Evidence) :
    review check_0862ef7bf1b2_14 e = .missing ↔ gap check_0862ef7bf1b2_14 e :=
  gap_iff check_0862ef7bf1b2_14 e
example : tests check_0862ef7bf1b2_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二十二条（节选）　五台山管委会应当建立健全五台山风景名胜区文化旅游管理制度和游客意见建议征集、游客投诉答复处理等制度。
建立与健全事项
-/
def check_0862ef7bf1b2_22 : Rule := ⟨.both, "五台山管委会", "五台山风景名胜区文化旅游管理制度和游客意见建议征集、游客投诉答复处理等制度"⟩
theorem rule_0862ef7bf1b2_22 (e : Evidence) :
    review check_0862ef7bf1b2_22 e = .missing ↔ gap check_0862ef7bf1b2_22 e :=
  gap_iff check_0862ef7bf1b2_22 e
example : tests check_0862ef7bf1b2_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二十五条（节选）　五台山管委会应当建立健全安全保障、信息共享和应急救援机制，
建立与健全事项
-/
def check_0862ef7bf1b2_25 : Rule := ⟨.both, "五台山管委会", "安全保障、信息共享和应急救援机制"⟩
theorem rule_0862ef7bf1b2_25 (e : Evidence) :
    review check_0862ef7bf1b2_25 e = .missing ↔ gap check_0862ef7bf1b2_25 e :=
  gap_iff check_0862ef7bf1b2_25 e
example : tests check_0862ef7bf1b2_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二十八条（节选）　五台山管委会应当建立健全执法规范、程序、措施、责任及责任追究等管理制度，
建立与健全事项
-/
def check_0862ef7bf1b2_28 : Rule := ⟨.both, "五台山管委会", "执法规范、程序、措施、责任及责任追究等管理制度"⟩
theorem rule_0862ef7bf1b2_28 (e : Evidence) :
    review check_0862ef7bf1b2_28 e = .missing ↔ gap check_0862ef7bf1b2_28 e :=
  gap_iff check_0862ef7bf1b2_28 e
example : tests check_0862ef7bf1b2_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二十九条（节选）　五台山管委会应当建立长效执法机制和日常巡查执法机制，
建立或设立事项
-/
def check_0862ef7bf1b2_29 : Rule := ⟨.establish, "五台山管委会", "长效执法机制和日常巡查执法机制"⟩
theorem rule_0862ef7bf1b2_29 (e : Evidence) :
    review check_0862ef7bf1b2_29 e = .missing ↔ gap check_0862ef7bf1b2_29 e :=
  gap_iff check_0862ef7bf1b2_29 e
example : tests check_0862ef7bf1b2_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第三十条（节选）　五台山管委会应当建立健全执法全过程记录、执法公示、执法投诉举报、执法案件评议考核和备案等制度。
建立与健全事项
-/
def check_0862ef7bf1b2_30 : Rule := ⟨.both, "五台山管委会", "执法全过程记录、执法公示、执法投诉举报、执法案件评议考核和备案等制度"⟩
theorem rule_0862ef7bf1b2_30 (e : Evidence) :
    review check_0862ef7bf1b2_30 e = .missing ↔ gap check_0862ef7bf1b2_30 e :=
  gap_iff check_0862ef7bf1b2_30 e
example : tests check_0862ef7bf1b2_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第六条（节选）　市人民政府、五台县人民政府应当将佛光寺文化景观保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_77e73790b1e4_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市人民政府、五台县人民政府", "佛光寺文化景观保护"⟩
theorem rule_77e73790b1e4_6 (e : Evidence) :
    review check_77e73790b1e4_6 e = .missing ↔ gap check_77e73790b1e4_6 e :=
  gap_iff check_77e73790b1e4_6 e
example : tests check_77e73790b1e4_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第十四条（节选）　县（市、区）人民政府、乡（镇）人民政府、街道办事处应当建立农村自建房屋质量安全监管体系，
建立或设立事项
-/
def check_43854c23a3e5_14 : Rule := ⟨.establish, "县（市、区）人民政府、乡（镇）人民政府、街道办事处", "农村自建房屋质量安全监管体系"⟩
theorem rule_43854c23a3e5_14 (e : Evidence) :
    review check_43854c23a3e5_14 e = .missing ↔ gap check_43854c23a3e5_14 e :=
  gap_iff check_43854c23a3e5_14 e
example : tests check_43854c23a3e5_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第六条（节选）　市、县（市、区）人民政府应当将地热水资源的保护和利用纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_dd9d1d476297_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "地热水资源的保护和利用"⟩
theorem rule_dd9d1d476297_6 (e : Evidence) :
    review check_dd9d1d476297_6 e = .missing ↔ gap check_dd9d1d476297_6 e :=
  gap_iff check_dd9d1d476297_6 e
example : tests check_dd9d1d476297_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十七条（节选）　市、县（市、区）水行政、生态环境等主管部门应当建立从事地热水节约、保护、利用活动的单位和个人的诚信档案，
建立或设立事项
-/
def check_dd9d1d476297_27 : Rule := ⟨.establish, "市、县（市、区）水行政、生态环境等主管部门", "从事地热水节约、保护、利用活动的单位和个人的诚信档案"⟩
theorem rule_dd9d1d476297_27 (e : Evidence) :
    review check_dd9d1d476297_27 e = .missing ↔ gap check_dd9d1d476297_27 e :=
  gap_iff check_dd9d1d476297_27 e
example : tests check_dd9d1d476297_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二十一条（节选）　市、县（市、区）政府价格主管部门应当制定分区域、分路段、分时段、分车型的停车收费标准。
制定文件
-/
def check_e15bc0ea569d_21 : Rule := ⟨.formulate, "市、县（市、区）政府价格主管部门", "分区域、分路段、分时段、分车型的停车收费标准"⟩
theorem rule_e15bc0ea569d_21 (e : Evidence) :
    review check_e15bc0ea569d_21 e = .missing ↔ gap check_e15bc0ea569d_21 e :=
  gap_iff check_e15bc0ea569d_21 e
example : tests check_e15bc0ea569d_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第四条（节选）　市、县（市、区）人民政府应当将杂粮产业发展工作纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_b000d7eace51_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "杂粮产业发展工作"⟩
theorem rule_b000d7eace51_4 (e : Evidence) :
    review check_b000d7eace51_4 e = .missing ↔ gap check_b000d7eace51_4 e :=
  gap_iff check_b000d7eace51_4 e
example : tests check_b000d7eace51_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十条（节选）　市、相关县（市、区）人民政府应当建立法兰产业集聚发展服务机制，
建立或设立事项
-/
def check_30a8bf37de5d_10 : Rule := ⟨.establish, "市、相关县（市、区）人民政府", "法兰产业集聚发展服务机制"⟩
theorem rule_30a8bf37de5d_10 (e : Evidence) :
    review check_30a8bf37de5d_10 e = .missing ↔ gap check_30a8bf37de5d_10 e :=
  gap_iff check_30a8bf37de5d_10 e
example : tests check_30a8bf37de5d_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十五条（节选）　市、相关县（市、区）人民政府应当建立要素市场制度，
建立或设立事项
-/
def check_30a8bf37de5d_25 : Rule := ⟨.establish, "市、相关县（市、区）人民政府", "要素市场制度"⟩
theorem rule_30a8bf37de5d_25 (e : Evidence) :
    review check_30a8bf37de5d_25 e = .missing ↔ gap check_30a8bf37de5d_25 e :=
  gap_iff check_30a8bf37de5d_25 e
example : tests check_30a8bf37de5d_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第八条（节选）　电动车销售者应当建立进货检查验收和实名销售台账，
建立或设立事项
-/
def check_b9a31a5a3abc_8 : Rule := ⟨.establish, "电动车销售者", "进货检查验收和实名销售台账"⟩
theorem rule_b9a31a5a3abc_8 (e : Evidence) :
    review check_b9a31a5a3abc_8 e = .missing ↔ gap check_b9a31a5a3abc_8 e :=
  gap_iff check_b9a31a5a3abc_8 e
example : tests check_b9a31a5a3abc_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第九条（节选）　电动车维修者应当建立维修台账，
建立或设立事项
-/
def check_b9a31a5a3abc_9 : Rule := ⟨.establish, "电动车维修者", "维修台账"⟩
theorem rule_b9a31a5a3abc_9 (e : Evidence) :
    review check_b9a31a5a3abc_9 e = .missing ↔ gap check_b9a31a5a3abc_9 e :=
  gap_iff check_b9a31a5a3abc_9 e
example : tests check_b9a31a5a3abc_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第十一条（节选）　市、县（市、区）人民政府卫生健康主管部门应当建立基层首诊、双向转诊、急慢分治、上下联动的分级诊疗制度，
建立或设立事项
-/
def check_84180c84804b_11 : Rule := ⟨.establish, "市、县（市、区）人民政府卫生健康主管部门", "基层首诊、双向转诊、急慢分治、上下联动的分级诊疗制度"⟩
theorem rule_84180c84804b_11 (e : Evidence) :
    review check_84180c84804b_11 e = .missing ↔ gap check_84180c84804b_11 e :=
  gap_iff check_84180c84804b_11 e
example : tests check_84180c84804b_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第二十二条（节选）　市、县（市、区）人民政府卫生健康主管部门应当建立社区医疗机构绩效考核制度，
建立或设立事项
-/
def check_84180c84804b_22 : Rule := ⟨.establish, "市、县（市、区）人民政府卫生健康主管部门", "社区医疗机构绩效考核制度"⟩
theorem rule_84180c84804b_22 (e : Evidence) :
    review check_84180c84804b_22 e = .missing ↔ gap check_84180c84804b_22 e :=
  gap_iff check_84180c84804b_22 e
example : tests check_84180c84804b_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第四条（节选）　市、县（市、区）人民政府应当将节约用水工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7661bf7ace8c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "节约用水工作"⟩
theorem rule_7661bf7ace8c_4 (e : Evidence) :
    review check_7661bf7ace8c_4 e = .missing ↔ gap check_7661bf7ace8c_4 e :=
  gap_iff check_7661bf7ace8c_4 e
example : tests check_7661bf7ace8c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第十五条（节选）　水行政主管部门应当建立节约用水管理信息系统，
建立或设立事项
-/
def check_7661bf7ace8c_15 : Rule := ⟨.establish, "水行政主管部门", "节约用水管理信息系统"⟩
theorem rule_7661bf7ace8c_15 (e : Evidence) :
    review check_7661bf7ace8c_15 e = .missing ↔ gap check_7661bf7ace8c_15 e :=
  gap_iff check_7661bf7ace8c_15 e
example : tests check_7661bf7ace8c_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十二条（节选）　长城所在地县（市、区）文物主管部门应当建立和完善长城保护员管理制度，
建立与健全事项
-/
def check_b2f38f12b7e2_12 : Rule := ⟨.both, "长城所在地县（市、区）文物主管部门", "长城保护员管理制度"⟩
theorem rule_b2f38f12b7e2_12 (e : Evidence) :
    review check_b2f38f12b7e2_12 e = .missing ↔ gap check_b2f38f12b7e2_12 e :=
  gap_iff check_b2f38f12b7e2_12 e
example : tests check_b2f38f12b7e2_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十九条（节选）　市、县（市、区）文物主管部门应当建立长城电子档案。
建立或设立事项
-/
def check_b2f38f12b7e2_19 : Rule := ⟨.establish, "市、县（市、区）文物主管部门", "长城电子档案"⟩
theorem rule_b2f38f12b7e2_19 (e : Evidence) :
    review check_b2f38f12b7e2_19 e = .missing ↔ gap check_b2f38f12b7e2_19 e :=
  gap_iff check_b2f38f12b7e2_19 e
example : tests check_b2f38f12b7e2_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第十五条（节选）　服务机构对招聘的管护员应当建立和完善管护员管理制度，
建立与健全事项
-/
def check_f2c6e0804ee0_15 : Rule := ⟨.both, "服务机构对招聘的管护员", "管护员管理制度"⟩
theorem rule_f2c6e0804ee0_15 (e : Evidence) :
    review check_f2c6e0804ee0_15 e = .missing ↔ gap check_f2c6e0804ee0_15 e :=
  gap_iff check_f2c6e0804ee0_15 e
example : tests check_f2c6e0804ee0_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第十八条（节选）　静乐县人民政府湿地管理主管部门应当编制湿地修复方案，
编制文件
-/
def check_f2c6e0804ee0_18 : Rule := ⟨.compile, "静乐县人民政府湿地管理主管部门", "湿地修复方案"⟩
theorem rule_f2c6e0804ee0_18 (e : Evidence) :
    review check_f2c6e0804ee0_18 e = .missing ↔ gap check_f2c6e0804ee0_18 e :=
  gap_iff check_f2c6e0804ee0_18 e
example : tests check_f2c6e0804ee0_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第十一条（节选）　行政审批、市场监管、商务、城市管理等部门应当建立信息共享机制，
建立或设立事项
-/
def check_c120e6d173dc_11 : Rule := ⟨.establish, "行政审批、市场监管、商务、城市管理等部门", "信息共享机制"⟩
theorem rule_c120e6d173dc_11 (e : Evidence) :
    review check_c120e6d173dc_11 e = .missing ↔ gap check_c120e6d173dc_11 e :=
  gap_iff check_c120e6d173dc_11 e
example : tests check_c120e6d173dc_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
