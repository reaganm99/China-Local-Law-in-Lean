import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十四条（节选）　村民委员会、居民委员会、企业事业单位人民调解委员会的设立及其组成人员，应当向所在地乡镇、街道司法所备案；
登记备案要求
-/
def check_dffff1f9936f_14 : Rule := ⟨"村民委员会、居民委员会、企业事业单位人民调解委员会的设立及其组成人员，", none, "向所在地乡镇、街道司法所", none, .register, "备案", ""⟩
theorem rule_dffff1f9936f_14 (e : Evidence) :
    review check_dffff1f9936f_14 e = .missing ↔ gap check_dffff1f9936f_14 e :=
  gap_iff check_dffff1f9936f_14 e
example : tests check_dffff1f9936f_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十七条（节选）　农村公路建设项目的设计经依法审批后，建设项目相关情况应当在农村公路沿线的乡镇、街道及村庄、社区进行公示。
公示公开要求
-/
def check_70255d153d62_17 : Rule := ⟨"农村公路建设项目的设计经依法审批后，建设项目相关情况", none, "在农村公路沿线的乡镇、街道及村庄、社区", some "进行", .publish, "公示", ""⟩
theorem rule_70255d153d62_17 (e : Evidence) :
    review check_70255d153d62_17 e = .missing ↔ gap check_70255d153d62_17 e :=
  gap_iff check_70255d153d62_17 e
example : tests check_70255d153d62_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第六条（节选）　城市建设用地近期规划应当报市、县（市）人民代表大会常务委员会备案。
登记备案要求
-/
def check_05bb26118c4f_6 : Rule := ⟨"城市建设用地近期规划", none, "报市、县（市）人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_05bb26118c4f_6 (e : Evidence) :
    review check_05bb26118c4f_6 e = .missing ↔ gap check_05bb26118c4f_6 e :=
  gap_iff check_05bb26118c4f_6 e
example : tests check_05bb26118c4f_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三十四条（节选）　房地产建设用地复核验收合格，市、县（市）土地行政主管部门应当对销售房屋相关的土地使用权进行分割登记，
登记备案要求
-/
def check_05bb26118c4f_34 : Rule := ⟨"房地产建设用地复核验收合格，市、县（市）土地行政主管部门", none, "对销售房屋相关的土地使用权进行分割", none, .register, "登记", ""⟩
theorem rule_05bb26118c4f_34 (e : Evidence) :
    review check_05bb26118c4f_34 e = .missing ↔ gap check_05bb26118c4f_34 e :=
  gap_iff check_05bb26118c4f_34 e
example : tests check_05bb26118c4f_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五十二条（节选）　评估报告应当向社会公布。
公示公开要求
-/
def check_b7fbb9fe4361_52 : Rule := ⟨"评估报告", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_b7fbb9fe4361_52 (e : Evidence) :
    review check_b7fbb9fe4361_52 e = .missing ↔ gap check_b7fbb9fe4361_52 e :=
  gap_iff check_b7fbb9fe4361_52 e
example : tests check_b7fbb9fe4361_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第二十二条（节选）　建设工程项目用地范围内有树木的，市城乡规划行政主管部门在建设工程项目选址时应当告知市城市绿化行政主管部门，
通知告知要求
-/
def check_1b4dd39acc1e_22 : Rule := ⟨"建设工程项目用地范围内有树木的，市城乡规划行政主管部门在建设工程项目选址时", none, "", none, .notify, "告知", "市城市绿化行政主管部门"⟩
theorem rule_1b4dd39acc1e_22 (e : Evidence) :
    review check_1b4dd39acc1e_22 e = .missing ↔ gap check_1b4dd39acc1e_22 e :=
  gap_iff check_1b4dd39acc1e_22 e
example : tests check_1b4dd39acc1e_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第三十八条（节选）　市人民政府、淳安县人民政府及其有关部门应当依法公开淳安特别生态功能区生态环境保护相关信息，
公示公开要求
-/
def check_a1529ebaba4b_38 : Rule := ⟨"市人民政府、淳安县人民政府及其有关部门", some "依法", "", none, .publish, "公开", "淳安特别生态功能区生态环境保护相关信息"⟩
theorem rule_a1529ebaba4b_38 (e : Evidence) :
    review check_a1529ebaba4b_38 e = .missing ↔ gap check_a1529ebaba4b_38 e :=
  gap_iff check_a1529ebaba4b_38 e
example : tests check_a1529ebaba4b_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第十一条（节选）　市、县（市）人民政府应当对划定的饮用水源保护区范围予以公示，
公示公开要求
-/
def check_12a0eb08ee46_11 : Rule := ⟨"市、县（市）人民政府", none, "对划定的饮用水源保护区范围", some "予以", .publish, "公示", ""⟩
theorem rule_12a0eb08ee46_11 (e : Evidence) :
    review check_12a0eb08ee46_11 e = .missing ↔ gap check_12a0eb08ee46_11 e :=
  gap_iff check_12a0eb08ee46_11 e
example : tests check_12a0eb08ee46_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_5a09125f22fb_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_5a09125f22fb_38 (e : Evidence) :
    review check_5a09125f22fb_38 e = .missing ↔ gap check_5a09125f22fb_38 e :=
  gap_iff check_5a09125f22fb_38 e
example : tests check_5a09125f22fb_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会制定的地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_5a09125f22fb_47 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_5a09125f22fb_47 (e : Evidence) :
    review check_5a09125f22fb_47 e = .missing ↔ gap check_5a09125f22fb_47 e :=
  gap_iff check_5a09125f22fb_47 e
example : tests check_5a09125f22fb_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第七条（节选）　西湖龙井茶基地和后备基地的变更情况，应当报市人大常委会备案。
登记备案要求
-/
def check_175d35d3724c_7 : Rule := ⟨"西湖龙井茶基地和后备基地的变更情况，", none, "报市人大常委会", none, .register, "备案", ""⟩
theorem rule_175d35d3724c_7 (e : Evidence) :
    review check_175d35d3724c_7 e = .missing ↔ gap check_175d35d3724c_7 e :=
  gap_iff check_175d35d3724c_7 e
example : tests check_175d35d3724c_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
