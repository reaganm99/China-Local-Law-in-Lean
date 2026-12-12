import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第五条（节选）　市规划资源部门应当建立全市统一的不动产登记信息系统，
建立或设立事项
-/
def check_bf55877ae53a_5 : Rule := ⟨.establish, "市规划资源部门", "全市统一的不动产登记信息系统"⟩
theorem rule_bf55877ae53a_5 (e : Evidence) :
    review check_bf55877ae53a_5 e = .missing ↔ gap check_bf55877ae53a_5 e :=
  gap_iff check_bf55877ae53a_5 e
example : tests check_bf55877ae53a_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三十七条（节选）　市教育、人力资源社会保障、中医药管理等部门应当完善中医药继续教育制度，
健全或完善事项
-/
def check_081afdb5775d_37 : Rule := ⟨.improve, "市教育、人力资源社会保障、中医药管理等部门", "中医药继续教育制度"⟩
theorem rule_081afdb5775d_37 (e : Evidence) :
    review check_081afdb5775d_37 e = .missing ↔ gap check_081afdb5775d_37 e :=
  gap_iff check_081afdb5775d_37 e
example : tests check_081afdb5775d_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十一条（节选）　市、区人民政府应当将本行政区域内体现中华民族优秀传统文化的中医药项目列入非物质文化遗产代表性项目名录，
纳入或列入事项
-/
def check_081afdb5775d_41 : Rule := ⟨.includeIn "非物质文化遗产代表性项目名录", "市、区人民政府", "本行政区域内体现中华民族优秀传统文化的中医药项目"⟩
theorem rule_081afdb5775d_41 (e : Evidence) :
    review check_081afdb5775d_41 e = .missing ↔ gap check_081afdb5775d_41 e :=
  gap_iff check_081afdb5775d_41 e
example : tests check_081afdb5775d_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十九条（节选）　市、区人民政府应当将中医药事业发展经费纳入本级财政预算，
纳入或列入事项
-/
def check_081afdb5775d_49 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "中医药事业发展经费"⟩
theorem rule_081afdb5775d_49 (e : Evidence) :
    review check_081afdb5775d_49 e = .missing ↔ gap check_081afdb5775d_49 e :=
  gap_iff check_081afdb5775d_49 e
example : tests check_081afdb5775d_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十一条（节选）　市人力资源社会保障、中医药管理等部门应当完善薪酬待遇、职称评聘、表彰奖励等制度，
健全或完善事项
-/
def check_081afdb5775d_51 : Rule := ⟨.improve, "市人力资源社会保障、中医药管理等部门", "薪酬待遇、职称评聘、表彰奖励等制度"⟩
theorem rule_081afdb5775d_51 (e : Evidence) :
    review check_081afdb5775d_51 e = .missing ↔ gap check_081afdb5775d_51 e :=
  gap_iff check_081afdb5775d_51 e
example : tests check_081afdb5775d_51 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第十七条（节选）　市、区人民政府应当将校外实践教育所需经费列入本级财政预算，
纳入或列入事项
-/
def check_528fa7c693c3_17 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "校外实践教育所需经费"⟩
theorem rule_528fa7c693c3_17 (e : Evidence) :
    review check_528fa7c693c3_17 e = .missing ↔ gap check_528fa7c693c3_17 e :=
  gap_iff check_528fa7c693c3_17 e
example : tests check_528fa7c693c3_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第二十二条（节选）　本市应当将校外实践教育纳入教育督导的重要内容，
纳入或列入事项
-/
def check_528fa7c693c3_22 : Rule := ⟨.includeIn "教育督导的重要内容", "本市", "校外实践教育"⟩
theorem rule_528fa7c693c3_22 (e : Evidence) :
    review check_528fa7c693c3_22 e = .missing ↔ gap check_528fa7c693c3_22 e :=
  gap_iff check_528fa7c693c3_22 e
example : tests check_528fa7c693c3_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十一条（节选）　市、相关区人民政府应当建立鼓励各类人才参与乡村建设的激励机制，
建立或设立事项
-/
def check_94f4eb59eabd_51 : Rule := ⟨.establish, "市、相关区人民政府", "鼓励各类人才参与乡村建设的激励机制"⟩
theorem rule_94f4eb59eabd_51 (e : Evidence) :
    review check_94f4eb59eabd_51 e = .missing ↔ gap check_94f4eb59eabd_51 e :=
  gap_iff check_94f4eb59eabd_51 e
example : tests check_94f4eb59eabd_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十七条（节选）　市、相关区人民政府应当建立健全乡村振兴战略财政投入优先保障和持续增长机制，
建立与健全事项
-/
def check_94f4eb59eabd_57 : Rule := ⟨.both, "市、相关区人民政府", "乡村振兴战略财政投入优先保障和持续增长机制"⟩
theorem rule_94f4eb59eabd_57 (e : Evidence) :
    review check_94f4eb59eabd_57 e = .missing ↔ gap check_94f4eb59eabd_57 e :=
  gap_iff check_94f4eb59eabd_57 e
example : tests check_94f4eb59eabd_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十九条（节选）　本市鼓励社会资本参与乡村振兴，农业农村部门应当制定农业农村项目投资指南，
制定文件
-/
def check_94f4eb59eabd_59 : Rule := ⟨.formulate, "本市鼓励社会资本参与乡村振兴，农业农村部门", "农业农村项目投资指南"⟩
theorem rule_94f4eb59eabd_59 (e : Evidence) :
    review check_94f4eb59eabd_59 e = .missing ↔ gap check_94f4eb59eabd_59 e :=
  gap_iff check_94f4eb59eabd_59 e
example : tests check_94f4eb59eabd_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第五条（节选）　市和区、县人民政府应当建立健全质量奖励制度。
建立与健全事项
-/
def check_2515c7d45b79_5 : Rule := ⟨.both, "市和区、县人民政府", "质量奖励制度"⟩
theorem rule_2515c7d45b79_5 (e : Evidence) :
    review check_2515c7d45b79_5 e = .missing ↔ gap check_2515c7d45b79_5 e :=
  gap_iff check_2515c7d45b79_5 e
example : tests check_2515c7d45b79_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第九条（节选）　生产者应当建立原辅材料、零部件的进货检查验收和产品出厂检验等产品质量管理制度，
建立或设立事项
-/
def check_2515c7d45b79_9 : Rule := ⟨.establish, "生产者", "原辅材料、零部件的进货检查验收和产品出厂检验等产品质量管理制度"⟩
theorem rule_2515c7d45b79_9 (e : Evidence) :
    review check_2515c7d45b79_9 e = .missing ↔ gap check_2515c7d45b79_9 e :=
  gap_iff check_2515c7d45b79_9 e
example : tests check_2515c7d45b79_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三十二条（节选）　质量技术监督、工商行政管理、经济信息化、商务、建设交通、公安消防、卫生、食品药品监督、农业等行政管理部门应当建立执法信息抄告制度。
建立或设立事项
-/
def check_2515c7d45b79_32 : Rule := ⟨.establish, "质量技术监督、工商行政管理、经济信息化、商务、建设交通、公安消防、卫生、食品药品监督、农业等行政管理部门", "执法信息抄告制度"⟩
theorem rule_2515c7d45b79_32 (e : Evidence) :
    review check_2515c7d45b79_32 e = .missing ↔ gap check_2515c7d45b79_32 e :=
  gap_iff check_2515c7d45b79_32 e
example : tests check_2515c7d45b79_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四十条（节选）　市和区人民政府应当建立健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度。
建立与健全事项
-/
def check_638d23623fa4_40 : Rule := ⟨.both, "市和区人民政府", "对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度"⟩
theorem rule_638d23623fa4_40 (e : Evidence) :
    review check_638d23623fa4_40 e = .missing ↔ gap check_638d23623fa4_40 e :=
  gap_iff check_638d23623fa4_40 e
example : tests check_638d23623fa4_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十七条（节选）　市和区、县价格主管部门应当建立价格监测制度，
建立或设立事项
-/
def check_af5ba4684db7_17 : Rule := ⟨.establish, "市和区、县价格主管部门", "价格监测制度"⟩
theorem rule_af5ba4684db7_17 (e : Evidence) :
    review check_af5ba4684db7_17 e = .missing ↔ gap check_af5ba4684db7_17 e :=
  gap_iff check_af5ba4684db7_17 e
example : tests check_af5ba4684db7_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十一条（节选）　市、区经济信息化部门应当建立中小企业服务中心，
建立或设立事项
-/
def check_9f983cac7d49_51 : Rule := ⟨.establish, "市、区经济信息化部门", "中小企业服务中心"⟩
theorem rule_9f983cac7d49_51 (e : Evidence) :
    review check_9f983cac7d49_51 e = .missing ↔ gap check_9f983cac7d49_51 e :=
  gap_iff check_9f983cac7d49_51 e
example : tests check_9f983cac7d49_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十七条（节选）　市高级人民法院应当建立健全对从事司法委托的鉴定、资产评估、审计审价等中介机构的遴选、评价、考核规则和标准，
建立与健全事项
-/
def check_9f983cac7d49_87 : Rule := ⟨.both, "市高级人民法院", "对从事司法委托的鉴定、资产评估、审计审价等中介机构的遴选、评价、考核规则和标准"⟩
theorem rule_9f983cac7d49_87 (e : Evidence) :
    review check_9f983cac7d49_87 e = .missing ↔ gap check_9f983cac7d49_87 e :=
  gap_iff check_9f983cac7d49_87 e
example : tests check_9f983cac7d49_87 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第十条（节选）　市、区人民政府应当将促进会展业发展的经费纳入本级财政预算，
纳入或列入事项
-/
def check_56181f5cf451_10 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "促进会展业发展的经费"⟩
theorem rule_56181f5cf451_10 (e : Evidence) :
    review check_56181f5cf451_10 e = .missing ↔ gap check_56181f5cf451_10 e :=
  gap_iff check_56181f5cf451_10 e
example : tests check_56181f5cf451_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第十三条（节选）　市公积金管理中心和受托银行应当建立住房公积金信息化管理运作系统，
建立或设立事项
-/
def check_0ef1299d72aa_13 : Rule := ⟨.establish, "市公积金管理中心和受托银行", "住房公积金信息化管理运作系统"⟩
theorem rule_0ef1299d72aa_13 (e : Evidence) :
    review check_0ef1299d72aa_13 e = .missing ↔ gap check_0ef1299d72aa_13 e :=
  gap_iff check_0ef1299d72aa_13 e
example : tests check_0ef1299d72aa_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第十二条（节选）　体育、卫生健康、民政部门和工会等应当健全运动促进健康工作协同机制，
健全或完善事项
-/
def check_5ebc768aea75_12 : Rule := ⟨.improve, "体育、卫生健康、民政部门和工会等", "运动促进健康工作协同机制"⟩
theorem rule_5ebc768aea75_12 (e : Evidence) :
    review check_5ebc768aea75_12 e = .missing ↔ gap check_5ebc768aea75_12 e :=
  gap_iff check_5ebc768aea75_12 e
example : tests check_5ebc768aea75_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第十三条（节选）　区和乡镇人民政府、街道办事处应当将全民健身公共服务纳入十五分钟社区生活圈和乡村社区生活圈建设内容，
纳入或列入事项
-/
def check_5ebc768aea75_13 : Rule := ⟨.includeIn "十五分钟社区生活圈和乡村社区生活圈建设内容", "区和乡镇人民政府、街道办事处", "全民健身公共服务"⟩
theorem rule_5ebc768aea75_13 (e : Evidence) :
    review check_5ebc768aea75_13 e = .missing ↔ gap check_5ebc768aea75_13 e :=
  gap_iff check_5ebc768aea75_13 e
example : tests check_5ebc768aea75_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第四十二条（节选）　市、区单项体育协会应当健全内部治理机制，
健全或完善事项
-/
def check_5ebc768aea75_42 : Rule := ⟨.improve, "市、区单项体育协会", "内部治理机制"⟩
theorem rule_5ebc768aea75_42 (e : Evidence) :
    review check_5ebc768aea75_42 e = .missing ↔ gap check_5ebc768aea75_42 e :=
  gap_iff check_5ebc768aea75_42 e
example : tests check_5ebc768aea75_42 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第五十四条（节选）　市、区人民政府应当将体育事业经费列入本级财政预算，
纳入或列入事项
-/
def check_5ebc768aea75_54 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "体育事业经费"⟩
theorem rule_5ebc768aea75_54 (e : Evidence) :
    review check_5ebc768aea75_54 e = .missing ↔ gap check_5ebc768aea75_54 e :=
  gap_iff check_5ebc768aea75_54 e
example : tests check_5ebc768aea75_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第五条（节选）　市、区人民政府应当将供水事业纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_40a5d7374c2c_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "供水事业"⟩
theorem rule_40a5d7374c2c_5 (e : Evidence) :
    review check_40a5d7374c2c_5 e = .missing ↔ gap check_40a5d7374c2c_5 e :=
  gap_iff check_40a5d7374c2c_5 e
example : tests check_40a5d7374c2c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第四十二条（节选）　供电企业应当将电力用户拖欠电费等信息纳入市公共信用信息服务平台。
纳入或列入事项
-/
def check_bcdf40d25b74_42 : Rule := ⟨.includeIn "市公共信用信息服务平台", "供电企业", "电力用户拖欠电费等信息"⟩
theorem rule_bcdf40d25b74_42 (e : Evidence) :
    review check_bcdf40d25b74_42 e = .missing ↔ gap check_bcdf40d25b74_42 e :=
  gap_iff check_bcdf40d25b74_42 e
example : tests check_bcdf40d25b74_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第十四条（节选）　乡镇、街道、居（村）民委员会应当设立人民调解委员会。
建立或设立事项
-/
def check_6fc2556db1f8_14 : Rule := ⟨.establish, "乡镇、街道、居（村）民委员会", "人民调解委员会"⟩
theorem rule_6fc2556db1f8_14 (e : Evidence) :
    review check_6fc2556db1f8_14 e = .missing ↔ gap check_6fc2556db1f8_14 e :=
  gap_iff check_6fc2556db1f8_14 e
example : tests check_6fc2556db1f8_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十四条（节选）　人民法院应当完善相关审查程序和考核机制，
健全或完善事项
-/
def check_6fc2556db1f8_54 : Rule := ⟨.improve, "人民法院", "相关审查程序和考核机制"⟩
theorem rule_6fc2556db1f8_54 (e : Evidence) :
    review check_6fc2556db1f8_54 e = .missing ↔ gap check_6fc2556db1f8_54 e :=
  gap_iff check_6fc2556db1f8_54 e
example : tests check_6fc2556db1f8_54 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十一条（节选）　市科技、财政行政管理部门应当完善科技创新券的申领、使用、兑付等工作机制，
健全或完善事项
-/
def check_3530722c2e52_21 : Rule := ⟨.improve, "市科技、财政行政管理部门", "科技创新券的申领、使用、兑付等工作机制"⟩
theorem rule_3530722c2e52_21 (e : Evidence) :
    review check_3530722c2e52_21 e = .missing ↔ gap check_3530722c2e52_21 e :=
  gap_iff check_3530722c2e52_21 e
example : tests check_3530722c2e52_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十三条（节选）　市科技、财政等行政管理部门应当建立大型科学仪器设施信息互通机制。
建立或设立事项
-/
def check_3530722c2e52_23 : Rule := ⟨.establish, "市科技、财政等行政管理部门", "大型科学仪器设施信息互通机制"⟩
theorem rule_3530722c2e52_23 (e : Evidence) :
    review check_3530722c2e52_23 e = .missing ↔ gap check_3530722c2e52_23 e :=
  gap_iff check_3530722c2e52_23 e
example : tests check_3530722c2e52_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第十条（节选）　市、区人民政府应当将促进家庭农场发展的经费纳入本级财政预算，
纳入或列入事项
-/
def check_b4a32d80851a_10 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "促进家庭农场发展的经费"⟩
theorem rule_b4a32d80851a_10 (e : Evidence) :
    review check_b4a32d80851a_10 e = .missing ↔ gap check_b4a32d80851a_10 e :=
  gap_iff check_b4a32d80851a_10 e
example : tests check_b4a32d80851a_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第七条（节选）　电力企业应当建立供电故障报修服务制度，
建立或设立事项
-/
def check_6db54d7417f6_7 : Rule := ⟨.establish, "电力企业", "供电故障报修服务制度"⟩
theorem rule_6db54d7417f6_7 (e : Evidence) :
    review check_6db54d7417f6_7 e = .missing ↔ gap check_6db54d7417f6_7 e :=
  gap_iff check_6db54d7417f6_7 e
example : tests check_6db54d7417f6_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第六条（节选）　各级国家机关应当建立、健全人民建议征集制度，
建立与健全事项
-/
def check_aed97cad5d74_6 : Rule := ⟨.both, "各级国家机关", "人民建议征集制度"⟩
theorem rule_aed97cad5d74_6 (e : Evidence) :
    review check_aed97cad5d74_6 e = .missing ↔ gap check_aed97cad5d74_6 e :=
  gap_iff check_aed97cad5d74_6 e
example : tests check_aed97cad5d74_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第十四条（节选）　各级人民政府及其有关部门应当建立健全公共卫生安全防护网络，
建立与健全事项
-/
def check_ebc060a6c84f_14 : Rule := ⟨.both, "各级人民政府及其有关部门", "公共卫生安全防护网络"⟩
theorem rule_ebc060a6c84f_14 (e : Evidence) :
    review check_ebc060a6c84f_14 e = .missing ↔ gap check_ebc060a6c84f_14 e :=
  gap_iff check_ebc060a6c84f_14 e
example : tests check_ebc060a6c84f_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第十六条（节选）　机关、企事业单位、社会组织应当建立健全本单位公共卫生管理制度，
建立与健全事项
-/
def check_ebc060a6c84f_16 : Rule := ⟨.both, "机关、企事业单位、社会组织", "本单位公共卫生管理制度"⟩
theorem rule_ebc060a6c84f_16 (e : Evidence) :
    review check_ebc060a6c84f_16 e = .missing ↔ gap check_ebc060a6c84f_16 e :=
  gap_iff check_ebc060a6c84f_16 e
example : tests check_ebc060a6c84f_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五十七条（节选）　市、区人民政府及其有关部门应当制定复工复产复市方案，
制定文件
-/
def check_ebc060a6c84f_57 : Rule := ⟨.formulate, "市、区人民政府及其有关部门", "复工复产复市方案"⟩
theorem rule_ebc060a6c84f_57 (e : Evidence) :
    review check_ebc060a6c84f_57 e = .missing ↔ gap check_ebc060a6c84f_57 e :=
  gap_iff check_ebc060a6c84f_57 e
example : tests check_ebc060a6c84f_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十三条（节选）　市、区卫生健康部门应当建立公共卫生事件应急心理援助和危机干预机制，
建立或设立事项
-/
def check_ebc060a6c84f_73 : Rule := ⟨.establish, "市、区卫生健康部门", "公共卫生事件应急心理援助和危机干预机制"⟩
theorem rule_ebc060a6c84f_73 (e : Evidence) :
    review check_ebc060a6c84f_73 e = .missing ↔ gap check_ebc060a6c84f_73 e :=
  gap_iff check_ebc060a6c84f_73 e
example : tests check_ebc060a6c84f_73 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十四条（节选）　公共图书馆应当建立健全管理制度，
建立与健全事项
-/
def check_c502f98652d6_14 : Rule := ⟨.both, "公共图书馆", "管理制度"⟩
theorem rule_c502f98652d6_14 (e : Evidence) :
    review check_c502f98652d6_14 e = .missing ↔ gap check_c502f98652d6_14 e :=
  gap_iff check_c502f98652d6_14 e
example : tests check_c502f98652d6_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十一条（节选）　公共图书馆应当建立健全安全管理制度，
建立与健全事项
-/
def check_c502f98652d6_21 : Rule := ⟨.both, "公共图书馆", "安全管理制度"⟩
theorem rule_c502f98652d6_21 (e : Evidence) :
    review check_c502f98652d6_21 e = .missing ↔ gap check_c502f98652d6_21 e :=
  gap_iff check_c502f98652d6_21 e
example : tests check_c502f98652d6_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第四条（节选）　各级人民政府是本行政区域公共文化服务的责任主体，应当将公共文化服务工作纳入政府目标责任考核。
纳入或列入事项
-/
def check_59b5edb871ff_4 : Rule := ⟨.includeIn "政府目标责任考核", "各级人民政府是本行政区域公共文化服务的责任主体，", "公共文化服务工作"⟩
theorem rule_59b5edb871ff_4 (e : Evidence) :
    review check_59b5edb871ff_4 e = .missing ↔ gap check_59b5edb871ff_4 e :=
  gap_iff check_59b5edb871ff_4 e
example : tests check_59b5edb871ff_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十四条（节选）　公共文化服务购买主体应当建立健全内部监督管理制度，
建立与健全事项
-/
def check_59b5edb871ff_54 : Rule := ⟨.both, "公共文化服务购买主体", "内部监督管理制度"⟩
theorem rule_59b5edb871ff_54 (e : Evidence) :
    review check_59b5edb871ff_54 e = .missing ↔ gap check_59b5edb871ff_54 e :=
  gap_iff check_59b5edb871ff_54 e
example : tests check_59b5edb871ff_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第六十二条（节选）　公益性文化事业单位应当完善内部考核制度，
健全或完善事项
-/
def check_59b5edb871ff_62 : Rule := ⟨.improve, "公益性文化事业单位", "内部考核制度"⟩
theorem rule_59b5edb871ff_62 (e : Evidence) :
    review check_59b5edb871ff_62 e = .missing ↔ gap check_59b5edb871ff_62 e :=
  gap_iff check_59b5edb871ff_62 e
example : tests check_59b5edb871ff_62 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第四十三条（节选）　市运输管理处、区运输管理机构和经营者应当建立投诉受理制度，
建立或设立事项
-/
def check_af824487afce_43 : Rule := ⟨.establish, "市运输管理处、区运输管理机构和经营者", "投诉受理制度"⟩
theorem rule_af824487afce_43 (e : Evidence) :
    review check_af824487afce_43 e = .missing ↔ gap check_af824487afce_43 e :=
  gap_iff check_af824487afce_43 e
example : tests check_af824487afce_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十八条（节选）　市人民政府应当完善农村公路养护资金补助机制，
健全或完善事项
-/
def check_a738fb39af4d_28 : Rule := ⟨.improve, "市人民政府", "农村公路养护资金补助机制"⟩
theorem rule_a738fb39af4d_28 (e : Evidence) :
    review check_a738fb39af4d_28 e = .missing ↔ gap check_a738fb39af4d_28 e :=
  gap_iff check_a738fb39af4d_28 e
example : tests check_a738fb39af4d_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十八条（节选）　市运输管理处、区运输管理机构和出租汽车经营企业应当建立投诉受理制度，
建立或设立事项
-/
def check_b73823c17155_38 : Rule := ⟨.establish, "市运输管理处、区运输管理机构和出租汽车经营企业", "投诉受理制度"⟩
theorem rule_b73823c17155_38 (e : Evidence) :
    review check_b73823c17155_38 e = .missing ↔ gap check_b73823c17155_38 e :=
  gap_iff check_b73823c17155_38 e
example : tests check_b73823c17155_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第五十五条（节选）　制定浦东新区法规，应当建立市委领导的统筹协调机制，
建立或设立事项
-/
def check_46784262d050_55 : Rule := ⟨.establish, "制定浦东新区法规，", "市委领导的统筹协调机制"⟩
theorem rule_46784262d050_55 (e : Evidence) :
    review check_46784262d050_55 e = .missing ↔ gap check_46784262d050_55 e :=
  gap_iff check_46784262d050_55 e
example : tests check_46784262d050_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十条（节选）　市人民代表大会常务委员会应当建立常态化工作机制，
建立或设立事项
-/
def check_46784262d050_60 : Rule := ⟨.establish, "市人民代表大会常务委员会", "常态化工作机制"⟩
theorem rule_46784262d050_60 (e : Evidence) :
    review check_46784262d050_60 e = .missing ↔ gap check_46784262d050_60 e :=
  gap_iff check_46784262d050_60 e
example : tests check_46784262d050_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第二条（节选）　区人大常委会应当将街道人大工作纳入总体工作安排，
纳入或列入事项
-/
def check_6922a75821e5_2 : Rule := ⟨.includeIn "总体工作安排", "区人大常委会", "街道人大工作"⟩
theorem rule_6922a75821e5_2 (e : Evidence) :
    review check_6922a75821e5_2 e = .missing ↔ gap check_6922a75821e5_2 e :=
  gap_iff check_6922a75821e5_2 e
example : tests check_6922a75821e5_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第十七条（节选）　人大街道工委开展人大基层立法联系点相关工作时，应当健全工作机制，
健全或完善事项
-/
def check_6922a75821e5_17 : Rule := ⟨.improve, "人大街道工委开展人大基层立法联系点相关工作时，", "工作机制"⟩
theorem rule_6922a75821e5_17 (e : Evidence) :
    review check_6922a75821e5_17 e = .missing ↔ gap check_6922a75821e5_17 e :=
  gap_iff check_6922a75821e5_17 e
example : tests check_6922a75821e5_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十一条（节选）　市、区人民政府应当健全医疗保障基金监督管理机制，
健全或完善事项
-/
def check_ce5b2d44e722_51 : Rule := ⟨.improve, "市、区人民政府", "医疗保障基金监督管理机制"⟩
theorem rule_ce5b2d44e722_51 (e : Evidence) :
    review check_ce5b2d44e722_51 e = .missing ↔ gap check_ce5b2d44e722_51 e :=
  gap_iff check_ce5b2d44e722_51 e
example : tests check_ce5b2d44e722_51 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第二十七条（节选）　经营者应当建立便捷、高效的投诉处理机制，
建立或设立事项
-/
def check_99fe222c87bb_27 : Rule := ⟨.establish, "经营者", "便捷、高效的投诉处理机制"⟩
theorem rule_99fe222c87bb_27 (e : Evidence) :
    review check_99fe222c87bb_27 e = .missing ↔ gap check_99fe222c87bb_27 e :=
  gap_iff check_99fe222c87bb_27 e
example : tests check_99fe222c87bb_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第五十条（节选）　本市建立健全绿色低碳供应链管理服务体系，市发展改革、商务、生态环境、经济信息化、市场监管等部门应当建立完善产品碳足迹相关核算评价体系、标准与计量体系、基础数据库，
建立与健全事项
-/
def check_0805a830aefd_50 : Rule := ⟨.both, "本市建立健全绿色低碳供应链管理服务体系，市发展改革、商务、生态环境、经济信息化、市场监管等部门", "产品碳足迹相关核算评价体系、标准与计量体系、基础数据库"⟩
theorem rule_0805a830aefd_50 (e : Evidence) :
    review check_0805a830aefd_50 e = .missing ↔ gap check_0805a830aefd_50 e :=
  gap_iff check_0805a830aefd_50 e
example : tests check_0805a830aefd_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第二十二条（节选）　编制发展规划、专项规划和区域规划应当健全专家咨询论证制度。
健全或完善事项
-/
def check_0cdb7b1f3301_22 : Rule := ⟨.improve, "编制发展规划、专项规划和区域规划", "专家咨询论证制度"⟩
theorem rule_0cdb7b1f3301_22 (e : Evidence) :
    review check_0cdb7b1f3301_22 e = .missing ↔ gap check_0cdb7b1f3301_22 e :=
  gap_iff check_0cdb7b1f3301_22 e
example : tests check_0cdb7b1f3301_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第十二条（节选）　常务委员会开展监督工作，应当制定年度监督工作计划，
制定文件
-/
def check_c63def2813fc_12 : Rule := ⟨.formulate, "常务委员会开展监督工作，", "年度监督工作计划"⟩
theorem rule_c63def2813fc_12 (e : Evidence) :
    review check_c63def2813fc_12 e = .missing ↔ gap check_c63def2813fc_12 e :=
  gap_iff check_c63def2813fc_12 e
example : tests check_c63def2813fc_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第十五条（节选）　市场经营管理者应当制定市场内的有关管理制度，
制定文件
-/
def check_4f1af66b8aff_15 : Rule := ⟨.formulate, "市场经营管理者", "市场内的有关管理制度"⟩
theorem rule_4f1af66b8aff_15 (e : Evidence) :
    review check_4f1af66b8aff_15 e = .missing ↔ gap check_4f1af66b8aff_15 e :=
  gap_iff check_4f1af66b8aff_15 e
example : tests check_4f1af66b8aff_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第二十八条（节选）　经营涉及人体健康、生命安全的商品以及重要的生产资料商品，场内经营者应当建立购货销货台账，
建立或设立事项
-/
def check_4f1af66b8aff_28 : Rule := ⟨.establish, "经营涉及人体健康、生命安全的商品以及重要的生产资料商品，场内经营者", "购货销货台账"⟩
theorem rule_4f1af66b8aff_28 (e : Evidence) :
    review check_4f1af66b8aff_28 e = .missing ↔ gap check_4f1af66b8aff_28 e :=
  gap_iff check_4f1af66b8aff_28 e
example : tests check_4f1af66b8aff_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第八条（节选）　居民委员会、村民委员会应当将国防教育纳入精神文明建设工作，
纳入或列入事项
-/
def check_0da91c4e8402_8 : Rule := ⟨.includeIn "精神文明建设工作", "居民委员会、村民委员会", "国防教育"⟩
theorem rule_0da91c4e8402_8 (e : Evidence) :
    review check_0da91c4e8402_8 e = .missing ↔ gap check_0da91c4e8402_8 e :=
  gap_iff check_0da91c4e8402_8 e
example : tests check_0da91c4e8402_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第十四条（节选）　企业事业单位、民办非企业单位应当将国防教育列入职工教育计划，
纳入或列入事项
-/
def check_0da91c4e8402_14 : Rule := ⟨.includeIn "职工教育计划", "企业事业单位、民办非企业单位", "国防教育"⟩
theorem rule_0da91c4e8402_14 (e : Evidence) :
    review check_0da91c4e8402_14 e = .missing ↔ gap check_0da91c4e8402_14 e :=
  gap_iff check_0da91c4e8402_14 e
example : tests check_0da91c4e8402_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第十二条（节选）　市、区人民政府应当将土壤污染防治工作纳入国民经济和社会发展规划、生态环境保护规划。
纳入或列入事项
-/
def check_8b94bdea824c_12 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "市、区人民政府", "土壤污染防治工作"⟩
theorem rule_8b94bdea824c_12 (e : Evidence) :
    review check_8b94bdea824c_12 e = .missing ↔ gap check_8b94bdea824c_12 e :=
  gap_iff check_8b94bdea824c_12 e
example : tests check_8b94bdea824c_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第十三条（节选）　本市新城、国务院和市人民政府批准设立的经济开发区应当制定综合管沟规划。
制定文件
-/
def check_4e0a855a74b7_13 : Rule := ⟨.formulate, "本市新城、国务院和市人民政府批准设立的经济开发区", "综合管沟规划"⟩
theorem rule_4e0a855a74b7_13 (e : Evidence) :
    review check_4e0a855a74b7_13 e = .missing ↔ gap check_4e0a855a74b7_13 e :=
  gap_iff check_4e0a855a74b7_13 e
example : tests check_4e0a855a74b7_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三十条（节选）　市和区、县地名办应当建立地名资料管理制度，
建立或设立事项
-/
def check_ca0bdcdcb82c_30 : Rule := ⟨.establish, "市和区、县地名办", "地名资料管理制度"⟩
theorem rule_ca0bdcdcb82c_30 (e : Evidence) :
    review check_ca0bdcdcb82c_30 e = .missing ↔ gap check_ca0bdcdcb82c_30 e :=
  gap_iff check_ca0bdcdcb82c_30 e
example : tests check_ca0bdcdcb82c_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第三十条（节选）　市规划资源、水务、住房城乡建设、交通行政管理部门应当建立工作协调制度，
建立或设立事项
-/
def check_655bb45f217c_30 : Rule := ⟨.establish, "市规划资源、水务、住房城乡建设、交通行政管理部门", "工作协调制度"⟩
theorem rule_655bb45f217c_30 (e : Evidence) :
    review check_655bb45f217c_30 e = .missing ↔ gap check_655bb45f217c_30 e :=
  gap_iff check_655bb45f217c_30 e
example : tests check_655bb45f217c_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五十四条（节选）　市发展改革、经济信息化、农业、生态环境、财政等有关部门应当制定相关政策，
制定文件
-/
def check_8cf39f0bccc5_54 : Rule := ⟨.formulate, "市发展改革、经济信息化、农业、生态环境、财政等有关部门", "相关政策"⟩
theorem rule_8cf39f0bccc5_54 (e : Evidence) :
    review check_8cf39f0bccc5_54 e = .missing ↔ gap check_8cf39f0bccc5_54 e :=
  gap_iff check_8cf39f0bccc5_54 e
example : tests check_8cf39f0bccc5_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第二十四条（节选）　幼儿园和托育机构应当建立健全信息公示制度，
建立与健全事项
-/
def check_c1af9d7fab8a_24 : Rule := ⟨.both, "幼儿园和托育机构", "信息公示制度"⟩
theorem rule_c1af9d7fab8a_24 (e : Evidence) :
    review check_c1af9d7fab8a_24 e = .missing ↔ gap check_c1af9d7fab8a_24 e :=
  gap_iff check_c1af9d7fab8a_24 e
example : tests check_c1af9d7fab8a_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十五条（节选）　教育、卫生健康等部门和妇女联合会应当健全家庭科学育儿指导机制，
健全或完善事项
-/
def check_c1af9d7fab8a_45 : Rule := ⟨.improve, "教育、卫生健康等部门和妇女联合会", "家庭科学育儿指导机制"⟩
theorem rule_c1af9d7fab8a_45 (e : Evidence) :
    review check_c1af9d7fab8a_45 e = .missing ↔ gap check_c1af9d7fab8a_45 e :=
  gap_iff check_c1af9d7fab8a_45 e
example : tests check_c1af9d7fab8a_45 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十三条（节选）　市教育部门应当建立健全学前教育与托育服务信息服务平台，
建立与健全事项
-/
def check_c1af9d7fab8a_53 : Rule := ⟨.both, "市教育部门", "学前教育与托育服务信息服务平台"⟩
theorem rule_c1af9d7fab8a_53 (e : Evidence) :
    review check_c1af9d7fab8a_53 e = .missing ↔ gap check_c1af9d7fab8a_53 e :=
  gap_iff check_c1af9d7fab8a_53 e
example : tests check_c1af9d7fab8a_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十八条（节选）　教育、卫生健康部门应当健全学前教育与托育服务质量评估监测体系，
健全或完善事项
-/
def check_c1af9d7fab8a_58 : Rule := ⟨.improve, "教育、卫生健康部门", "学前教育与托育服务质量评估监测体系"⟩
theorem rule_c1af9d7fab8a_58 (e : Evidence) :
    review check_c1af9d7fab8a_58 e = .missing ↔ gap check_c1af9d7fab8a_58 e :=
  gap_iff check_c1af9d7fab8a_58 e
example : tests check_c1af9d7fab8a_58 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第十五条（节选）　市、区人民政府应当建立健全本行政区域安全风险防控体系。
建立与健全事项
-/
def check_52431c4bad2c_15 : Rule := ⟨.both, "市、区人民政府", "本行政区域安全风险防控体系"⟩
theorem rule_52431c4bad2c_15 (e : Evidence) :
    review check_52431c4bad2c_15 e = .missing ↔ gap check_52431c4bad2c_15 e :=
  gap_iff check_52431c4bad2c_15 e
example : tests check_52431c4bad2c_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第四十四条（节选）　生产经营单位应当建立安全生产教育和培训档案，
建立或设立事项
-/
def check_52431c4bad2c_44 : Rule := ⟨.establish, "生产经营单位", "安全生产教育和培训档案"⟩
theorem rule_52431c4bad2c_44 (e : Evidence) :
    review check_52431c4bad2c_44 e = .missing ↔ gap check_52431c4bad2c_44 e :=
  gap_iff check_52431c4bad2c_44 e
example : tests check_52431c4bad2c_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七十三条（节选）　负有安全生产监督管理职责的部门和乡镇人民政府、街道办事处、功能区应当建立健全有关机构、专家和专业人士的遴选、考核、奖酬、回避等制度。
建立与健全事项
-/
def check_52431c4bad2c_73 : Rule := ⟨.both, "负有安全生产监督管理职责的部门和乡镇人民政府、街道办事处、功能区", "有关机构、专家和专业人士的遴选、考核、奖酬、回避等制度"⟩
theorem rule_52431c4bad2c_73 (e : Evidence) :
    review check_52431c4bad2c_73 e = .missing ↔ gap check_52431c4bad2c_73 e :=
  gap_iff check_52431c4bad2c_73 e
example : tests check_52431c4bad2c_73 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七十五条（节选）　市、区人民政府应当建立、健全安全生产应急救援体系，
建立与健全事项
-/
def check_52431c4bad2c_75 : Rule := ⟨.both, "市、区人民政府", "安全生产应急救援体系"⟩
theorem rule_52431c4bad2c_75 (e : Evidence) :
    review check_52431c4bad2c_75 e = .missing ↔ gap check_52431c4bad2c_75 e :=
  gap_iff check_52431c4bad2c_75 e
example : tests check_52431c4bad2c_75 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二十三条（节选）　宗教活动场所应当制定突发事件应急预案，
制定文件
-/
def check_d24e8c610dab_23 : Rule := ⟨.formulate, "宗教活动场所", "突发事件应急预案"⟩
theorem rule_d24e8c610dab_23 (e : Evidence) :
    review check_d24e8c610dab_23 e = .missing ↔ gap check_d24e8c610dab_23 e :=
  gap_iff check_d24e8c610dab_23 e
example : tests check_d24e8c610dab_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十九条（节选）　市、区人民代表大会常务委员会应当建立本市各级人民代表大会代表之间的联系制度，
建立或设立事项
-/
def check_862463fa6200_49 : Rule := ⟨.establish, "市、区人民代表大会常务委员会", "本市各级人民代表大会代表之间的联系制度"⟩
theorem rule_862463fa6200_49 (e : Evidence) :
    review check_862463fa6200_49 e = .missing ↔ gap check_862463fa6200_49 e :=
  gap_iff check_862463fa6200_49 e
example : tests check_862463fa6200_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十三条（节选）　市、区人民代表大会常务委员会的代表工作机构，区人民代表大会常务委员会街道工作委员会，乡、镇人民代表大会代表联络机构应当建立相互联系机制。
建立或设立事项
-/
def check_862463fa6200_53 : Rule := ⟨.establish, "市、区人民代表大会常务委员会的代表工作机构，区人民代表大会常务委员会街道工作委员会，乡、镇人民代表大会代表联络机构", "相互联系机制"⟩
theorem rule_862463fa6200_53 (e : Evidence) :
    review check_862463fa6200_53 e = .missing ↔ gap check_862463fa6200_53 e :=
  gap_iff check_862463fa6200_53 e
example : tests check_862463fa6200_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十条（节选）　村应当建立农业服务组织，
建立或设立事项
-/
def check_ddc7d9b8d56c_10 : Rule := ⟨.establish, "村", "农业服务组织"⟩
theorem rule_ddc7d9b8d56c_10 (e : Evidence) :
    review check_ddc7d9b8d56c_10 e = .missing ↔ gap check_ddc7d9b8d56c_10 e :=
  gap_iff check_ddc7d9b8d56c_10 e
example : tests check_ddc7d9b8d56c_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第四条（节选）　市、区人民政府应当将农民专业合作社发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e04cbaf9dbe2_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "农民专业合作社发展"⟩
theorem rule_e04cbaf9dbe2_4 (e : Evidence) :
    review check_e04cbaf9dbe2_4 e = .missing ↔ gap check_e04cbaf9dbe2_4 e :=
  gap_iff check_e04cbaf9dbe2_4 e
example : tests check_e04cbaf9dbe2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十六条（节选）　市、区人民政府应当将促进农民专业合作社发展的经费纳入本级财政预算，
纳入或列入事项
-/
def check_e04cbaf9dbe2_26 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "促进农民专业合作社发展的经费"⟩
theorem rule_e04cbaf9dbe2_26 (e : Evidence) :
    review check_e04cbaf9dbe2_26 e = .missing ↔ gap check_e04cbaf9dbe2_26 e :=
  gap_iff check_e04cbaf9dbe2_26 e
example : tests check_e04cbaf9dbe2_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十七条（节选）　各级语言文字工作委员会应当建立监测工作网络，
建立或设立事项
-/
def check_073535fbf1cb_17 : Rule := ⟨.establish, "各级语言文字工作委员会", "监测工作网络"⟩
theorem rule_073535fbf1cb_17 (e : Evidence) :
    review check_073535fbf1cb_17 e = .missing ↔ gap check_073535fbf1cb_17 e :=
  gap_iff check_073535fbf1cb_17 e
example : tests check_073535fbf1cb_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第二十六条（节选）　对义务教育年龄段内不能到学校就读的重度残疾儿童、少年，教育部门应当建立统一的学籍管理制度，
建立或设立事项
-/
def check_017a46b6a220_26 : Rule := ⟨.establish, "对义务教育年龄段内不能到学校就读的重度残疾儿童、少年，教育部门", "统一的学籍管理制度"⟩
theorem rule_017a46b6a220_26 (e : Evidence) :
    review check_017a46b6a220_26 e = .missing ↔ gap check_017a46b6a220_26 e :=
  gap_iff check_017a46b6a220_26 e
example : tests check_017a46b6a220_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二十三条（节选）　各级人民政府、街道办事处以及承担突发事件处置职能的政府部门和单位，应当建立二十四小时值守应急制度。
建立或设立事项
-/
def check_65cd11a7a5ee_23 : Rule := ⟨.establish, "各级人民政府、街道办事处以及承担突发事件处置职能的政府部门和单位，", "二十四小时值守应急制度"⟩
theorem rule_65cd11a7a5ee_23 (e : Evidence) :
    review check_65cd11a7a5ee_23 e = .missing ↔ gap check_65cd11a7a5ee_23 e :=
  gap_iff check_65cd11a7a5ee_23 e
example : tests check_65cd11a7a5ee_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第八条（节选）　审计机关应当建立审计人员交流制度，
建立或设立事项
-/
def check_6bc15019d46f_8 : Rule := ⟨.establish, "审计机关", "审计人员交流制度"⟩
theorem rule_6bc15019d46f_8 (e : Evidence) :
    review check_6bc15019d46f_8 e = .missing ↔ gap check_6bc15019d46f_8 e :=
  gap_iff check_6bc15019d46f_8 e
example : tests check_6bc15019d46f_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第四条（节选）　市、区人民政府应当将家政服务业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_473182527b7b_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区人民政府", "家政服务业"⟩
theorem rule_473182527b7b_4 (e : Evidence) :
    review check_473182527b7b_4 e = .missing ↔ gap check_473182527b7b_4 e :=
  gap_iff check_473182527b7b_4 e
example : tests check_473182527b7b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十八条（节选）　人力资源社会保障、教育等部门应当制定相关扶持政策，
制定文件
-/
def check_cec54cbf2876_48 : Rule := ⟨.formulate, "人力资源社会保障、教育等部门", "相关扶持政策"⟩
theorem rule_cec54cbf2876_48 (e : Evidence) :
    review check_cec54cbf2876_48 e = .missing ↔ gap check_cec54cbf2876_48 e :=
  gap_iff check_cec54cbf2876_48 e
example : tests check_cec54cbf2876_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十九条（节选）　用人单位应当建立职业培训制度，
建立或设立事项
-/
def check_cec54cbf2876_49 : Rule := ⟨.establish, "用人单位", "职业培训制度"⟩
theorem rule_cec54cbf2876_49 (e : Evidence) :
    review check_cec54cbf2876_49 e = .missing ↔ gap check_cec54cbf2876_49 e :=
  gap_iff check_cec54cbf2876_49 e
example : tests check_cec54cbf2876_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十四条（节选）　市、区人民政府应当制定优惠政策和具体扶持保护措施，
制定文件
-/
def check_cec54cbf2876_64 : Rule := ⟨.formulate, "市、区人民政府", "优惠政策和具体扶持保护措施"⟩
theorem rule_cec54cbf2876_64 (e : Evidence) :
    review check_cec54cbf2876_64 e = .missing ↔ gap check_cec54cbf2876_64 e :=
  gap_iff check_cec54cbf2876_64 e
example : tests check_cec54cbf2876_64 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第十四条（节选）　市、区人民政府应当完善市容环境卫生管理责任考核制度。
健全或完善事项
-/
def check_99d08ad3a950_14 : Rule := ⟨.improve, "市、区人民政府", "市容环境卫生管理责任考核制度"⟩
theorem rule_99d08ad3a950_14 (e : Evidence) :
    review check_99d08ad3a950_14 e = .missing ↔ gap check_99d08ad3a950_14 e :=
  gap_iff check_99d08ad3a950_14 e
example : tests check_99d08ad3a950_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第六十三条（节选）　市、区绿化市容部门应当建立市容环境质量评价体系，
建立或设立事项
-/
def check_99d08ad3a950_63 : Rule := ⟨.establish, "市、区绿化市容部门", "市容环境质量评价体系"⟩
theorem rule_99d08ad3a950_63 (e : Evidence) :
    review check_99d08ad3a950_63 e = .missing ↔ gap check_99d08ad3a950_63 e :=
  gap_iff check_99d08ad3a950_63 e
example : tests check_99d08ad3a950_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第四十九条（节选）　建设行政管理部门和其他有关部门应当建立信用信息数据库，
建立或设立事项
-/
def check_0520e5e1d2ae_49 : Rule := ⟨.establish, "建设行政管理部门和其他有关部门", "信用信息数据库"⟩
theorem rule_0520e5e1d2ae_49 (e : Evidence) :
    review check_0520e5e1d2ae_49 e = .missing ↔ gap check_0520e5e1d2ae_49 e :=
  gap_iff check_0520e5e1d2ae_49 e
example : tests check_0520e5e1d2ae_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第六条（节选）　学校应当将培养志愿服务意识纳入青少年思想品德教育内容，
纳入或列入事项
-/
def check_bfa4b7a34e12_6 : Rule := ⟨.includeIn "青少年思想品德教育内容", "学校", "培养志愿服务意识"⟩
theorem rule_bfa4b7a34e12_6 (e : Evidence) :
    review check_bfa4b7a34e12_6 e = .missing ↔ gap check_bfa4b7a34e12_6 e :=
  gap_iff check_bfa4b7a34e12_6 e
example : tests check_bfa4b7a34e12_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第十七条（节选）　市卫生健康行政部门、市交通部门、市公安交通管理部门应当建立道路、交通信息共享机制。
建立或设立事项
-/
def check_28c4a859cadc_17 : Rule := ⟨.establish, "市卫生健康行政部门、市交通部门、市公安交通管理部门", "道路、交通信息共享机制"⟩
theorem rule_28c4a859cadc_17 (e : Evidence) :
    review check_28c4a859cadc_17 e = .missing ↔ gap check_28c4a859cadc_17 e :=
  gap_iff check_28c4a859cadc_17 e
example : tests check_28c4a859cadc_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第三十五条（节选）　院内急救机构与院前急救机构之间应当建立工作衔接机制，
建立或设立事项
-/
def check_28c4a859cadc_35 : Rule := ⟨.establish, "院内急救机构与院前急救机构之间", "工作衔接机制"⟩
theorem rule_28c4a859cadc_35 (e : Evidence) :
    review check_28c4a859cadc_35 e = .missing ↔ gap check_28c4a859cadc_35 e :=
  gap_iff check_28c4a859cadc_35 e
example : tests check_28c4a859cadc_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第七条（节选）　市、区人民政府应当将慈善活动纳入突发事件应急处置体系，
纳入或列入事项
-/
def check_c72788648042_7 : Rule := ⟨.includeIn "突发事件应急处置体系", "市、区人民政府", "慈善活动"⟩
theorem rule_c72788648042_7 (e : Evidence) :
    review check_c72788648042_7 e = .missing ↔ gap check_c72788648042_7 e :=
  gap_iff check_c72788648042_7 e
example : tests check_c72788648042_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第四十七条（节选）　中小学校应当将慈善文化纳入学校相关课程，
纳入或列入事项
-/
def check_c72788648042_47 : Rule := ⟨.includeIn "学校相关课程", "中小学校", "慈善文化"⟩
theorem rule_c72788648042_47 (e : Evidence) :
    review check_c72788648042_47 e = .missing ↔ gap check_c72788648042_47 e :=
  gap_iff check_c72788648042_47 e
example : tests check_c72788648042_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第五十五条（节选）　市、区人民政府应当将慈善事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c72788648042_55 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "慈善事业"⟩
theorem rule_c72788648042_55 (e : Evidence) :
    review check_c72788648042_55 e = .missing ↔ gap check_c72788648042_55 e :=
  gap_iff check_c72788648042_55 e
example : tests check_c72788648042_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第五十九条（节选）　政府及其有关部门向慈善组织购买服务，应当将慈善组织的管理成本纳入项目预算。
纳入或列入事项
-/
def check_c72788648042_59 : Rule := ⟨.includeIn "项目预算", "政府及其有关部门向慈善组织购买服务，", "慈善组织的管理成本"⟩
theorem rule_c72788648042_59 (e : Evidence) :
    review check_c72788648042_59 e = .missing ↔ gap check_c72788648042_59 e :=
  gap_iff check_c72788648042_59 e
example : tests check_c72788648042_59 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十八条（节选）　市商务、经济信息化等部门应当制定政策措施，
制定文件
-/
def check_3fad0a1087d9_38 : Rule := ⟨.formulate, "市商务、经济信息化等部门", "政策措施"⟩
theorem rule_3fad0a1087d9_38 (e : Evidence) :
    review check_3fad0a1087d9_38 e = .missing ↔ gap check_3fad0a1087d9_38 e :=
  gap_iff check_3fad0a1087d9_38 e
example : tests check_3fad0a1087d9_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十二条（节选）　市国有资产监督管理等部门应当建立健全适应创业投资市场化规律的国有股权管理、考核激励和国有资产评估等制度。
建立与健全事项
-/
def check_4201e9beaee2_42 : Rule := ⟨.both, "市国有资产监督管理等部门", "适应创业投资市场化规律的国有股权管理、考核激励和国有资产评估等制度"⟩
theorem rule_4201e9beaee2_42 (e : Evidence) :
    review check_4201e9beaee2_42 e = .missing ↔ gap check_4201e9beaee2_42 e :=
  gap_iff check_4201e9beaee2_42 e
example : tests check_4201e9beaee2_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十四条（节选）　市、区财政部门应当建立完善补充机制，
建立与健全事项
-/
def check_4201e9beaee2_44 : Rule := ⟨.both, "市、区财政部门", "补充机制"⟩
theorem rule_4201e9beaee2_44 (e : Evidence) :
    review check_4201e9beaee2_44 e = .missing ↔ gap check_4201e9beaee2_44 e :=
  gap_iff check_4201e9beaee2_44 e
example : tests check_4201e9beaee2_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第九条（节选）　市、区有关部门应当将数据领域高层次、高学历、高技能以及紧缺人才纳入人才支持政策体系；
纳入或列入事项
-/
def check_73ae098bb7c2_9 : Rule := ⟨.includeIn "人才支持政策体系", "市、区有关部门", "数据领域高层次、高学历、高技能以及紧缺人才"⟩
theorem rule_73ae098bb7c2_9 (e : Evidence) :
    review check_73ae098bb7c2_9 e = .missing ↔ gap check_73ae098bb7c2_9 e :=
  gap_iff check_73ae098bb7c2_9 e
example : tests check_73ae098bb7c2_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三十六条（节选）　市政府办公厅应当建立日常公共数据管理工作监督检查机制，
建立或设立事项
-/
def check_73ae098bb7c2_36 : Rule := ⟨.establish, "市政府办公厅", "日常公共数据管理工作监督检查机制"⟩
theorem rule_73ae098bb7c2_36 (e : Evidence) :
    review check_73ae098bb7c2_36 e = .missing ↔ gap check_73ae098bb7c2_36 e :=
  gap_iff check_73ae098bb7c2_36 e
example : tests check_73ae098bb7c2_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十条（节选）　公共管理和服务机构应当建立共享数据管理机制，
建立或设立事项
-/
def check_73ae098bb7c2_40 : Rule := ⟨.establish, "公共管理和服务机构", "共享数据管理机制"⟩
theorem rule_73ae098bb7c2_40 (e : Evidence) :
    review check_73ae098bb7c2_40 e = .missing ↔ gap check_73ae098bb7c2_40 e :=
  gap_iff check_73ae098bb7c2_40 e
example : tests check_73ae098bb7c2_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十六条（节选）　浦东新区应当健全各区级公共管理和服务机构之间的公共数据共享机制。
健全或完善事项
-/
def check_73ae098bb7c2_66 : Rule := ⟨.improve, "浦东新区", "各区级公共管理和服务机构之间的公共数据共享机制"⟩
theorem rule_73ae098bb7c2_66 (e : Evidence) :
    review check_73ae098bb7c2_66 e = .missing ↔ gap check_73ae098bb7c2_66 e :=
  gap_iff check_73ae098bb7c2_66 e
example : tests check_73ae098bb7c2_66 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十七条（节选）　数据交易所应当制订数据交易规则和其他有关业务规则，
制定文件
-/
def check_73ae098bb7c2_67 : Rule := ⟨.formulate, "数据交易所", "数据交易规则和其他有关业务规则"⟩
theorem rule_73ae098bb7c2_67 (e : Evidence) :
    review check_73ae098bb7c2_67 e = .missing ↔ gap check_73ae098bb7c2_67 e :=
  gap_iff check_73ae098bb7c2_67 e
example : tests check_73ae098bb7c2_67 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第六条（节选）　市和区、县人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_016c7267f7f9_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市和区、县人民政府", "文物保护事业"⟩
theorem rule_016c7267f7f9_6 (e : Evidence) :
    review check_016c7267f7f9_6 e = .missing ↔ gap check_016c7267f7f9_6 e :=
  gap_iff check_016c7267f7f9_6 e
example : tests check_016c7267f7f9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十八条（节选）　旅游集散站应当建立营运监管制度，
建立或设立事项
-/
def check_e522a675232f_58 : Rule := ⟨.establish, "旅游集散站", "营运监管制度"⟩
theorem rule_e522a675232f_58 (e : Evidence) :
    review check_e522a675232f_58 e = .missing ↔ gap check_e522a675232f_58 e :=
  gap_iff check_e522a675232f_58 e
example : tests check_e522a675232f_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第十条（节选）　市、区人民政府应当将无废城市建设纳入国民经济和社会发展规划、生态环境保护规划。
纳入或列入事项
-/
def check_041a6a6c507b_10 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "市、区人民政府", "无废城市建设"⟩
theorem rule_041a6a6c507b_10 (e : Evidence) :
    review check_041a6a6c507b_10 e = .missing ↔ gap check_041a6a6c507b_10 e :=
  gap_iff check_041a6a6c507b_10 e
example : tests check_041a6a6c507b_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十七条（节选）　市、区人民政府应当建立和完善本市无障碍环境建设目标责任制和考核评价制度，
建立与健全事项
-/
def check_8ffd735b1987_17 : Rule := ⟨.both, "市、区人民政府", "本市无障碍环境建设目标责任制和考核评价制度"⟩
theorem rule_8ffd735b1987_17 (e : Evidence) :
    review check_8ffd735b1987_17 e = .missing ↔ gap check_8ffd735b1987_17 e :=
  gap_iff check_8ffd735b1987_17 e
example : tests check_8ffd735b1987_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十九条（节选）　工程建设单位应当将无障碍设施建设经费纳入工程建设项目概预算；
纳入或列入事项
-/
def check_8ffd735b1987_19 : Rule := ⟨.includeIn "工程建设项目概预算", "工程建设单位", "无障碍设施建设经费"⟩
theorem rule_8ffd735b1987_19 (e : Evidence) :
    review check_8ffd735b1987_19 e = .missing ↔ gap check_8ffd735b1987_19 e :=
  gap_iff check_8ffd735b1987_19 e
example : tests check_8ffd735b1987_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第六条（节选）　市、区人民政府应当将未成年人保护工作纳入本级国民经济和社会发展规划与年度工作计划，
纳入或列入事项
-/
def check_c997d5bb5253_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划与年度工作计划", "市、区人民政府", "未成年人保护工作"⟩
theorem rule_c997d5bb5253_6 (e : Evidence) :
    review check_c997d5bb5253_6 e = .missing ↔ gap check_c997d5bb5253_6 e :=
  gap_iff check_c997d5bb5253_6 e
example : tests check_c997d5bb5253_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第二十八条（节选）　学校、幼儿园应当建立健全安全保卫、消防、设施设备、食品药品等安全管理和安全教育制度，
建立与健全事项
-/
def check_c997d5bb5253_28 : Rule := ⟨.both, "学校、幼儿园", "安全保卫、消防、设施设备、食品药品等安全管理和安全教育制度"⟩
theorem rule_c997d5bb5253_28 (e : Evidence) :
    review check_c997d5bb5253_28 e = .missing ↔ gap check_c997d5bb5253_28 e :=
  gap_iff check_c997d5bb5253_28 e
example : tests check_c997d5bb5253_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十条（节选）　学校、幼儿园应当制定完善应对自然灾害、事故灾难、公共卫生事件等突发事件和意外伤害的预案，
制定文件
-/
def check_c997d5bb5253_30 : Rule := ⟨.formulate, "学校、幼儿园", "完善应对自然灾害、事故灾难、公共卫生事件等突发事件和意外伤害的预案"⟩
theorem rule_c997d5bb5253_30 (e : Evidence) :
    review check_c997d5bb5253_30 e = .missing ↔ gap check_c997d5bb5253_30 e :=
  gap_iff check_c997d5bb5253_30 e
example : tests check_c997d5bb5253_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第十一条（节选）　各级机关应当建立健全资产管理内控制度，
建立与健全事项
-/
def check_374ee63cd649_11 : Rule := ⟨.both, "各级机关", "资产管理内控制度"⟩
theorem rule_374ee63cd649_11 (e : Evidence) :
    review check_374ee63cd649_11 e = .missing ↔ gap check_374ee63cd649_11 e :=
  gap_iff check_374ee63cd649_11 e
example : tests check_374ee63cd649_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第三条（节选）　市、区人民政府应当将标准化工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_d4b3f4024383_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区人民政府", "标准化工作"⟩
theorem rule_d4b3f4024383_3 (e : Evidence) :
    review check_d4b3f4024383_3 e = .missing ↔ gap check_d4b3f4024383_3 e :=
  gap_iff check_d4b3f4024383_3 e
example : tests check_d4b3f4024383_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第五条（节选）　市、区人民政府应当把检验检测产业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7efc45a17005_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "检验检测产业发展"⟩
theorem rule_7efc45a17005_5 (e : Evidence) :
    review check_7efc45a17005_5 e = .missing ↔ gap check_7efc45a17005_5 e :=
  gap_iff check_7efc45a17005_5 e
example : tests check_7efc45a17005_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第四条（节选）　各级人民政府领导母婴保健工作，应当将母婴保健事业纳入本地区国民经济和社会发展计划，
纳入或列入事项
-/
def check_014077948906_4 : Rule := ⟨.includeIn "本地区国民经济和社会发展计划", "各级人民政府领导母婴保健工作，", "母婴保健事业"⟩
theorem rule_014077948906_4 (e : Evidence) :
    review check_014077948906_4 e = .missing ↔ gap check_014077948906_4 e :=
  gap_iff check_014077948906_4 e
example : tests check_014077948906_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第三条（节选）　市和区、县人民政府应当将民兵预备役工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_23c078f79e1b_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县人民政府", "民兵预备役工作"⟩
theorem rule_23c078f79e1b_3 (e : Evidence) :
    review check_23c078f79e1b_3 e = .missing ↔ gap check_23c078f79e1b_3 e :=
  gap_iff check_23c078f79e1b_3 e
example : tests check_23c078f79e1b_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十三条（节选）　市级行政执法部门应当完善本系统轻微违法行为依法不予行政处罚清单。
健全或完善事项
-/
def check_c452535b2b0c_63 : Rule := ⟨.improve, "市级行政执法部门", "本系统轻微违法行为依法不予行政处罚清单"⟩
theorem rule_c452535b2b0c_63 (e : Evidence) :
    review check_c452535b2b0c_63 e = .missing ↔ gap check_c452535b2b0c_63 e :=
  gap_iff check_c452535b2b0c_63 e
example : tests check_c452535b2b0c_63 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第五条（节选）　市、区人民政府应当将法律援助相关经费列入本级财政预算，
纳入或列入事项
-/
def check_3d46e120560d_5 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "法律援助相关经费"⟩
theorem rule_3d46e120560d_5 (e : Evidence) :
    review check_3d46e120560d_5 e = .missing ↔ gap check_3d46e120560d_5 e :=
  gap_iff check_3d46e120560d_5 e
example : tests check_3d46e120560d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十五条（节选）　跨境电商第三方平台经营者应当建立平台内交易规则、交易安全保障、消费者权益保护等管理制度，
建立或设立事项
-/
def check_f4f5dee5a30b_45 : Rule := ⟨.establish, "跨境电商第三方平台经营者", "平台内交易规则、交易安全保障、消费者权益保护等管理制度"⟩
theorem rule_f4f5dee5a30b_45 (e : Evidence) :
    review check_f4f5dee5a30b_45 e = .missing ↔ gap check_f4f5dee5a30b_45 e :=
  gap_iff check_f4f5dee5a30b_45 e
example : tests check_f4f5dee5a30b_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第二十二条（节选）　燃气企业应当建立气瓶档案，
建立或设立事项
-/
def check_177d5a71248a_22 : Rule := ⟨.establish, "燃气企业", "气瓶档案"⟩
theorem rule_177d5a71248a_22 (e : Evidence) :
    review check_177d5a71248a_22 e = .missing ↔ gap check_177d5a71248a_22 e :=
  gap_iff check_177d5a71248a_22 e
example : tests check_177d5a71248a_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三十一条（节选）　非居民用户还应当将燃气安全纳入安全生产管理工作，
纳入或列入事项
-/
def check_177d5a71248a_31 : Rule := ⟨.includeIn "安全生产管理工作", "非居民用户还", "燃气安全"⟩
theorem rule_177d5a71248a_31 (e : Evidence) :
    review check_177d5a71248a_31 e = .missing ↔ gap check_177d5a71248a_31 e :=
  gap_iff check_177d5a71248a_31 e
example : tests check_177d5a71248a_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第四十三条（节选）　卫生健康部门应当建立健全健康行为和健康素养监测体系，
建立与健全事项
-/
def check_998b11a0c8b4_43 : Rule := ⟨.both, "卫生健康部门", "健康行为和健康素养监测体系"⟩
theorem rule_998b11a0c8b4_43 (e : Evidence) :
    review check_998b11a0c8b4_43 e = .missing ↔ gap check_998b11a0c8b4_43 e :=
  gap_iff check_998b11a0c8b4_43 e
example : tests check_998b11a0c8b4_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十二条（节选）　市发展改革、生态环境等有关行政管理部门应当制定绿色发展和绿色生活行动指南，
制定文件
-/
def check_5065a928fc91_22 : Rule := ⟨.formulate, "市发展改革、生态环境等有关行政管理部门", "绿色发展和绿色生活行动指南"⟩
theorem rule_5065a928fc91_22 (e : Evidence) :
    review check_5065a928fc91_22 e = .missing ↔ gap check_5065a928fc91_22 e :=
  gap_iff check_5065a928fc91_22 e
example : tests check_5065a928fc91_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十条（节选）　教育部门应当将生活垃圾分类知识纳入本市幼儿园、中小学校、高等院校教育内容，
纳入或列入事项
-/
def check_247de5fb2342_40 : Rule := ⟨.includeIn "本市幼儿园、中小学校、高等院校教育内容", "教育部门", "生活垃圾分类知识"⟩
theorem rule_247de5fb2342_40 (e : Evidence) :
    review check_247de5fb2342_40 e = .missing ↔ gap check_247de5fb2342_40 e :=
  gap_iff check_247de5fb2342_40 e
example : tests check_247de5fb2342_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十三条（节选）　本市循环经济、市容环卫、物业管理、旅游旅馆、餐饮烹饪、家政服务、商业零售等领域的相关行业协会应当制定行业自律规范，
制定文件
-/
def check_247de5fb2342_43 : Rule := ⟨.formulate, "本市循环经济、市容环卫、物业管理、旅游旅馆、餐饮烹饪、家政服务、商业零售等领域的相关行业协会", "行业自律规范"⟩
theorem rule_247de5fb2342_43 (e : Evidence) :
    review check_247de5fb2342_43 e = .missing ↔ gap check_247de5fb2342_43 e :=
  gap_iff check_247de5fb2342_43 e
example : tests check_247de5fb2342_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第五十三条（节选）　市、区人民政府应当建立和完善本市生活垃圾管理的综合考核制度，
建立与健全事项
-/
def check_247de5fb2342_53 : Rule := ⟨.both, "市、区人民政府", "本市生活垃圾管理的综合考核制度"⟩
theorem rule_247de5fb2342_53 (e : Evidence) :
    review check_247de5fb2342_53 e = .missing ↔ gap check_247de5fb2342_53 e :=
  gap_iff check_247de5fb2342_53 e
example : tests check_247de5fb2342_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第四十七条（节选）　本市应当制定诚信教育规划，
制定文件
-/
def check_a75a1106ebe2_47 : Rule := ⟨.formulate, "本市", "诚信教育规划"⟩
theorem rule_a75a1106ebe2_47 (e : Evidence) :
    review check_a75a1106ebe2_47 e = .missing ↔ gap check_a75a1106ebe2_47 e :=
  gap_iff check_a75a1106ebe2_47 e
example : tests check_a75a1106ebe2_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十三条（节选）　市和区、县文化行政部门应当建立社区公共文化服务信息平台，
建立或设立事项
-/
def check_4634fbdddd88_23 : Rule := ⟨.establish, "市和区、县文化行政部门", "社区公共文化服务信息平台"⟩
theorem rule_4634fbdddd88_23 (e : Evidence) :
    review check_4634fbdddd88_23 e = .missing ↔ gap check_4634fbdddd88_23 e :=
  gap_iff check_4634fbdddd88_23 e
example : tests check_4634fbdddd88_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十六条（节选）　市、区人民政府及有关部门应当制定政策措施，
制定文件
-/
def check_9e25e61ea8fc_36 : Rule := ⟨.formulate, "市、区人民政府及有关部门", "政策措施"⟩
theorem rule_9e25e61ea8fc_36 (e : Evidence) :
    review check_9e25e61ea8fc_36 e = .missing ↔ gap check_9e25e61ea8fc_36 e :=
  gap_iff check_9e25e61ea8fc_36 e
example : tests check_9e25e61ea8fc_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十八条（节选）　市、区人民政府应当将科普经费列入同级财政预算，
纳入或列入事项
-/
def check_0001d21d3106_38 : Rule := ⟨.includeIn "同级财政预算", "市、区人民政府", "科普经费"⟩
theorem rule_0001d21d3106_38 (e : Evidence) :
    review check_0001d21d3106_38 e = .missing ↔ gap check_0001d21d3106_38 e :=
  gap_iff check_0001d21d3106_38 e
example : tests check_0001d21d3106_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十七条（节选）　市、区人民政府应当建立科技型中小企业支持机制。
建立或设立事项
-/
def check_c4b09f2502ad_17 : Rule := ⟨.establish, "市、区人民政府", "科技型中小企业支持机制"⟩
theorem rule_c4b09f2502ad_17 (e : Evidence) :
    review check_c4b09f2502ad_17 e = .missing ↔ gap check_c4b09f2502ad_17 e :=
  gap_iff check_c4b09f2502ad_17 e
example : tests check_c4b09f2502ad_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第十七条（节选）　市、区、乡镇人民政府、街道办事处应当将红十字应急救援纳入政府突发事件应急处置体系，
纳入或列入事项
-/
def check_ed8919f13dc8_17 : Rule := ⟨.includeIn "政府突发事件应急处置体系", "市、区、乡镇人民政府、街道办事处", "红十字应急救援"⟩
theorem rule_ed8919f13dc8_17 (e : Evidence) :
    review check_ed8919f13dc8_17 e = .missing ↔ gap check_ed8919f13dc8_17 e :=
  gap_iff check_ed8919f13dc8_17 e
example : tests check_ed8919f13dc8_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第二十一条（节选）　市、区人民政府及其有关部门、乡镇人民政府、街道办事处应当将红十字志愿服务纳入志愿服务工作，
纳入或列入事项
-/
def check_ed8919f13dc8_21 : Rule := ⟨.includeIn "志愿服务工作", "市、区人民政府及其有关部门、乡镇人民政府、街道办事处", "红十字志愿服务"⟩
theorem rule_ed8919f13dc8_21 (e : Evidence) :
    review check_ed8919f13dc8_21 e = .missing ↔ gap check_ed8919f13dc8_21 e :=
  gap_iff check_ed8919f13dc8_21 e
example : tests check_ed8919f13dc8_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第二十六条（节选）　市、区、乡镇人民政府、街道办事处应当将红十字会的信息化建设纳入当地信息化建设规划和数字化转型工作，
纳入或列入事项
-/
def check_ed8919f13dc8_26 : Rule := ⟨.includeIn "当地信息化建设规划和数字化转型工作", "市、区、乡镇人民政府、街道办事处", "红十字会的信息化建设"⟩
theorem rule_ed8919f13dc8_26 (e : Evidence) :
    review check_ed8919f13dc8_26 e = .missing ↔ gap check_ed8919f13dc8_26 e :=
  gap_iff check_ed8919f13dc8_26 e
example : tests check_ed8919f13dc8_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十七条（节选）　红十字会应当建立健全信息公开制度，
建立与健全事项
-/
def check_ed8919f13dc8_37 : Rule := ⟨.both, "红十字会", "信息公开制度"⟩
theorem rule_ed8919f13dc8_37 (e : Evidence) :
    review check_ed8919f13dc8_37 e = .missing ↔ gap check_ed8919f13dc8_37 e :=
  gap_iff check_ed8919f13dc8_37 e
example : tests check_ed8919f13dc8_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四条（节选）　市、区人民政府是本行政区域红色资源传承弘扬和保护利用工作的责任主体，应当将红色资源传承弘扬和保护利用纳入本级国民经济和社会发展规划以及政府目标责任考核，
纳入或列入事项
-/
def check_37432314a98e_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划以及政府目标责任考核", "市、区人民政府是本行政区域红色资源传承弘扬和保护利用工作的责任主体，", "红色资源传承弘扬和保护利用"⟩
theorem rule_37432314a98e_4 (e : Evidence) :
    review check_37432314a98e_4 e = .missing ↔ gap check_37432314a98e_4 e :=
  gap_iff check_37432314a98e_4 e
example : tests check_37432314a98e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四十六条（节选）　市、区人民政府应当将红色资源传承弘扬和保护利用经费列入本级财政预算，
纳入或列入事项
-/
def check_37432314a98e_46 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "红色资源传承弘扬和保护利用经费"⟩
theorem rule_37432314a98e_46 (e : Evidence) :
    review check_37432314a98e_46 e = .missing ↔ gap check_37432314a98e_46 e :=
  gap_iff check_37432314a98e_46 e
example : tests check_37432314a98e_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第十一条（节选）　区人民政府应当设立独立的统计机构，
建立或设立事项
-/
def check_09241ef1afe9_11 : Rule := ⟨.establish, "区人民政府", "独立的统计机构"⟩
theorem rule_09241ef1afe9_11 (e : Evidence) :
    review check_09241ef1afe9_11 e = .missing ↔ gap check_09241ef1afe9_11 e :=
  gap_iff check_09241ef1afe9_11 e
example : tests check_09241ef1afe9_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十二条（节选）　市和区人民政府统计机构及有关部门，应当制定统计信息安全应急处置预案，
制定文件
-/
def check_09241ef1afe9_32 : Rule := ⟨.formulate, "市和区人民政府统计机构及有关部门，", "统计信息安全应急处置预案"⟩
theorem rule_09241ef1afe9_32 (e : Evidence) :
    review check_09241ef1afe9_32 e = .missing ↔ gap check_09241ef1afe9_32 e :=
  gap_iff check_09241ef1afe9_32 e
example : tests check_09241ef1afe9_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三十八条（节选）　职业培训机构应当制定培训计划，
制定文件
-/
def check_e2b9ecad8a81_38 : Rule := ⟨.formulate, "职业培训机构", "培训计划"⟩
theorem rule_e2b9ecad8a81_38 (e : Evidence) :
    review check_e2b9ecad8a81_38 e = .missing ↔ gap check_e2b9ecad8a81_38 e :=
  gap_iff check_e2b9ecad8a81_38 e
example : tests check_e2b9ecad8a81_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第二十六条（节选）　企事业单位下属的分公司（厂）、分院（校）应当建立职工代表大会制度，
建立或设立事项
-/
def check_2e3e8cbd58a1_26 : Rule := ⟨.establish, "企事业单位下属的分公司（厂）、分院（校）", "职工代表大会制度"⟩
theorem rule_2e3e8cbd58a1_26 (e : Evidence) :
    review check_2e3e8cbd58a1_26 e = .missing ↔ gap check_2e3e8cbd58a1_26 e :=
  gap_iff check_2e3e8cbd58a1_26 e
example : tests check_2e3e8cbd58a1_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
