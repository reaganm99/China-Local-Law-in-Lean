import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第四条（节选）　市、区县（自治县）人力资源和社会保障部门负责本行政区域内继续教育工作的综合管理和组织实施。
直接负责事项
-/
def check_a0da3fb73045_4 : Rule := ⟨.direct, "市、区县（自治县）人力资源和社会保障部门", "本行政区域内继续教育工作的综合管理和组织实施"⟩
theorem rule_a0da3fb73045_4 (x : Record) :
    assess check_a0da3fb73045_4 x = .missing ↔
      x.inScope check_a0da3fb73045_4.office check_a0da3fb73045_4.matter = .yes ∧
      allocation check_a0da3fb73045_4 x = .yes ∧ x.performed check_a0da3fb73045_4.office check_a0da3fb73045_4.matter = .no :=
  missing_iff _ _
example : tests check_a0da3fb73045_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第十一条（节选）　市、区县（自治县）人才交流机构负责记载受委托代理人事档案的专业技术人员继续教育情况。
直接负责事项
-/
def check_a0da3fb73045_11 : Rule := ⟨.direct, "市、区县（自治县）人才交流机构", "记载受委托代理人事档案的专业技术人员继续教育情况"⟩
theorem rule_a0da3fb73045_11 (x : Record) :
    assess check_a0da3fb73045_11 x = .missing ↔
      x.inScope check_a0da3fb73045_11.office check_a0da3fb73045_11.matter = .yes ∧
      allocation check_a0da3fb73045_11 x = .yes ∧ x.performed check_a0da3fb73045_11.office check_a0da3fb73045_11.matter = .no :=
  missing_iff _ _
example : tests check_a0da3fb73045_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第五条（节选）　发展改革、教育、科技、经济信息、商务、海关等部门按照各自职责，做好与专利相关的工作。
职责分工事项
-/
def check_c490ba76abd3_5 : Rule := ⟨.allocated, "发展改革、教育、科技、经济信息、商务、海关等部门", "做好与专利相关的工作"⟩
theorem rule_c490ba76abd3_5 (x : Record) :
    assess check_c490ba76abd3_5 x = .missing ↔
      x.inScope check_c490ba76abd3_5.office check_c490ba76abd3_5.matter = .yes ∧
      allocation check_c490ba76abd3_5 x = .yes ∧ x.performed check_c490ba76abd3_5.office check_c490ba76abd3_5.matter = .no :=
  missing_iff _ _
example : tests check_c490ba76abd3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第五条（节选）　市、区县（自治县）人民政府中医药主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_d630eb2dfddc_5 : Rule := ⟨.direct, "市、区县（自治县）人民政府中医药主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_d630eb2dfddc_5 (x : Record) :
    assess check_d630eb2dfddc_5 x = .missing ↔
      x.inScope check_d630eb2dfddc_5.office check_d630eb2dfddc_5.matter = .yes ∧
      allocation check_d630eb2dfddc_5 x = .yes ∧ x.performed check_d630eb2dfddc_5.office check_d630eb2dfddc_5.matter = .no :=
  missing_iff _ _
example : tests check_d630eb2dfddc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第五条（节选）　有关部门在各自职责范围内负责产品质量监督管理工作。
职责分工事项
-/
def check_0dd2d8b7571c_5 : Rule := ⟨.allocated, "有关部门", "负责产品质量监督管理工作"⟩
theorem rule_0dd2d8b7571c_5 (x : Record) :
    assess check_0dd2d8b7571c_5 x = .missing ↔
      x.inScope check_0dd2d8b7571c_5.office check_0dd2d8b7571c_5.matter = .yes ∧
      allocation check_0dd2d8b7571c_5 x = .yes ∧ x.performed check_0dd2d8b7571c_5.office check_0dd2d8b7571c_5.matter = .no :=
  missing_iff _ _
example : tests check_0dd2d8b7571c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第六条（节选）　市人力资源社会保障行政部门负责全市人力资源市场的统筹规划和综合管理工作。
直接负责事项
-/
def check_36aa6ed1d30c_6 : Rule := ⟨.direct, "市人力资源社会保障行政部门", "全市人力资源市场的统筹规划和综合管理工作"⟩
theorem rule_36aa6ed1d30c_6 (x : Record) :
    assess check_36aa6ed1d30c_6 x = .missing ↔
      x.inScope check_36aa6ed1d30c_6.office check_36aa6ed1d30c_6.matter = .yes ∧
      allocation check_36aa6ed1d30c_6 x = .yes ∧ x.performed check_36aa6ed1d30c_6.office check_36aa6ed1d30c_6.matter = .no :=
  missing_iff _ _
example : tests check_36aa6ed1d30c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第三条（节选）　市、区县（自治县）人民政府卫生健康主管部门负责本行政区域内的人口与计划生育工作。
直接负责事项
-/
def check_300e74380f35_3 : Rule := ⟨.direct, "市、区县（自治县）人民政府卫生健康主管部门", "本行政区域内的人口与计划生育工作"⟩
theorem rule_300e74380f35_3 (x : Record) :
    assess check_300e74380f35_3 x = .missing ↔
      x.inScope check_300e74380f35_3.office check_300e74380f35_3.matter = .yes ∧
      allocation check_300e74380f35_3 x = .yes ∧ x.performed check_300e74380f35_3.office check_300e74380f35_3.matter = .no :=
  missing_iff _ _
example : tests check_300e74380f35_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十一条（节选）　市、区县（自治县）卫生健康主管部门负责实施人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_300e74380f35_11 : Rule := ⟨.direct, "市、区县（自治县）卫生健康主管部门", "实施人口与计划生育实施方案的日常工作"⟩
theorem rule_300e74380f35_11 (x : Record) :
    assess check_300e74380f35_11 x = .missing ↔
      x.inScope check_300e74380f35_11.office check_300e74380f35_11.matter = .yes ∧
      allocation check_300e74380f35_11 x = .yes ∧ x.performed check_300e74380f35_11.office check_300e74380f35_11.matter = .no :=
  missing_iff _ _
example : tests check_300e74380f35_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第四条（节选）　市电力行政主管部门负责全市电力供应与使用的监督管理工作。
直接负责事项
-/
def check_9b38fdc929af_4 : Rule := ⟨.direct, "市电力行政主管部门", "全市电力供应与使用的监督管理工作"⟩
theorem rule_9b38fdc929af_4 (x : Record) :
    assess check_9b38fdc929af_4 x = .missing ↔
      x.inScope check_9b38fdc929af_4.office check_9b38fdc929af_4.matter = .yes ∧
      allocation check_9b38fdc929af_4 x = .yes ∧ x.performed check_9b38fdc929af_4.office check_9b38fdc929af_4.matter = .no :=
  missing_iff _ _
example : tests check_9b38fdc929af_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第七条（节选）　市发展改革行政部门负责编制全市电力发展规划。
直接负责事项
-/
def check_9b38fdc929af_7 : Rule := ⟨.direct, "市发展改革行政部门", "编制全市电力发展规划"⟩
theorem rule_9b38fdc929af_7 (x : Record) :
    assess check_9b38fdc929af_7 x = .missing ↔
      x.inScope check_9b38fdc929af_7.office check_9b38fdc929af_7.matter = .yes ∧
      allocation check_9b38fdc929af_7 x = .yes ∧ x.performed check_9b38fdc929af_7.office check_9b38fdc929af_7.matter = .no :=
  missing_iff _ _
example : tests check_9b38fdc929af_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第五条（节选）　发展改革、经济信息、财政、规划自然资源、生态环境、住房城乡建设、交通运输、市场监管、大数据发展、国防动员、消防救援等有关部门按照各自职责，做好停车管理相关工作。
职责分工事项
-/
def check_6771ebc2688f_5 : Rule := ⟨.allocated, "发展改革、经济信息、财政、规划自然资源、生态环境、住房城乡建设、交通运输、市场监管、大数据发展、国防动员、消防救援等有关部门", "做好停车管理相关工作"⟩
theorem rule_6771ebc2688f_5 (x : Record) :
    assess check_6771ebc2688f_5 x = .missing ↔
      x.inScope check_6771ebc2688f_5.office check_6771ebc2688f_5.matter = .yes ∧
      allocation check_6771ebc2688f_5 x = .yes ∧ x.performed check_6771ebc2688f_5.office check_6771ebc2688f_5.matter = .no :=
  missing_iff _ _
example : tests check_6771ebc2688f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第二十五条（节选）　发展改革、公安、规划自然资源、住房城乡建设、交通运输、市场监管等部门应当根据各自职责，共享机动车停车场规划、建设、使用、管理和处罚等方面的信息。
职责分工事项
-/
def check_6771ebc2688f_25 : Rule := ⟨.allocated, "发展改革、公安、规划自然资源、住房城乡建设、交通运输、市场监管等部门", "共享机动车停车场规划、建设、使用、管理和处罚等方面的信息"⟩
theorem rule_6771ebc2688f_25 (x : Record) :
    assess check_6771ebc2688f_25 x = .missing ↔
      x.inScope check_6771ebc2688f_25.office check_6771ebc2688f_25.matter = .yes ∧
      allocation check_6771ebc2688f_25 x = .yes ∧ x.performed check_6771ebc2688f_25.office check_6771ebc2688f_25.matter = .no :=
  missing_iff _ _
example : tests check_6771ebc2688f_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第六条（节选）　其他有关部门在各自职责范围内负责有关的全民健身工作。
职责分工事项
-/
def check_324ff434fc20_6 : Rule := ⟨.allocated, "其他有关部门", "负责有关的全民健身工作"⟩
theorem rule_324ff434fc20_6 (x : Record) :
    assess check_324ff434fc20_6 x = .missing ↔
      x.inScope check_324ff434fc20_6.office check_324ff434fc20_6.matter = .yes ∧
      allocation check_324ff434fc20_6 x = .yes ∧ x.performed check_324ff434fc20_6.office check_324ff434fc20_6.matter = .no :=
  missing_iff _ _
example : tests check_324ff434fc20_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第十七条（节选）　机场、铁路、轨道交通管理机构负责相关公共场所的控制吸烟工作。
直接负责事项
-/
def check_7f803890da3c_17 : Rule := ⟨.direct, "机场、铁路、轨道交通管理机构", "相关公共场所的控制吸烟工作"⟩
theorem rule_7f803890da3c_17 (x : Record) :
    assess check_7f803890da3c_17 x = .missing ↔
      x.inScope check_7f803890da3c_17.office check_7f803890da3c_17.matter = .yes ∧
      allocation check_7f803890da3c_17 x = .yes ∧ x.performed check_7f803890da3c_17.office check_7f803890da3c_17.matter = .no :=
  missing_iff _ _
example : tests check_7f803890da3c_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第五条（节选）　市交通主管部门负责全市公共汽车客运管理工作。
直接负责事项
-/
def check_e8bbcef12b25_5 : Rule := ⟨.direct, "市交通主管部门", "全市公共汽车客运管理工作"⟩
theorem rule_e8bbcef12b25_5 (x : Record) :
    assess check_e8bbcef12b25_5 x = .missing ↔
      x.inScope check_e8bbcef12b25_5.office check_e8bbcef12b25_5.matter = .yes ∧
      allocation check_e8bbcef12b25_5 x = .yes ∧ x.performed check_e8bbcef12b25_5.office check_e8bbcef12b25_5.matter = .no :=
  missing_iff _ _
example : tests check_e8bbcef12b25_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第八条（节选）　市交通主管部门负责编制主城区公共汽车客运专业规划；
直接负责事项
-/
def check_e8bbcef12b25_8 : Rule := ⟨.direct, "市交通主管部门", "编制主城区公共汽车客运专业规划"⟩
theorem rule_e8bbcef12b25_8 (x : Record) :
    assess check_e8bbcef12b25_8 x = .missing ↔
      x.inScope check_e8bbcef12b25_8.office check_e8bbcef12b25_8.matter = .yes ∧
      allocation check_e8bbcef12b25_8 x = .yes ∧ x.performed check_e8bbcef12b25_8.office check_e8bbcef12b25_8.matter = .no :=
  missing_iff _ _
example : tests check_e8bbcef12b25_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第五条（节选）　市城市园林绿化主管部门负责全市公园的统一管理。
直接负责事项
-/
def check_52d3e02b61e6_5 : Rule := ⟨.direct, "市城市园林绿化主管部门", "全市公园的统一管理"⟩
theorem rule_52d3e02b61e6_5 (x : Record) :
    assess check_52d3e02b61e6_5 x = .missing ↔
      x.inScope check_52d3e02b61e6_5.office check_52d3e02b61e6_5.matter = .yes ∧
      allocation check_52d3e02b61e6_5 x = .yes ∧ x.performed check_52d3e02b61e6_5.office check_52d3e02b61e6_5.matter = .no :=
  missing_iff _ _
example : tests check_52d3e02b61e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第五条（节选）　市、区县（自治县）公安机关负责辅警的招聘、使用和监督管理工作。
直接负责事项
-/
def check_bbf1aaed97cc_5 : Rule := ⟨.direct, "市、区县（自治县）公安机关", "辅警的招聘、使用和监督管理工作"⟩
theorem rule_bbf1aaed97cc_5 (x : Record) :
    assess check_bbf1aaed97cc_5 x = .missing ↔
      x.inScope check_bbf1aaed97cc_5.office check_bbf1aaed97cc_5.matter = .yes ∧
      allocation check_bbf1aaed97cc_5 x = .yes ∧ x.performed check_bbf1aaed97cc_5.office check_bbf1aaed97cc_5.matter = .no :=
  missing_iff _ _
example : tests check_bbf1aaed97cc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五条（节选）　民政部门负责统筹推进、监督管理本行政区域的养老服务工作。
直接负责事项
-/
def check_d1e863f783fb_5 : Rule := ⟨.direct, "民政部门", "统筹推进、监督管理本行政区域的养老服务工作"⟩
theorem rule_d1e863f783fb_5 (x : Record) :
    assess check_d1e863f783fb_5 x = .missing ↔
      x.inScope check_d1e863f783fb_5.office check_d1e863f783fb_5.matter = .yes ∧
      allocation check_d1e863f783fb_5 x = .yes ∧ x.performed check_d1e863f783fb_5.office check_d1e863f783fb_5.matter = .no :=
  missing_iff _ _
example : tests check_d1e863f783fb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
原文节选
第十七条（节选）　发展改革、规划自然资源、农业农村、城市管理、体育、气象等部门按照各自职责，负责军用机场净空保护区域的保护工作。
职责分工事项
-/
def check_4f5cb70ea65d_17 : Rule := ⟨.allocated, "发展改革、规划自然资源、农业农村、城市管理、体育、气象等部门", "负责军用机场净空保护区域的保护工作"⟩
theorem rule_4f5cb70ea65d_17 (x : Record) :
    assess check_4f5cb70ea65d_17 x = .missing ↔
      x.inScope check_4f5cb70ea65d_17.office check_4f5cb70ea65d_17.matter = .yes ∧
      allocation check_4f5cb70ea65d_17 x = .yes ∧ x.performed check_4f5cb70ea65d_17.office check_4f5cb70ea65d_17.matter = .no :=
  missing_iff _ _
example : tests check_4f5cb70ea65d_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第七条（节选）　市、区县（自治县）农业农村主管部门负责农村集体资产管理工作的监督、指导和协调。
直接负责事项
-/
def check_10fd189dace9_7 : Rule := ⟨.direct, "市、区县（自治县）农业农村主管部门", "农村集体资产管理工作的监督、指导和协调"⟩
theorem rule_10fd189dace9_7 (x : Record) :
    assess check_10fd189dace9_7 x = .missing ↔
      x.inScope check_10fd189dace9_7.office check_10fd189dace9_7.matter = .yes ∧
      allocation check_10fd189dace9_7 x = .yes ∧ x.performed check_10fd189dace9_7.office check_10fd189dace9_7.matter = .no :=
  missing_iff _ _
example : tests check_10fd189dace9_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第四条（节选）　市、区县（自治县）人力资源社会保障主管部门负责本行政区域内的劳动保障监察工作。
直接负责事项
-/
def check_4a656ddb1a62_4 : Rule := ⟨.direct, "市、区县（自治县）人力资源社会保障主管部门", "本行政区域内的劳动保障监察工作"⟩
theorem rule_4a656ddb1a62_4 (x : Record) :
    assess check_4a656ddb1a62_4 x = .missing ↔
      x.inScope check_4a656ddb1a62_4.office check_4a656ddb1a62_4.matter = .yes ∧
      allocation check_4a656ddb1a62_4 x = .yes ∧ x.performed check_4a656ddb1a62_4.office check_4a656ddb1a62_4.matter = .no :=
  missing_iff _ _
example : tests check_4a656ddb1a62_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第六条（节选）　市卫生健康主管部门负责全市医疗机构的监督管理工作。
直接负责事项
-/
def check_7f757487f8e1_6 : Rule := ⟨.direct, "市卫生健康主管部门", "全市医疗机构的监督管理工作"⟩
theorem rule_7f757487f8e1_6 (x : Record) :
    assess check_7f757487f8e1_6 x = .missing ↔
      x.inScope check_7f757487f8e1_6.office check_7f757487f8e1_6.matter = .yes ∧
      allocation check_7f757487f8e1_6 x = .yes ∧ x.performed check_7f757487f8e1_6.office check_7f757487f8e1_6.matter = .no :=
  missing_iff _ _
example : tests check_7f757487f8e1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第六条（节选）　文物主管部门负责指导历史文化名城、名镇、名村、街区和传统风貌区范围内的文物保护与管理工作。
直接负责事项
-/
def check_ddf2fb5a196c_6 : Rule := ⟨.direct, "文物主管部门", "指导历史文化名城、名镇、名村、街区和传统风貌区范围内的文物保护与管理工作"⟩
theorem rule_ddf2fb5a196c_6 (x : Record) :
    assess check_ddf2fb5a196c_6 x = .missing ↔
      x.inScope check_ddf2fb5a196c_6.office check_ddf2fb5a196c_6.matter = .yes ∧
      allocation check_ddf2fb5a196c_6 x = .yes ∧ x.performed check_ddf2fb5a196c_6.office check_ddf2fb5a196c_6.matter = .no :=
  missing_iff _ _
example : tests check_ddf2fb5a196c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第四条（节选）　区县（自治县）市场监督管理部门负责本行政区域内不正当竞争行为的监督查处工作。
直接负责事项
-/
def check_1e0c451093a7_4 : Rule := ⟨.direct, "区县（自治县）市场监督管理部门", "本行政区域内不正当竞争行为的监督查处工作"⟩
theorem rule_1e0c451093a7_4 (x : Record) :
    assess check_1e0c451093a7_4 x = .missing ↔
      x.inScope check_1e0c451093a7_4.office check_1e0c451093a7_4.matter = .yes ∧
      allocation check_1e0c451093a7_4 x = .yes ∧ x.performed check_1e0c451093a7_4.office check_1e0c451093a7_4.matter = .no :=
  missing_iff _ _
example : tests check_1e0c451093a7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第四条（节选）　市、区县（自治县）人民政府台湾事务办事机构负责本行政区域内有关台湾同胞投资促进的组织、指导、协调、服务和管理工作。
直接负责事项
-/
def check_da46986c004a_4 : Rule := ⟨.direct, "市、区县（自治县）人民政府台湾事务办事机构", "本行政区域内有关台湾同胞投资促进的组织、指导、协调、服务和管理工作"⟩
theorem rule_da46986c004a_4 (x : Record) :
    assess check_da46986c004a_4 x = .missing ↔
      x.inScope check_da46986c004a_4.office check_da46986c004a_4.matter = .yes ∧
      allocation check_da46986c004a_4 x = .yes ∧ x.performed check_da46986c004a_4.office check_da46986c004a_4.matter = .no :=
  missing_iff _ _
example : tests check_da46986c004a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第四条（节选）　市司法行政部门负责本市行政区域内司法鉴定机构、司法鉴定人及其执业活动的监督管理。
直接负责事项
-/
def check_7ec003e486ca_4 : Rule := ⟨.direct, "市司法行政部门", "本市行政区域内司法鉴定机构、司法鉴定人及其执业活动的监督管理"⟩
theorem rule_7ec003e486ca_4 (x : Record) :
    assess check_7ec003e486ca_4 x = .missing ↔
      x.inScope check_7ec003e486ca_4.office check_7ec003e486ca_4.matter = .yes ∧
      allocation check_7ec003e486ca_4 x = .yes ∧ x.performed check_7ec003e486ca_4.office check_7ec003e486ca_4.matter = .no :=
  missing_iff _ _
example : tests check_7ec003e486ca_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第四条（节选）　哲学社会科学工作主管部门负责督促推动哲学社会科学发展促进工作决策部署的落实。
直接负责事项
-/
def check_c7dc6621b01a_4 : Rule := ⟨.direct, "哲学社会科学工作主管部门", "督促推动哲学社会科学发展促进工作决策部署的落实"⟩
theorem rule_c7dc6621b01a_4 (x : Record) :
    assess check_c7dc6621b01a_4 x = .missing ↔
      x.inScope check_c7dc6621b01a_4.office check_c7dc6621b01a_4.matter = .yes ∧
      allocation check_c7dc6621b01a_4 x = .yes ∧ x.performed check_c7dc6621b01a_4.office check_c7dc6621b01a_4.matter = .no :=
  missing_iff _ _
example : tests check_c7dc6621b01a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第四条（节选）　市和区县（自治县）人民政府教育行政部门、教育考试机构、其他有关部门应当在各自的职责范围内，做好国家教育考试工作。
职责分工事项
-/
def check_dcc49163d979_4 : Rule := ⟨.allocated, "市和区县（自治县）人民政府教育行政部门、教育考试机构、其他有关部门", "做好国家教育考试工作"⟩
theorem rule_dcc49163d979_4 (x : Record) :
    assess check_dcc49163d979_4 x = .missing ↔
      x.inScope check_dcc49163d979_4.office check_dcc49163d979_4.matter = .yes ∧
      allocation check_dcc49163d979_4 x = .yes ∧ x.performed check_dcc49163d979_4.office check_dcc49163d979_4.matter = .no :=
  missing_iff _ _
example : tests check_dcc49163d979_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第十六条（节选）　市国防动员委员会综合办公室负责汇总全市国防动员潜力统计调查资料。
直接负责事项
-/
def check_b2f111a027c4_16 : Rule := ⟨.direct, "市国防动员委员会综合办公室", "汇总全市国防动员潜力统计调查资料"⟩
theorem rule_b2f111a027c4_16 (x : Record) :
    assess check_b2f111a027c4_16 x = .missing ↔
      x.inScope check_b2f111a027c4_16.office check_b2f111a027c4_16.matter = .yes ∧
      allocation check_b2f111a027c4_16 x = .yes ∧ x.performed check_b2f111a027c4_16.office check_b2f111a027c4_16.matter = .no :=
  missing_iff _ _
example : tests check_b2f111a027c4_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六条（节选）　市规划自然资源主管部门负责本市土地房屋权属登记的管理工作。
直接负责事项
-/
def check_093e81c0475a_6 : Rule := ⟨.direct, "市规划自然资源主管部门", "本市土地房屋权属登记的管理工作"⟩
theorem rule_093e81c0475a_6 (x : Record) :
    assess check_093e81c0475a_6 x = .missing ↔
      x.inScope check_093e81c0475a_6.office check_093e81c0475a_6.matter = .yes ∧
      allocation check_093e81c0475a_6 x = .yes ∧ x.performed check_093e81c0475a_6.office check_093e81c0475a_6.matter = .no :=
  missing_iff _ _
example : tests check_093e81c0475a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五条（节选）　规划自然资源主管部门负责土地的管理和监督工作。
直接负责事项
-/
def check_22e4e7aa1373_5 : Rule := ⟨.direct, "规划自然资源主管部门", "土地的管理和监督工作"⟩
theorem rule_22e4e7aa1373_5 (x : Record) :
    assess check_22e4e7aa1373_5 x = .missing ↔
      x.inScope check_22e4e7aa1373_5.office check_22e4e7aa1373_5.matter = .yes ∧
      allocation check_22e4e7aa1373_5 x = .yes ∧ x.performed check_22e4e7aa1373_5.office check_22e4e7aa1373_5.matter = .no :=
  missing_iff _ _
example : tests check_22e4e7aa1373_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第七条（节选）　市、区县（自治县）民政部门负责本行政区域内地名工作的统一监督管理。
直接负责事项
-/
def check_57ba35863e8a_7 : Rule := ⟨.direct, "市、区县（自治县）民政部门", "本行政区域内地名工作的统一监督管理"⟩
theorem rule_57ba35863e8a_7 (x : Record) :
    assess check_57ba35863e8a_7 x = .missing ↔
      x.inScope check_57ba35863e8a_7.office check_57ba35863e8a_7.matter = .yes ∧
      allocation check_57ba35863e8a_7 x = .yes ∧ x.performed check_57ba35863e8a_7.office check_57ba35863e8a_7.matter = .no :=
  missing_iff _ _
example : tests check_57ba35863e8a_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第五条（节选）　区县（自治县）承担地方金融管理职责的机构负责本行政区域内地方金融组织及其活动的监督管理、金融消费者权益保护、金融风险防范与处置的具体工作。
直接负责事项
-/
def check_c676c9272f7e_5 : Rule := ⟨.direct, "区县（自治县）承担地方金融管理职责的机构", "本行政区域内地方金融组织及其活动的监督管理、金融消费者权益保护、金融风险防范与处置的具体工作"⟩
theorem rule_c676c9272f7e_5 (x : Record) :
    assess check_c676c9272f7e_5 x = .missing ↔
      x.inScope check_c676c9272f7e_5.office check_c676c9272f7e_5.matter = .yes ∧
      allocation check_c676c9272f7e_5 x = .yes ∧ x.performed check_c676c9272f7e_5.office check_c676c9272f7e_5.matter = .no :=
  missing_iff _ _
example : tests check_c676c9272f7e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第七条（节选）　住房城乡建设、城市管理、交通、水利等部门按照各自职责负责有关的地质灾害防治工作。
职责分工事项
-/
def check_f7dc296989df_7 : Rule := ⟨.allocated, "住房城乡建设、城市管理、交通、水利等部门", "负责有关的地质灾害防治工作"⟩
theorem rule_f7dc296989df_7 (x : Record) :
    assess check_f7dc296989df_7 x = .missing ↔
      x.inScope check_f7dc296989df_7.office check_f7dc296989df_7.matter = .yes ∧
      allocation check_f7dc296989df_7 x = .yes ∧ x.performed check_f7dc296989df_7.office check_f7dc296989df_7.matter = .no :=
  missing_iff _ _
example : tests check_f7dc296989df_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第五条（节选）　市民政部门负责全市最低生活保障的综合管理、指导和监督工作。
直接负责事项
-/
def check_5d91112b9b8a_5 : Rule := ⟨.direct, "市民政部门", "全市最低生活保障的综合管理、指导和监督工作"⟩
theorem rule_5d91112b9b8a_5 (x : Record) :
    assess check_5d91112b9b8a_5 x = .missing ↔
      x.inScope check_5d91112b9b8a_5.office check_5d91112b9b8a_5.matter = .yes ∧
      allocation check_5d91112b9b8a_5 x = .yes ∧ x.performed check_5d91112b9b8a_5.office check_5d91112b9b8a_5.matter = .no :=
  missing_iff _ _
example : tests check_5d91112b9b8a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第八条（节选）　其他区县（自治县）城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_be7bfb6ca5d0_8 : Rule := ⟨.direct, "其他区县（自治县）城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_be7bfb6ca5d0_8 (x : Record) :
    assess check_be7bfb6ca5d0_8 x = .missing ↔
      x.inScope check_be7bfb6ca5d0_8.office check_be7bfb6ca5d0_8.matter = .yes ∧
      allocation check_be7bfb6ca5d0_8 x = .yes ∧ x.performed check_be7bfb6ca5d0_8.office check_be7bfb6ca5d0_8.matter = .no :=
  missing_iff _ _
example : tests check_be7bfb6ca5d0_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第五条（节选）　区县（自治县）城市供水节水主管部门负责本行政区域内城市供水节水监督管理工作。
直接负责事项
-/
def check_53c41b5a7915_5 : Rule := ⟨.direct, "区县（自治县）城市供水节水主管部门", "本行政区域内城市供水节水监督管理工作"⟩
theorem rule_53c41b5a7915_5 (x : Record) :
    assess check_53c41b5a7915_5 x = .missing ↔
      x.inScope check_53c41b5a7915_5.office check_53c41b5a7915_5.matter = .yes ∧
      allocation check_53c41b5a7915_5 x = .yes ∧ x.performed check_53c41b5a7915_5.office check_53c41b5a7915_5.matter = .no :=
  missing_iff _ _
example : tests check_53c41b5a7915_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第十二条（节选）　市城市供水节水主管部门负责中心城区及跨区域城市供水特许经营管理。
直接负责事项
-/
def check_53c41b5a7915_12 : Rule := ⟨.direct, "市城市供水节水主管部门", "中心城区及跨区域城市供水特许经营管理"⟩
theorem rule_53c41b5a7915_12 (x : Record) :
    assess check_53c41b5a7915_12 x = .missing ↔
      x.inScope check_53c41b5a7915_12.office check_53c41b5a7915_12.matter = .yes ∧
      allocation check_53c41b5a7915_12 x = .yes ∧ x.performed check_53c41b5a7915_12.office check_53c41b5a7915_12.matter = .no :=
  missing_iff _ _
example : tests check_53c41b5a7915_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第五条（节选）　市城市园林绿化主管部门负责全市城市园林绿化管理工作。
直接负责事项
-/
def check_11d468cecb90_5 : Rule := ⟨.direct, "市城市园林绿化主管部门", "全市城市园林绿化管理工作"⟩
theorem rule_11d468cecb90_5 (x : Record) :
    assess check_11d468cecb90_5 x = .missing ↔
      x.inScope check_11d468cecb90_5.office check_11d468cecb90_5.matter = .yes ∧
      allocation check_11d468cecb90_5 x = .yes ∧ x.performed check_11d468cecb90_5.office check_11d468cecb90_5.matter = .no :=
  missing_iff _ _
example : tests check_11d468cecb90_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第五条（节选）　市住房城乡建设主管部门负责全市房地产开发经营活动的统一监督管理工作。
直接负责事项
-/
def check_3f74a22250d8_5 : Rule := ⟨.direct, "市住房城乡建设主管部门", "全市房地产开发经营活动的统一监督管理工作"⟩
theorem rule_3f74a22250d8_5 (x : Record) :
    assess check_3f74a22250d8_5 x = .missing ↔
      x.inScope check_3f74a22250d8_5.office check_3f74a22250d8_5.matter = .yes ∧
      allocation check_3f74a22250d8_5 x = .yes ∧ x.performed check_3f74a22250d8_5.office check_3f74a22250d8_5.matter = .no :=
  missing_iff _ _
example : tests check_3f74a22250d8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第五条（节选）　规划自然资源主管部门负责城市管线的规划、测绘管理。
直接负责事项
-/
def check_7b5d1b11c9b6_5 : Rule := ⟨.direct, "规划自然资源主管部门", "城市管线的规划、测绘管理"⟩
theorem rule_7b5d1b11c9b6_5 (x : Record) :
    assess check_7b5d1b11c9b6_5 x = .missing ↔
      x.inScope check_7b5d1b11c9b6_5.office check_7b5d1b11c9b6_5.matter = .yes ∧
      allocation check_7b5d1b11c9b6_5 x = .yes ∧ x.performed check_7b5d1b11c9b6_5.office check_7b5d1b11c9b6_5.matter = .no :=
  missing_iff _ _
example : tests check_7b5d1b11c9b6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第三条（节选）　市住房城乡建设主管部门负责本市房地产交易的监督管理工作。
直接负责事项
-/
def check_5ac1555f3637_3 : Rule := ⟨.direct, "市住房城乡建设主管部门", "本市房地产交易的监督管理工作"⟩
theorem rule_5ac1555f3637_3 (x : Record) :
    assess check_5ac1555f3637_3 x = .missing ↔
      x.inScope check_5ac1555f3637_3.office check_5ac1555f3637_3.matter = .yes ∧
      allocation check_5ac1555f3637_3 x = .yes ∧ x.performed check_5ac1555f3637_3.office check_5ac1555f3637_3.matter = .no :=
  missing_iff _ _
example : tests check_5ac1555f3637_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三十四条（节选）　市场监管等部门按照各自职责对本市生产、销售含挥发性有机物的涂料、油墨、有机溶剂等进行质量监督。
职责分工事项
-/
def check_01c5111672d9_34 : Rule := ⟨.allocated, "市场监管等部门", "对本市生产、销售含挥发性有机物的涂料、油墨、有机溶剂等进行质量监督"⟩
theorem rule_01c5111672d9_34 (x : Record) :
    assess check_01c5111672d9_34 x = .missing ↔
      x.inScope check_01c5111672d9_34.office check_01c5111672d9_34.matter = .yes ∧
      allocation check_01c5111672d9_34 x = .yes ∧ x.performed check_01c5111672d9_34.office check_01c5111672d9_34.matter = .no :=
  missing_iff _ _
example : tests check_01c5111672d9_34 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第五条（节选）　地方税务机关负责失业保险费的征收。
直接负责事项
-/
def check_e06597f54209_5 : Rule := ⟨.direct, "地方税务机关", "失业保险费的征收"⟩
theorem rule_e06597f54209_5 (x : Record) :
    assess check_e06597f54209_5 x = .missing ↔
      x.inScope check_e06597f54209_5.office check_e06597f54209_5.matter = .yes ∧
      allocation check_e06597f54209_5 x = .yes ∧ x.performed check_e06597f54209_5.office check_e06597f54209_5.matter = .no :=
  missing_iff _ _
example : tests check_e06597f54209_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第六条（节选）　市、区县（自治县）安全生产委员会负责研究部署、统筹协调、推动解决本行政区域内安全生产工作中的重大事项和重大问题。
直接负责事项
-/
def check_a76a38920ba6_6 : Rule := ⟨.direct, "市、区县（自治县）安全生产委员会", "研究部署、统筹协调、推动解决本行政区域内安全生产工作中的重大事项和重大问题"⟩
theorem rule_a76a38920ba6_6 (x : Record) :
    assess check_a76a38920ba6_6 x = .missing ↔
      x.inScope check_a76a38920ba6_6.office check_a76a38920ba6_6.matter = .yes ∧
      allocation check_a76a38920ba6_6 x = .yes ∧ x.performed check_a76a38920ba6_6.office check_a76a38920ba6_6.matter = .no :=
  missing_iff _ _
example : tests check_a76a38920ba6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四条（节选）　市、区县（自治县）文化主管部门负责本行政区域内的公共文化服务工作。
直接负责事项
-/
def check_e5e70d0fa486_4 : Rule := ⟨.direct, "市、区县（自治县）文化主管部门", "本行政区域内的公共文化服务工作"⟩
theorem rule_e5e70d0fa486_4 (x : Record) :
    assess check_e5e70d0fa486_4 x = .missing ↔
      x.inScope check_e5e70d0fa486_4.office check_e5e70d0fa486_4.matter = .yes ∧
      allocation check_e5e70d0fa486_4 x = .yes ∧ x.performed check_e5e70d0fa486_4.office check_e5e70d0fa486_4.matter = .no :=
  missing_iff _ _
example : tests check_e5e70d0fa486_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第四条（节选）　市、区县（自治县）农业农村、林业、规划自然资源等部门依照各自职责，负责本行政区域内农村土地承包经营、承包经营合同管理、土地承包经营权和土地经营权登记工作。
职责分工事项
-/
def check_209bd84f4ce5_4 : Rule := ⟨.allocated, "市、区县（自治县）农业农村、林业、规划自然资源等部门", "负责本行政区域内农村土地承包经营、承包经营合同管理、土地承包经营权和土地经营权登记工作"⟩
theorem rule_209bd84f4ce5_4 (x : Record) :
    assess check_209bd84f4ce5_4 x = .missing ↔
      x.inScope check_209bd84f4ce5_4.office check_209bd84f4ce5_4.matter = .yes ∧
      allocation check_209bd84f4ce5_4 x = .yes ∧ x.performed check_209bd84f4ce5_4.office check_209bd84f4ce5_4.matter = .no :=
  missing_iff _ _
example : tests check_209bd84f4ce5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第四条（节选）　市、区县（自治县）农业农村主管部门负责本行政区域内农民专业合作社建设和发展的综合指导、扶持、服务工作。
直接负责事项
-/
def check_e7d876fb22de_4 : Rule := ⟨.direct, "市、区县（自治县）农业农村主管部门", "本行政区域内农民专业合作社建设和发展的综合指导、扶持、服务工作"⟩
theorem rule_e7d876fb22de_4 (x : Record) :
    assess check_e7d876fb22de_4 x = .missing ↔
      x.inScope check_e7d876fb22de_4.office check_e7d876fb22de_4.matter = .yes ∧
      allocation check_e7d876fb22de_4 x = .yes ∧ x.performed check_e7d876fb22de_4.office check_e7d876fb22de_4.matter = .no :=
  missing_iff _ _
example : tests check_e7d876fb22de_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第八条（节选）　市、区县（自治县）教育、公安、民政、司法行政、卫生健康等部门和人民法院、人民检察院应当在各自职责范围内开展反家庭暴力工作。
职责分工事项
-/
def check_dc0456dfb0b0_8 : Rule := ⟨.allocated, "市、区县（自治县）教育、公安、民政、司法行政、卫生健康等部门和人民法院、人民检察院", "开展反家庭暴力工作"⟩
theorem rule_dc0456dfb0b0_8 (x : Record) :
    assess check_dc0456dfb0b0_8 x = .missing ↔
      x.inScope check_dc0456dfb0b0_8.office check_dc0456dfb0b0_8.matter = .yes ∧
      allocation check_dc0456dfb0b0_8 x = .yes ∧ x.performed check_dc0456dfb0b0_8.office check_dc0456dfb0b0_8.matter = .no :=
  missing_iff _ _
example : tests check_dc0456dfb0b0_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第四条（节选）　各行政管理部门负责管理和监督本系统国家通用语言文字的使用。
直接负责事项
-/
def check_1bd6413f0e4d_4 : Rule := ⟨.direct, "各行政管理部门", "管理和监督本系统国家通用语言文字的使用"⟩
theorem rule_1bd6413f0e4d_4 (x : Record) :
    assess check_1bd6413f0e4d_4 x = .missing ↔
      x.inScope check_1bd6413f0e4d_4.office check_1bd6413f0e4d_4.matter = .yes ∧
      allocation check_1bd6413f0e4d_4 x = .yes ∧ x.performed check_1bd6413f0e4d_4.office check_1bd6413f0e4d_4.matter = .no :=
  missing_iff _ _
example : tests check_1bd6413f0e4d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第三条（节选）　市和区县（自治县）人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_03ddb6e88d9a_3 : Rule := ⟨.direct, "市和区县（自治县）人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_03ddb6e88d9a_3 (x : Record) :
    assess check_03ddb6e88d9a_3 x = .missing ↔
      x.inScope check_03ddb6e88d9a_3.office check_03ddb6e88d9a_3.matter = .yes ∧
      allocation check_03ddb6e88d9a_3 x = .yes ∧ x.performed check_03ddb6e88d9a_3.office check_03ddb6e88d9a_3.matter = .no :=
  missing_iff _ _
example : tests check_03ddb6e88d9a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第十九条（节选）　乡、民族乡、镇人民政府和区县（自治县）人民政府有关部门负责村民委员会成员的培训工作。
直接负责事项
-/
def check_ec5f7c1f0bbc_19 : Rule := ⟨.direct, "乡、民族乡、镇人民政府和区县（自治县）人民政府有关部门", "村民委员会成员的培训工作"⟩
theorem rule_ec5f7c1f0bbc_19 (x : Record) :
    assess check_ec5f7c1f0bbc_19 x = .missing ↔
      x.inScope check_ec5f7c1f0bbc_19.office check_ec5f7c1f0bbc_19.matter = .yes ∧
      allocation check_ec5f7c1f0bbc_19 x = .yes ∧ x.performed check_ec5f7c1f0bbc_19.office check_ec5f7c1f0bbc_19.matter = .no :=
  missing_iff _ _
example : tests check_ec5f7c1f0bbc_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十条（节选）　母婴保健医学技术鉴定委员会负责本行政区域内有异议的婚前医学检查、遗传病诊断、产前诊断和有异议的下一级医学技术鉴定委员会的鉴定结论等方面的医学技术鉴定。
直接负责事项
-/
def check_e957d3c4857e_30 : Rule := ⟨.direct, "母婴保健医学技术鉴定委员会", "本行政区域内有异议的婚前医学检查、遗传病诊断、产前诊断和有异议的下一级医学技术鉴定委员会的鉴定结论等方面的医学技术鉴定"⟩
theorem rule_e957d3c4857e_30 (x : Record) :
    assess check_e957d3c4857e_30 x = .missing ↔
      x.inScope check_e957d3c4857e_30.office check_e957d3c4857e_30.matter = .yes ∧
      allocation check_e957d3c4857e_30 x = .yes ∧ x.performed check_e957d3c4857e_30.office check_e957d3c4857e_30.matter = .no :=
  missing_iff _ _
example : tests check_e957d3c4857e_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第四条（节选）　水土保持委员会负责组织和协调本行政区域内的水土保持工作。
直接负责事项
-/
def check_8216a44c56b8_4 : Rule := ⟨.direct, "水土保持委员会", "组织和协调本行政区域内的水土保持工作"⟩
theorem rule_8216a44c56b8_4 (x : Record) :
    assess check_8216a44c56b8_4 x = .missing ↔
      x.inScope check_8216a44c56b8_4.office check_8216a44c56b8_4.matter = .yes ∧
      allocation check_8216a44c56b8_4 x = .yes ∧ x.performed check_8216a44c56b8_4.office check_8216a44c56b8_4.matter = .no :=
  missing_iff _ _
example : tests check_8216a44c56b8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第四条（节选）　市教育部门负责全市职业教育工作的统筹规划、综合协调、宏观管理；
直接负责事项
-/
def check_7886f47ea6fe_4 : Rule := ⟨.direct, "市教育部门", "全市职业教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_7886f47ea6fe_4 (x : Record) :
    assess check_7886f47ea6fe_4 x = .missing ↔
      x.inScope check_7886f47ea6fe_4.office check_7886f47ea6fe_4.matter = .yes ∧
      allocation check_7886f47ea6fe_4 x = .yes ∧ x.performed check_7886f47ea6fe_4.office check_7886f47ea6fe_4.matter = .no :=
  missing_iff _ _
example : tests check_7886f47ea6fe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三条（节选）　市人民政府负责本市行政区域内三峡工程建设移民工作。
直接负责事项
-/
def check_540e00300e52_3 : Rule := ⟨.direct, "市人民政府", "本市行政区域内三峡工程建设移民工作"⟩
theorem rule_540e00300e52_3 (x : Record) :
    assess check_540e00300e52_3 x = .missing ↔
      x.inScope check_540e00300e52_3.office check_540e00300e52_3.matter = .yes ∧
      allocation check_540e00300e52_3 x = .yes ∧ x.performed check_540e00300e52_3.office check_540e00300e52_3.matter = .no :=
  missing_iff _ _
example : tests check_540e00300e52_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第八条（节选）　市、区县（自治县）妇联和教育行政部门负责指导、推进家庭教育工作。
直接负责事项
-/
def check_c88e19429304_8 : Rule := ⟨.direct, "市、区县（自治县）妇联和教育行政部门", "指导、推进家庭教育工作"⟩
theorem rule_c88e19429304_8 (x : Record) :
    assess check_c88e19429304_8 x = .missing ↔
      x.inScope check_c88e19429304_8.office check_c88e19429304_8.matter = .yes ∧
      allocation check_c88e19429304_8 x = .yes ∧ x.performed check_c88e19429304_8.office check_c88e19429304_8.matter = .no :=
  missing_iff _ _
example : tests check_c88e19429304_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第六条（节选）　市、区县（自治县）文化和旅游主管部门负责本行政区域内川剧保护传承工作。
直接负责事项
-/
def check_4efb20da22f9_6 : Rule := ⟨.direct, "市、区县（自治县）文化和旅游主管部门", "本行政区域内川剧保护传承工作"⟩
theorem rule_4efb20da22f9_6 (x : Record) :
    assess check_4efb20da22f9_6 x = .missing ↔
      x.inScope check_4efb20da22f9_6.office check_4efb20da22f9_6.matter = .yes ∧
      allocation check_4efb20da22f9_6 x = .yes ∧ x.performed check_4efb20da22f9_6.office check_4efb20da22f9_6.matter = .no :=
  missing_iff _ _
example : tests check_4efb20da22f9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第六条（节选）　教育部门负责工业设计学科建设、人才培养等工作；
直接负责事项
-/
def check_0603ba94536e_6 : Rule := ⟨.direct, "教育部门", "工业设计学科建设、人才培养等工作"⟩
theorem rule_0603ba94536e_6 (x : Record) :
    assess check_0603ba94536e_6 x = .missing ↔
      x.inScope check_0603ba94536e_6.office check_0603ba94536e_6.matter = .yes ∧
      allocation check_0603ba94536e_6 x = .yes ∧ x.performed check_0603ba94536e_6.office check_0603ba94536e_6.matter = .no :=
  missing_iff _ _
example : tests check_0603ba94536e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第五条（节选）　区县（自治县）市容环境卫生主管部门负责辖区内的市容环境卫生管理工作。
直接负责事项
-/
def check_2d3be3925d68_5 : Rule := ⟨.direct, "区县（自治县）市容环境卫生主管部门", "辖区内的市容环境卫生管理工作"⟩
theorem rule_2d3be3925d68_5 (x : Record) :
    assess check_2d3be3925d68_5 x = .missing ↔
      x.inScope check_2d3be3925d68_5.office check_2d3be3925d68_5.matter = .yes ∧
      allocation check_2d3be3925d68_5 x = .yes ∧ x.performed check_2d3be3925d68_5.office check_2d3be3925d68_5.matter = .no :=
  missing_iff _ _
example : tests check_2d3be3925d68_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第五条（节选）　市、区县（自治县）住房城乡建设主管部门负责本行政区域内建筑节能的监督管理工作。
直接负责事项
-/
def check_16d9b2888cc0_5 : Rule := ⟨.direct, "市、区县（自治县）住房城乡建设主管部门", "本行政区域内建筑节能的监督管理工作"⟩
theorem rule_16d9b2888cc0_5 (x : Record) :
    assess check_16d9b2888cc0_5 x = .missing ↔
      x.inScope check_16d9b2888cc0_5.office check_16d9b2888cc0_5.matter = .yes ∧
      allocation check_16d9b2888cc0_5 x = .yes ∧ x.performed check_16d9b2888cc0_5.office check_16d9b2888cc0_5.matter = .no :=
  missing_iff _ _
example : tests check_16d9b2888cc0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第四条（节选）　市、区县（自治县）交通、水利等有关部门在各自的职责范围内，负责对本行政区域内的有关专业建设工程勘察、设计活动的监督管理。
职责分工事项
-/
def check_5bd4a108cdc1_4 : Rule := ⟨.allocated, "市、区县（自治县）交通、水利等有关部门", "负责对本行政区域内的有关专业建设工程勘察、设计活动的监督管理"⟩
theorem rule_5bd4a108cdc1_4 (x : Record) :
    assess check_5bd4a108cdc1_4 x = .missing ↔
      x.inScope check_5bd4a108cdc1_4.office check_5bd4a108cdc1_4.matter = .yes ∧
      allocation check_5bd4a108cdc1_4 x = .yes ∧ x.performed check_5bd4a108cdc1_4.office check_5bd4a108cdc1_4.matter = .no :=
  missing_iff _ _
example : tests check_5bd4a108cdc1_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第六条（节选）　市、区县（自治县）志愿服务主管部门负责本行政区域内志愿服务工作。
直接负责事项
-/
def check_b0e86174e2ee_6 : Rule := ⟨.direct, "市、区县（自治县）志愿服务主管部门", "本行政区域内志愿服务工作"⟩
theorem rule_b0e86174e2ee_6 (x : Record) :
    assess check_b0e86174e2ee_6 x = .missing ↔
      x.inScope check_b0e86174e2ee_6.office check_b0e86174e2ee_6.matter = .yes ∧
      allocation check_b0e86174e2ee_6 x = .yes ∧ x.performed check_b0e86174e2ee_6.office check_b0e86174e2ee_6.matter = .no :=
  missing_iff _ _
example : tests check_b0e86174e2ee_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第五条（节选）　财政、税务部门负责落实对慈善组织、捐赠人、受益人的税费优惠政策。
直接负责事项
-/
def check_ebebb7db639a_5 : Rule := ⟨.direct, "财政、税务部门", "落实对慈善组织、捐赠人、受益人的税费优惠政策"⟩
theorem rule_ebebb7db639a_5 (x : Record) :
    assess check_ebebb7db639a_5 x = .missing ↔
      x.inScope check_ebebb7db639a_5.office check_ebebb7db639a_5.matter = .yes ∧
      allocation check_ebebb7db639a_5 x = .yes ∧ x.performed check_ebebb7db639a_5.office check_ebebb7db639a_5.matter = .no :=
  missing_iff _ _
example : tests check_ebebb7db639a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第四条（节选）　市、区县（自治县）城市管理主管部门负责城市规划区范围内的户外广告设置的监督管理。
直接负责事项
-/
def check_48c03fe9e630_4 : Rule := ⟨.direct, "市、区县（自治县）城市管理主管部门", "城市规划区范围内的户外广告设置的监督管理"⟩
theorem rule_48c03fe9e630_4 (x : Record) :
    assess check_48c03fe9e630_4 x = .missing ↔
      x.inScope check_48c03fe9e630_4.office check_48c03fe9e630_4.matter = .yes ∧
      allocation check_48c03fe9e630_4 x = .yes ∧ x.performed check_48c03fe9e630_4.office check_48c03fe9e630_4.matter = .no :=
  missing_iff _ _
example : tests check_48c03fe9e630_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四条（节选）　区县（自治县）发展改革部门负责对本级招标投标活动实施监督并依法查处违法行为。
直接负责事项
-/
def check_52e643524797_4 : Rule := ⟨.direct, "区县（自治县）发展改革部门", "对本级招标投标活动实施监督并依法查处违法行为"⟩
theorem rule_52e643524797_4 (x : Record) :
    assess check_52e643524797_4 x = .missing ↔
      x.inScope check_52e643524797_4.office check_52e643524797_4.matter = .yes ∧
      allocation check_52e643524797_4 x = .yes ∧ x.performed check_52e643524797_4.office check_52e643524797_4.matter = .no :=
  missing_iff _ _
example : tests check_52e643524797_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第四条（节选）　市、区县（自治县）人民政府有关部门应当按照各自职责共同做好教育督导工作。
职责分工事项
-/
def check_c2f43f6bf354_4 : Rule := ⟨.allocated, "市、区县（自治县）人民政府有关部门", "共同做好教育督导工作"⟩
theorem rule_c2f43f6bf354_4 (x : Record) :
    assess check_c2f43f6bf354_4 x = .missing ↔
      x.inScope check_c2f43f6bf354_4.office check_c2f43f6bf354_4.matter = .yes ∧
      allocation check_c2f43f6bf354_4 x = .yes ∧ x.performed check_c2f43f6bf354_4.office check_c2f43f6bf354_4.matter = .no :=
  missing_iff _ _
example : tests check_c2f43f6bf354_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第五条（节选）　其他有关部门按照各自职责，做好数字经济发展相关工作。
职责分工事项
-/
def check_99ba332f51f2_5 : Rule := ⟨.allocated, "其他有关部门", "做好数字经济发展相关工作"⟩
theorem rule_99ba332f51f2_5 (x : Record) :
    assess check_99ba332f51f2_5 x = .missing ↔
      x.inScope check_99ba332f51f2_5.office check_99ba332f51f2_5.matter = .yes ∧
      allocation check_99ba332f51f2_5 x = .yes ∧ x.performed check_99ba332f51f2_5.office check_99ba332f51f2_5.matter = .no :=
  missing_iff _ _
example : tests check_99ba332f51f2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第五条（节选）　协调机制办公室负责协调机制日常工作。
直接负责事项
-/
def check_6bd4072b5580_5 : Rule := ⟨.direct, "协调机制办公室", "协调机制日常工作"⟩
theorem rule_6bd4072b5580_5 (x : Record) :
    assess check_6bd4072b5580_5 x = .missing ↔
      x.inScope check_6bd4072b5580_5.office check_6bd4072b5580_5.matter = .yes ∧
      allocation check_6bd4072b5580_5 x = .yes ∧ x.performed check_6bd4072b5580_5.office check_6bd4072b5580_5.matter = .no :=
  missing_iff _ _
example : tests check_6bd4072b5580_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第七条（节选）　大数据发展部门负责统筹推进数据交易流通、数字重庆安全防护体系建设。
直接负责事项
-/
def check_6bd4072b5580_7 : Rule := ⟨.direct, "大数据发展部门", "统筹推进数据交易流通、数字重庆安全防护体系建设"⟩
theorem rule_6bd4072b5580_7 (x : Record) :
    assess check_6bd4072b5580_7 x = .missing ↔
      x.inScope check_6bd4072b5580_7.office check_6bd4072b5580_7.matter = .yes ∧
      allocation check_6bd4072b5580_7 x = .yes ∧ x.performed check_6bd4072b5580_7.office check_6bd4072b5580_7.matter = .no :=
  missing_iff _ _
example : tests check_6bd4072b5580_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第六条（节选）　市、区县（自治县）精神文明建设委员会办事机构负责本辖区文明行为促进工作的指导协调、督促检查等具体工作。
直接负责事项
-/
def check_5d1e7e210deb_6 : Rule := ⟨.direct, "市、区县（自治县）精神文明建设委员会办事机构", "本辖区文明行为促进工作的指导协调、督促检查等具体工作"⟩
theorem rule_5d1e7e210deb_6 (x : Record) :
    assess check_5d1e7e210deb_6 x = .missing ↔
      x.inScope check_5d1e7e210deb_6.office check_5d1e7e210deb_6.matter = .yes ∧
      allocation check_5d1e7e210deb_6 x = .yes ∧ x.performed check_5d1e7e210deb_6.office check_5d1e7e210deb_6.matter = .no :=
  missing_iff _ _
example : tests check_5d1e7e210deb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五十三条（节选）　市旅游主管部门负责对市级旅游度假区进行监督管理。
直接负责事项
-/
def check_f9de6045d20c_53 : Rule := ⟨.direct, "市旅游主管部门", "对市级旅游度假区进行监督管理"⟩
theorem rule_f9de6045d20c_53 (x : Record) :
    assess check_f9de6045d20c_53 x = .missing ↔
      x.inScope check_f9de6045d20c_53.office check_f9de6045d20c_53.matter = .yes ∧
      allocation check_f9de6045d20c_53 x = .yes ∧ x.performed check_f9de6045d20c_53.office check_f9de6045d20c_53.matter = .no :=
  missing_iff _ _
example : tests check_f9de6045d20c_53 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五十四条（节选）　旅游主管部门和交通、商务、公安、消防、卫生健康、市场监管、应急管理、城市管理和林业等部门在各自职责范围内依法承担本行业、本领域安全监督管理责任。
职责分工事项
-/
def check_f9de6045d20c_54 : Rule := ⟨.allocated, "旅游主管部门和交通、商务、公安、消防、卫生健康、市场监管、应急管理、城市管理和林业等部门", "依法承担本行业、本领域安全监督管理责任"⟩
theorem rule_f9de6045d20c_54 (x : Record) :
    assess check_f9de6045d20c_54 x = .missing ↔
      x.inScope check_f9de6045d20c_54.office check_f9de6045d20c_54.matter = .yes ∧
      allocation check_f9de6045d20c_54 x = .yes ∧ x.performed check_f9de6045d20c_54.office check_f9de6045d20c_54.matter = .no :=
  missing_iff _ _
example : tests check_f9de6045d20c_54 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第六十四条（节选）　有关部门按照各自职责，依法查处违反旅游发展规划或者专项规划、生态环保、社会治安、食品卫生、产品质量和交通安全、消防安全、设施安全等违法行为。
职责分工事项
-/
def check_f9de6045d20c_64 : Rule := ⟨.allocated, "有关部门", "依法查处违反旅游发展规划或者专项规划、生态环保、社会治安、食品卫生、产品质量和交通安全、消防安全、设施安全等违法行为"⟩
theorem rule_f9de6045d20c_64 (x : Record) :
    assess check_f9de6045d20c_64 x = .missing ↔
      x.inScope check_f9de6045d20c_64.office check_f9de6045d20c_64.matter = .yes ∧
      allocation check_f9de6045d20c_64 x = .yes ∧ x.performed check_f9de6045d20c_64.office check_f9de6045d20c_64.matter = .no :=
  missing_iff _ _
example : tests check_f9de6045d20c_64 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第五条（节选）　市公安机关负责智能网联汽车车辆登记、牌证发放、道路交通安全违法查处和交通事故处理等道路交通安全管理工作。
直接负责事项
-/
def check_9b47cd5a9146_5 : Rule := ⟨.direct, "市公安机关", "智能网联汽车车辆登记、牌证发放、道路交通安全违法查处和交通事故处理等道路交通安全管理工作"⟩
theorem rule_9b47cd5a9146_5 (x : Record) :
    assess check_9b47cd5a9146_5 x = .missing ↔
      x.inScope check_9b47cd5a9146_5.office check_9b47cd5a9146_5.matter = .yes ∧
      allocation check_9b47cd5a9146_5 x = .yes ∧ x.performed check_9b47cd5a9146_5.office check_9b47cd5a9146_5.matter = .no :=
  missing_iff _ _
example : tests check_9b47cd5a9146_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第二十七条（节选）　区县（自治县）水行政主管部门负责本行政区域规模化供水工程运行管护的监督管理。
直接负责事项
-/
def check_c4c5ea623b58_27 : Rule := ⟨.direct, "区县（自治县）水行政主管部门", "本行政区域规模化供水工程运行管护的监督管理"⟩
theorem rule_c4c5ea623b58_27 (x : Record) :
    assess check_c4c5ea623b58_27 x = .missing ↔
      x.inScope check_c4c5ea623b58_27.office check_c4c5ea623b58_27.matter = .yes ∧
      allocation check_c4c5ea623b58_27 x = .yes ∧ x.performed check_c4c5ea623b58_27.office check_c4c5ea623b58_27.matter = .no :=
  missing_iff _ _
example : tests check_c4c5ea623b58_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第五条（节选）　市城乡规划主管部门负责本市行政区域村镇规划管理工作。
直接负责事项
-/
def check_1130839cb8ba_5 : Rule := ⟨.direct, "市城乡规划主管部门", "本市行政区域村镇规划管理工作"⟩
theorem rule_1130839cb8ba_5 (x : Record) :
    assess check_1130839cb8ba_5 x = .missing ↔
      x.inScope check_1130839cb8ba_5.office check_1130839cb8ba_5.matter = .yes ∧
      allocation check_1130839cb8ba_5 x = .yes ∧ x.performed check_1130839cb8ba_5.office check_1130839cb8ba_5.matter = .no :=
  missing_iff _ _
example : tests check_1130839cb8ba_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第六条（节选）　乡（镇）人民政府负责本行政区域村镇规划、建设和管理工作。
直接负责事项
-/
def check_1130839cb8ba_6 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域村镇规划、建设和管理工作"⟩
theorem rule_1130839cb8ba_6 (x : Record) :
    assess check_1130839cb8ba_6 x = .missing ↔
      x.inScope check_1130839cb8ba_6.office check_1130839cb8ba_6.matter = .yes ∧
      allocation check_1130839cb8ba_6 x = .yes ∧ x.performed check_1130839cb8ba_6.office check_1130839cb8ba_6.matter = .no :=
  missing_iff _ _
example : tests check_1130839cb8ba_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十四条（节选）　乡（镇）人民政府负责限额以下村镇建设工程的质量安全监管。
直接负责事项
-/
def check_1130839cb8ba_24 : Rule := ⟨.direct, "乡（镇）人民政府", "限额以下村镇建设工程的质量安全监管"⟩
theorem rule_1130839cb8ba_24 (x : Record) :
    assess check_1130839cb8ba_24 x = .missing ↔
      x.inScope check_1130839cb8ba_24.office check_1130839cb8ba_24.matter = .yes ∧
      allocation check_1130839cb8ba_24 x = .yes ∧ x.performed check_1130839cb8ba_24.office check_1130839cb8ba_24.matter = .no :=
  missing_iff _ _
example : tests check_1130839cb8ba_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第三十八条（节选）　区县（自治县）人民政府负责本行政区域内名镇名村的保护管理工作。
直接负责事项
-/
def check_1130839cb8ba_38 : Rule := ⟨.direct, "区县（自治县）人民政府", "本行政区域内名镇名村的保护管理工作"⟩
theorem rule_1130839cb8ba_38 (x : Record) :
    assess check_1130839cb8ba_38 x = .missing ↔
      x.inScope check_1130839cb8ba_38.office check_1130839cb8ba_38.matter = .yes ∧
      allocation check_1130839cb8ba_38 x = .yes ∧ x.performed check_1130839cb8ba_38.office check_1130839cb8ba_38.matter = .no :=
  missing_iff _ _
example : tests check_1130839cb8ba_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三条（节选）　市、区县（自治县）人民政府残疾人工作委员会负责组织、协调、指导、督促有关部门做好残疾人事业的工作。
直接负责事项
-/
def check_f2bf49c1e2d0_3 : Rule := ⟨.direct, "市、区县（自治县）人民政府残疾人工作委员会", "组织、协调、指导、督促有关部门做好残疾人事业的工作"⟩
theorem rule_f2bf49c1e2d0_3 (x : Record) :
    assess check_f2bf49c1e2d0_3 x = .missing ↔
      x.inScope check_f2bf49c1e2d0_3.office check_f2bf49c1e2d0_3.matter = .yes ∧
      allocation check_f2bf49c1e2d0_3 x = .yes ∧ x.performed check_f2bf49c1e2d0_3.office check_f2bf49c1e2d0_3.matter = .no :=
  missing_iff _ _
example : tests check_f2bf49c1e2d0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十七条（节选）　规划、城乡建设、交通、市政、通信、经济信息等部门应当按照各自的职责，对无障碍设施的规划、设计、建设、养护和使用实施监督管理。
职责分工事项
-/
def check_f2bf49c1e2d0_37 : Rule := ⟨.allocated, "规划、城乡建设、交通、市政、通信、经济信息等部门", "对无障碍设施的规划、设计、建设、养护和使用实施监督管理"⟩
theorem rule_f2bf49c1e2d0_37 (x : Record) :
    assess check_f2bf49c1e2d0_37 x = .missing ↔
      x.inScope check_f2bf49c1e2d0_37.office check_f2bf49c1e2d0_37.matter = .yes ∧
      allocation check_f2bf49c1e2d0_37 x = .yes ∧ x.performed check_f2bf49c1e2d0_37.office check_f2bf49c1e2d0_37.matter = .no :=
  missing_iff _ _
example : tests check_f2bf49c1e2d0_37 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第四条（节选）　市民政部门负责全市的殡葬管理工作；
直接负责事项
-/
def check_30103694f75a_4 : Rule := ⟨.direct, "市民政部门", "全市的殡葬管理工作"⟩
theorem rule_30103694f75a_4 (x : Record) :
    assess check_30103694f75a_4 x = .missing ↔
      x.inScope check_30103694f75a_4.office check_30103694f75a_4.matter = .yes ∧
      allocation check_30103694f75a_4 x = .yes ∧ x.performed check_30103694f75a_4.office check_30103694f75a_4.matter = .no :=
  missing_iff _ _
example : tests check_30103694f75a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第五条（节选）　市、区县（自治县）气象主管机构负责灾害性天气的监测、预报、预警以及气象灾害风险评估、气候可行性论证、雷电灾害防御、人工影响天气等气象灾害防御的组织管理工作。
直接负责事项
-/
def check_655ed2704514_5 : Rule := ⟨.direct, "市、区县（自治县）气象主管机构", "灾害性天气的监测、预报、预警以及气象灾害风险评估、气候可行性论证、雷电灾害防御、人工影响天气等气象灾害防御的组织管理工作"⟩
theorem rule_655ed2704514_5 (x : Record) :
    assess check_655ed2704514_5 x = .missing ↔
      x.inScope check_655ed2704514_5.office check_655ed2704514_5.matter = .yes ∧
      allocation check_655ed2704514_5 x = .yes ∧ x.performed check_655ed2704514_5.office check_655ed2704514_5.matter = .no :=
  missing_iff _ _
example : tests check_655ed2704514_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第五条（节选）　渔业行政主管部门负责对本市行政区域内的渔业船舶和渔港水域实施安全监督管理。
直接负责事项
-/
def check_9ab1719119f5_5 : Rule := ⟨.direct, "渔业行政主管部门", "对本市行政区域内的渔业船舶和渔港水域实施安全监督管理"⟩
theorem rule_9ab1719119f5_5 (x : Record) :
    assess check_9ab1719119f5_5 x = .missing ↔
      x.inScope check_9ab1719119f5_5.office check_9ab1719119f5_5.matter = .yes ∧
      allocation check_9ab1719119f5_5 x = .yes ∧ x.performed check_9ab1719119f5_5.office check_9ab1719119f5_5.matter = .no :=
  missing_iff _ _
example : tests check_9ab1719119f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二十九条（节选）　海事管理机构负责水上救助的组织、指挥。
直接负责事项
-/
def check_9ab1719119f5_29 : Rule := ⟨.direct, "海事管理机构", "水上救助的组织、指挥"⟩
theorem rule_9ab1719119f5_29 (x : Record) :
    assess check_9ab1719119f5_29 x = .missing ↔
      x.inScope check_9ab1719119f5_29.office check_9ab1719119f5_29.matter = .yes ∧
      allocation check_9ab1719119f5_29 x = .yes ∧ x.performed check_9ab1719119f5_29.office check_9ab1719119f5_29.matter = .no :=
  missing_iff _ _
example : tests check_9ab1719119f5_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第五条（节选）　教育、民政、人力社保、生态环境、交通、水利、农业农村、文化旅游、应急、市场监管、体育等部门应当在各自职责范围内，协助公安机关做好水域治安管理工作。
职责分工事项
-/
def check_52985f94780a_5 : Rule := ⟨.allocated, "教育、民政、人力社保、生态环境、交通、水利、农业农村、文化旅游、应急、市场监管、体育等部门", "协助公安机关做好水域治安管理工作"⟩
theorem rule_52985f94780a_5 (x : Record) :
    assess check_52985f94780a_5 x = .missing ↔
      x.inScope check_52985f94780a_5.office check_52985f94780a_5.matter = .yes ∧
      allocation check_52985f94780a_5 x = .yes ∧ x.performed check_52985f94780a_5.office check_52985f94780a_5.matter = .no :=
  missing_iff _ _
example : tests check_52985f94780a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二十四条（节选）　公安机关、交通、应急等部门和消防救援等机构在各自职责范围内负责有关工作。
职责分工事项
-/
def check_52985f94780a_24 : Rule := ⟨.allocated, "公安机关、交通、应急等部门和消防救援等机构", "负责有关工作"⟩
theorem rule_52985f94780a_24 (x : Record) :
    assess check_52985f94780a_24 x = .missing ↔
      x.inScope check_52985f94780a_24.office check_52985f94780a_24.matter = .yes ∧
      allocation check_52985f94780a_24 x = .yes ∧ x.performed check_52985f94780a_24.office check_52985f94780a_24.matter = .no :=
  missing_iff _ _
example : tests check_52985f94780a_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第六条（节选）　市、区县（自治县）发展和改革、国土、建设、环保、交通、气象、测绘等有关部门在各自职责范围内依法配合做好有关水文工作。
职责分工事项
-/
def check_0a720ed8e961_6 : Rule := ⟨.allocated, "市、区县（自治县）发展和改革、国土、建设、环保、交通、气象、测绘等有关部门", "依法配合做好有关水文工作"⟩
theorem rule_0a720ed8e961_6 (x : Record) :
    assess check_0a720ed8e961_6 x = .missing ↔
      x.inScope check_0a720ed8e961_6.office check_0a720ed8e961_6.matter = .yes ∧
      allocation check_0a720ed8e961_6 x = .yes ∧ x.performed check_0a720ed8e961_6.office check_0a720ed8e961_6.matter = .no :=
  missing_iff _ _
example : tests check_0a720ed8e961_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第四条（节选）　市、区县（自治县）人民政府水行政主管部门负责本行政区域的水资源管理和监督工作。
直接负责事项
-/
def check_53a67d8c3adb_4 : Rule := ⟨.direct, "市、区县（自治县）人民政府水行政主管部门", "本行政区域的水资源管理和监督工作"⟩
theorem rule_53a67d8c3adb_4 (x : Record) :
    assess check_53a67d8c3adb_4 x = .missing ↔
      x.inScope check_53a67d8c3adb_4.office check_53a67d8c3adb_4.matter = .yes ∧
      allocation check_53a67d8c3adb_4 x = .yes ∧ x.performed check_53a67d8c3adb_4.office check_53a67d8c3adb_4.matter = .no :=
  missing_iff _ _
example : tests check_53a67d8c3adb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第五条（节选）　区县（自治县）水行政主管部门负责本行政区域内河道的统一管理工作。
直接负责事项
-/
def check_d67616795869_5 : Rule := ⟨.direct, "区县（自治县）水行政主管部门", "本行政区域内河道的统一管理工作"⟩
theorem rule_d67616795869_5 (x : Record) :
    assess check_d67616795869_5 x = .missing ↔
      x.inScope check_d67616795869_5.office check_d67616795869_5.matter = .yes ∧
      allocation check_d67616795869_5 x = .yes ∧ x.performed check_d67616795869_5.office check_d67616795869_5.matter = .no :=
  missing_iff _ _
example : tests check_d67616795869_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第四条（节选）　市、区县（自治县）人民政府其他有关部门依照各自职责，为法律援助工作提供支持和保障。
职责分工事项
-/
def check_f6e3715d753a_4 : Rule := ⟨.allocated, "市、区县（自治县）人民政府其他有关部门", "为法律援助工作提供支持和保障"⟩
theorem rule_f6e3715d753a_4 (x : Record) :
    assess check_f6e3715d753a_4 x = .missing ↔
      x.inScope check_f6e3715d753a_4.office check_f6e3715d753a_4.matter = .yes ∧
      allocation check_f6e3715d753a_4 x = .yes ∧ x.performed check_f6e3715d753a_4.office check_f6e3715d753a_4.matter = .no :=
  missing_iff _ _
example : tests check_f6e3715d753a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第四条（节选）　市、区县（自治县）规划自然资源主管部门负责本行政区域测绘地理信息工作的统一监督管理。
直接负责事项
-/
def check_df27ece25c7e_4 : Rule := ⟨.direct, "市、区县（自治县）规划自然资源主管部门", "本行政区域测绘地理信息工作的统一监督管理"⟩
theorem rule_df27ece25c7e_4 (x : Record) :
    assess check_df27ece25c7e_4 x = .missing ↔
      x.inScope check_df27ece25c7e_4.office check_df27ece25c7e_4.matter = .yes ∧
      allocation check_df27ece25c7e_4 x = .yes ∧ x.performed check_df27ece25c7e_4.office check_df27ece25c7e_4.matter = .no :=
  missing_iff _ _
example : tests check_df27ece25c7e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第四十四条（节选）　市规划自然资源主管部门负责审核主要表现地在本市行政区域内的地图。
直接负责事项
-/
def check_df27ece25c7e_44 : Rule := ⟨.direct, "市规划自然资源主管部门", "审核主要表现地在本市行政区域内的地图"⟩
theorem rule_df27ece25c7e_44 (x : Record) :
    assess check_df27ece25c7e_44 x = .missing ↔
      x.inScope check_df27ece25c7e_44.office check_df27ece25c7e_44.matter = .yes ∧
      allocation check_df27ece25c7e_44 x = .yes ∧ x.performed check_df27ece25c7e_44.office check_df27ece25c7e_44.matter = .no :=
  missing_iff _ _
example : tests check_df27ece25c7e_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五条（节选）　市、区县（自治县）人民政府其他有关部门在各自职责范围内，依法做好消防工作。
职责分工事项
-/
def check_e044c29a15fc_5 : Rule := ⟨.allocated, "市、区县（自治县）人民政府其他有关部门", "依法做好消防工作"⟩
theorem rule_e044c29a15fc_5 (x : Record) :
    assess check_e044c29a15fc_5 x = .missing ↔
      x.inScope check_e044c29a15fc_5.office check_e044c29a15fc_5.matter = .yes ∧
      allocation check_e044c29a15fc_5 x = .yes ∧ x.performed check_e044c29a15fc_5.office check_e044c29a15fc_5.matter = .no :=
  missing_iff _ _
example : tests check_e044c29a15fc_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第四条（节选）　市、区县（自治县）人民政府价格主管部门负责本行政区域内的价格认定监督管理。
直接负责事项
-/
def check_8bf2674a0b5d_4 : Rule := ⟨.direct, "市、区县（自治县）人民政府价格主管部门", "本行政区域内的价格认定监督管理"⟩
theorem rule_8bf2674a0b5d_4 (x : Record) :
    assess check_8bf2674a0b5d_4 x = .missing ↔
      x.inScope check_8bf2674a0b5d_4.office check_8bf2674a0b5d_4.matter = .yes ∧
      allocation check_8bf2674a0b5d_4 x = .yes ∧ x.performed check_8bf2674a0b5d_4.office check_8bf2674a0b5d_4.matter = .no :=
  missing_iff _ _
example : tests check_8bf2674a0b5d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第六条（节选）　区县（自治县）价格认定机构负责本区县（自治县）单位提出的价格认定。
直接负责事项
-/
def check_8bf2674a0b5d_6 : Rule := ⟨.direct, "区县（自治县）价格认定机构", "本区县（自治县）单位提出的价格认定"⟩
theorem rule_8bf2674a0b5d_6 (x : Record) :
    assess check_8bf2674a0b5d_6 x = .missing ↔
      x.inScope check_8bf2674a0b5d_6.office check_8bf2674a0b5d_6.matter = .yes ∧
      allocation check_8bf2674a0b5d_6 x = .yes ∧ x.performed check_8bf2674a0b5d_6.office check_8bf2674a0b5d_6.matter = .no :=
  missing_iff _ _
example : tests check_8bf2674a0b5d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第五条（节选）　本市公安、交通、市场监管、生态环境、应急管理等有关部门按照各自职责，共同做好液化气安全监督管理工作。
职责分工事项
-/
def check_cd55c1200222_5 : Rule := ⟨.allocated, "本市公安、交通、市场监管、生态环境、应急管理等有关部门", "共同做好液化气安全监督管理工作"⟩
theorem rule_cd55c1200222_5 (x : Record) :
    assess check_cd55c1200222_5 x = .missing ↔
      x.inScope check_cd55c1200222_5.office check_cd55c1200222_5.matter = .yes ∧
      allocation check_cd55c1200222_5 x = .yes ∧ x.performed check_cd55c1200222_5.office check_cd55c1200222_5.matter = .no :=
  missing_iff _ _
example : tests check_cd55c1200222_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第三条（节选）　公安、市场监管、海关、交通等行政管理部门应当在各自的职责范围内，协同烟草专卖行政主管部门做好烟草专卖管理工作。
职责分工事项
-/
def check_a833291cc530_3 : Rule := ⟨.allocated, "公安、市场监管、海关、交通等行政管理部门", "协同烟草专卖行政主管部门做好烟草专卖管理工作"⟩
theorem rule_a833291cc530_3 (x : Record) :
    assess check_a833291cc530_3 x = .missing ↔
      x.inScope check_a833291cc530_3.office check_a833291cc530_3.matter = .yes ∧
      allocation check_a833291cc530_3 x = .yes ∧ x.performed check_a833291cc530_3.office check_a833291cc530_3.matter = .no :=
  missing_iff _ _
example : tests check_a833291cc530_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第三条（节选）　公安机关负责烟花爆竹燃放安全管理。
直接负责事项
-/
def check_2ec2ddb23cfc_3 : Rule := ⟨.direct, "公安机关", "烟花爆竹燃放安全管理"⟩
theorem rule_2ec2ddb23cfc_3 (x : Record) :
    assess check_2ec2ddb23cfc_3 x = .missing ↔
      x.inScope check_2ec2ddb23cfc_3.office check_2ec2ddb23cfc_3.matter = .yes ∧
      allocation check_2ec2ddb23cfc_3 x = .yes ∧ x.performed check_2ec2ddb23cfc_3.office check_2ec2ddb23cfc_3.matter = .no :=
  missing_iff _ _
example : tests check_2ec2ddb23cfc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第四条（节选）　市、区县（自治县）住房城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_53b44a05d5c7_4 : Rule := ⟨.direct, "市、区县（自治县）住房城乡建设主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_53b44a05d5c7_4 (x : Record) :
    assess check_53b44a05d5c7_4 x = .missing ↔
      x.inScope check_53b44a05d5c7_4.office check_53b44a05d5c7_4.matter = .yes ∧
      allocation check_53b44a05d5c7_4 x = .yes ∧ x.performed check_53b44a05d5c7_4.office check_53b44a05d5c7_4.matter = .no :=
  missing_iff _ _
example : tests check_53b44a05d5c7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第五条（节选）　市、区县（自治县）人民政府特种设备安全监督管理部门负责本行政区域内特种设备安全监督管理工作。
直接负责事项
-/
def check_27101f8a98b3_5 : Rule := ⟨.direct, "市、区县（自治县）人民政府特种设备安全监督管理部门", "本行政区域内特种设备安全监督管理工作"⟩
theorem rule_27101f8a98b3_5 (x : Record) :
    assess check_27101f8a98b3_5 x = .missing ↔
      x.inScope check_27101f8a98b3_5.office check_27101f8a98b3_5.matter = .yes ∧
      allocation check_27101f8a98b3_5 x = .yes ∧ x.performed check_27101f8a98b3_5.office check_27101f8a98b3_5.matter = .no :=
  missing_iff _ _
example : tests check_27101f8a98b3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第三条（节选）　消防救援机构负责电动自行车充换电设施消防安全监督管理工作。
直接负责事项
-/
def check_f728c9b64678_3 : Rule := ⟨.direct, "消防救援机构", "电动自行车充换电设施消防安全监督管理工作"⟩
theorem rule_f728c9b64678_3 (x : Record) :
    assess check_f728c9b64678_3 x = .missing ↔
      x.inScope check_f728c9b64678_3.office check_f728c9b64678_3.matter = .yes ∧
      allocation check_f728c9b64678_3 x = .yes ∧ x.performed check_f728c9b64678_3.office check_f728c9b64678_3.matter = .no :=
  missing_iff _ _
example : tests check_f728c9b64678_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第五条（节选）　知识产权部门负责统筹协调和组织实施知识产权保护和促进工作。
直接负责事项
-/
def check_cadb0a146849_5 : Rule := ⟨.direct, "知识产权部门", "统筹协调和组织实施知识产权保护和促进工作"⟩
theorem rule_cadb0a146849_5 (x : Record) :
    assess check_cadb0a146849_5 x = .missing ↔
      x.inScope check_cadb0a146849_5.office check_cadb0a146849_5.matter = .yes ∧
      allocation check_cadb0a146849_5 x = .yes ∧ x.performed check_cadb0a146849_5.office check_cadb0a146849_5.matter = .no :=
  missing_iff _ _
example : tests check_cadb0a146849_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第二十七条（节选）　市知识产权部门负责处理本行政区域内涉外、涉港澳台或者侵权行为地涉及两个以上区县（自治县）的有重大影响的专利侵权纠纷行政裁决案件。
直接负责事项
-/
def check_cadb0a146849_27 : Rule := ⟨.direct, "市知识产权部门", "处理本行政区域内涉外、涉港澳台或者侵权行为地涉及两个以上区县（自治县）的有重大影响的专利侵权纠纷行政裁决案件"⟩
theorem rule_cadb0a146849_27 (x : Record) :
    assess check_cadb0a146849_27 x = .missing ↔
      x.inScope check_cadb0a146849_27.office check_cadb0a146849_27.matter = .yes ∧
      allocation check_cadb0a146849_27 x = .yes ∧ x.performed check_cadb0a146849_27.office check_cadb0a146849_27.matter = .no :=
  missing_iff _ _
example : tests check_cadb0a146849_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第五条（节选）　规划自然资源主管部门负责本行政区域内矿产资源勘查、开采和保护的监督管理工作。
直接负责事项
-/
def check_6a8481b08d26_5 : Rule := ⟨.direct, "规划自然资源主管部门", "本行政区域内矿产资源勘查、开采和保护的监督管理工作"⟩
theorem rule_6a8481b08d26_5 (x : Record) :
    assess check_6a8481b08d26_5 x = .missing ↔
      x.inScope check_6a8481b08d26_5.office check_6a8481b08d26_5.matter = .yes ∧
      allocation check_6a8481b08d26_5 x = .yes ∧ x.performed check_6a8481b08d26_5.office check_6a8481b08d26_5.matter = .no :=
  missing_iff _ _
example : tests check_6a8481b08d26_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第六条（节选）　监察、审计、财政、物价、计划等部门应当按照各自的职责，配合企业负担监督机构做好企业负担监督工作。
职责分工事项
-/
def check_e2af3ded93f5_6 : Rule := ⟨.allocated, "监察、审计、财政、物价、计划等部门", "配合企业负担监督机构做好企业负担监督工作"⟩
theorem rule_e2af3ded93f5_6 (x : Record) :
    assess check_e2af3ded93f5_6 x = .missing ↔
      x.inScope check_e2af3ded93f5_6.office check_e2af3ded93f5_6.matter = .yes ∧
      allocation check_e2af3ded93f5_6 x = .yes ∧ x.performed check_e2af3ded93f5_6.office check_e2af3ded93f5_6.matter = .no :=
  missing_iff _ _
example : tests check_e2af3ded93f5_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第五条（节选）　发展改革、科技、财政、人力社保、规划自然资源、市场监管、知识产权、金融监管等有关部门应当在各自职责范围内，做好种子相关工作。
职责分工事项
-/
def check_a6e075c21a58_5 : Rule := ⟨.allocated, "发展改革、科技、财政、人力社保、规划自然资源、市场监管、知识产权、金融监管等有关部门", "做好种子相关工作"⟩
theorem rule_a6e075c21a58_5 (x : Record) :
    assess check_a6e075c21a58_5 x = .missing ↔
      x.inScope check_a6e075c21a58_5.office check_a6e075c21a58_5.matter = .yes ∧
      allocation check_a6e075c21a58_5 x = .yes ∧ x.performed check_a6e075c21a58_5.office check_a6e075c21a58_5.matter = .no :=
  missing_iff _ _
example : tests check_a6e075c21a58_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十二条（节选）　市农作物品种审定委员会负责本市主要农作物品种的审定工作。
直接负责事项
-/
def check_a6e075c21a58_12 : Rule := ⟨.direct, "市农作物品种审定委员会", "本市主要农作物品种的审定工作"⟩
theorem rule_a6e075c21a58_12 (x : Record) :
    assess check_a6e075c21a58_12 x = .missing ↔
      x.inScope check_a6e075c21a58_12.office check_a6e075c21a58_12.matter = .yes ∧
      allocation check_a6e075c21a58_12 x = .yes ∧ x.performed check_a6e075c21a58_12.office check_a6e075c21a58_12.matter = .no :=
  missing_iff _ _
example : tests check_a6e075c21a58_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十条（节选）　其他行政部门按照各自职责，负责有关科普工作。
职责分工事项
-/
def check_2d5068a3b091_10 : Rule := ⟨.allocated, "其他行政部门", "负责有关科普工作"⟩
theorem rule_2d5068a3b091_10 (x : Record) :
    assess check_2d5068a3b091_10 x = .missing ↔
      x.inScope check_2d5068a3b091_10.office check_2d5068a3b091_10.matter = .yes ∧
      allocation check_2d5068a3b091_10 x = .yes ∧ x.performed check_2d5068a3b091_10.office check_2d5068a3b091_10.matter = .no :=
  missing_iff _ _
example : tests check_2d5068a3b091_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四条（节选）　市人民政府负责确定重大科技项目布局；
直接负责事项
-/
def check_5d8cb914bc4c_4 : Rule := ⟨.direct, "市人民政府", "确定重大科技项目布局"⟩
theorem rule_5d8cb914bc4c_4 (x : Record) :
    assess check_5d8cb914bc4c_4 x = .missing ↔
      x.inScope check_5d8cb914bc4c_4.office check_5d8cb914bc4c_4.matter = .yes ∧
      allocation check_5d8cb914bc4c_4 x = .yes ∧ x.performed check_5d8cb914bc4c_4.office check_5d8cb914bc4c_4.matter = .no :=
  missing_iff _ _
example : tests check_5d8cb914bc4c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五条（节选）　市、区县（自治县）其他行政部门应当按照各自职责推进科技创新。
职责分工事项
-/
def check_5d8cb914bc4c_5 : Rule := ⟨.allocated, "市、区县（自治县）其他行政部门", "推进科技创新"⟩
theorem rule_5d8cb914bc4c_5 (x : Record) :
    assess check_5d8cb914bc4c_5 x = .missing ↔
      x.inScope check_5d8cb914bc4c_5.office check_5d8cb914bc4c_5.matter = .yes ∧
      allocation check_5d8cb914bc4c_5 x = .yes ∧ x.performed check_5d8cb914bc4c_5.office check_5d8cb914bc4c_5.matter = .no :=
  missing_iff _ _
example : tests check_5d8cb914bc4c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第六条（节选）　发展改革、司法行政、财政、人力社保、应急管理、市场监管等部门按照各自职责，做好精神卫生相关工作。
职责分工事项
-/
def check_a2c7177e9fd0_6 : Rule := ⟨.allocated, "发展改革、司法行政、财政、人力社保、应急管理、市场监管等部门", "做好精神卫生相关工作"⟩
theorem rule_a2c7177e9fd0_6 (x : Record) :
    assess check_a2c7177e9fd0_6 x = .missing ↔
      x.inScope check_a2c7177e9fd0_6.office check_a2c7177e9fd0_6.matter = .yes ∧
      allocation check_a2c7177e9fd0_6 x = .yes ∧ x.performed check_a2c7177e9fd0_6.office check_a2c7177e9fd0_6.matter = .no :=
  missing_iff _ _
example : tests check_a2c7177e9fd0_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第四条（节选）　市、区县（自治县）人民政府统计机构负责本行政区域内统计工作的组织领导、管理协调和监督检查。
直接负责事项
-/
def check_842985b7e795_4 : Rule := ⟨.direct, "市、区县（自治县）人民政府统计机构", "本行政区域内统计工作的组织领导、管理协调和监督检查"⟩
theorem rule_842985b7e795_4 (x : Record) :
    assess check_842985b7e795_4 x = .missing ↔
      x.inScope check_842985b7e795_4.office check_842985b7e795_4.matter = .yes ∧
      allocation check_842985b7e795_4 x = .yes ∧ x.performed check_842985b7e795_4.office check_842985b7e795_4.matter = .no :=
  missing_iff _ _
example : tests check_842985b7e795_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第二十二条（节选）　市、区县（自治县）人民政府统计机构负责审定、公布、出版本地区的基本统计资料。
直接负责事项
-/
def check_842985b7e795_22 : Rule := ⟨.direct, "市、区县（自治县）人民政府统计机构", "审定、公布、出版本地区的基本统计资料"⟩
theorem rule_842985b7e795_22 (x : Record) :
    assess check_842985b7e795_22 x = .missing ↔
      x.inScope check_842985b7e795_22.office check_842985b7e795_22.matter = .yes ∧
      allocation check_842985b7e795_22 x = .yes ∧ x.performed check_842985b7e795_22.office check_842985b7e795_22.matter = .no :=
  missing_iff _ _
example : tests check_842985b7e795_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十六条（节选）　市、区县（自治县）人民政府统计机构负责本行政区域内统计工作的监督检查；
直接负责事项
-/
def check_842985b7e795_36 : Rule := ⟨.direct, "市、区县（自治县）人民政府统计机构", "本行政区域内统计工作的监督检查"⟩
theorem rule_842985b7e795_36 (x : Record) :
    assess check_842985b7e795_36 x = .missing ↔
      x.inScope check_842985b7e795_36.office check_842985b7e795_36.matter = .yes ∧
      allocation check_842985b7e795_36 x = .yes ∧ x.performed check_842985b7e795_36.office check_842985b7e795_36.matter = .no :=
  missing_iff _ _
example : tests check_842985b7e795_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第四条（节选）　人力资源和社会保障行政部门负责职工权益保障工作。
直接负责事项
-/
def check_a8a6f7291199_4 : Rule := ⟨.direct, "人力资源和社会保障行政部门", "职工权益保障工作"⟩
theorem rule_a8a6f7291199_4 (x : Record) :
    assess check_a8a6f7291199_4 x = .missing ↔
      x.inScope check_a8a6f7291199_4.office check_a8a6f7291199_4.matter = .yes ∧
      allocation check_a8a6f7291199_4 x = .yes ∧ x.performed check_a8a6f7291199_4.office check_a8a6f7291199_4.matter = .no :=
  missing_iff _ _
example : tests check_a8a6f7291199_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第五条（节选）　市、区县（自治县）交通主管部门所属的航道机构负责管辖范围内航道管理的具体事务性工作。
直接负责事项
-/
def check_01b1d183b832_5 : Rule := ⟨.direct, "市、区县（自治县）交通主管部门所属的航道机构", "管辖范围内航道管理的具体事务性工作"⟩
theorem rule_01b1d183b832_5 (x : Record) :
    assess check_01b1d183b832_5 x = .missing ↔
      x.inScope check_01b1d183b832_5.office check_01b1d183b832_5.matter = .yes ∧
      allocation check_01b1d183b832_5 x = .yes ∧ x.performed check_01b1d183b832_5.office check_01b1d183b832_5.matter = .no :=
  missing_iff _ _
example : tests check_01b1d183b832_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十一条（节选）　市交通主管部门负责市级审批、核准、备案的航道工程建设项目的监督管理；
直接负责事项
-/
def check_01b1d183b832_11 : Rule := ⟨.direct, "市交通主管部门", "市级审批、核准、备案的航道工程建设项目的监督管理"⟩
theorem rule_01b1d183b832_11 (x : Record) :
    assess check_01b1d183b832_11 x = .missing ↔
      x.inScope check_01b1d183b832_11.office check_01b1d183b832_11.matter = .yes ∧
      allocation check_01b1d183b832_11 x = .yes ∧ x.performed check_01b1d183b832_11.office check_01b1d183b832_11.matter = .no :=
  missing_iff _ _
example : tests check_01b1d183b832_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第十一条（节选）　农业农村、教育、科技、财政、生态环境、市场监管、统计、税务等部门按照各自职责做好有关节能工作。
职责分工事项
-/
def check_e23e4cd68bef_11 : Rule := ⟨.allocated, "农业农村、教育、科技、财政、生态环境、市场监管、统计、税务等部门", "做好有关节能工作"⟩
theorem rule_e23e4cd68bef_11 (x : Record) :
    assess check_e23e4cd68bef_11 x = .missing ↔
      x.inScope check_e23e4cd68bef_11.office check_e23e4cd68bef_11.matter = .yes ∧
      allocation check_e23e4cd68bef_11 x = .yes ∧ x.performed check_e23e4cd68bef_11.office check_e23e4cd68bef_11.matter = .no :=
  missing_iff _ _
example : tests check_e23e4cd68bef_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第六条（节选）　市和区县（自治县）价格主管部门负责本行政区域内行政事业性收费行为的管理和监督检查工作。
直接负责事项
-/
def check_c7cd60342733_6 : Rule := ⟨.direct, "市和区县（自治县）价格主管部门", "本行政区域内行政事业性收费行为的管理和监督检查工作"⟩
theorem rule_c7cd60342733_6 (x : Record) :
    assess check_c7cd60342733_6 x = .missing ↔
      x.inScope check_c7cd60342733_6.office check_c7cd60342733_6.matter = .yes ∧
      allocation check_c7cd60342733_6 x = .yes ∧ x.performed check_c7cd60342733_6.office check_c7cd60342733_6.matter = .no :=
  missing_iff _ _
example : tests check_c7cd60342733_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第三条（节选）　市、区县（自治县）人民政府负责本行政区域内的行政执法监督工作。
直接负责事项
-/
def check_aef139b56dc8_3 : Rule := ⟨.direct, "市、区县（自治县）人民政府", "本行政区域内的行政执法监督工作"⟩
theorem rule_aef139b56dc8_3 (x : Record) :
    assess check_aef139b56dc8_3 x = .missing ↔
      x.inScope check_aef139b56dc8_3.office check_aef139b56dc8_3.matter = .yes ∧
      allocation check_aef139b56dc8_3 x = .yes ∧ x.performed check_aef139b56dc8_3.office check_aef139b56dc8_3.matter = .no :=
  missing_iff _ _
example : tests check_aef139b56dc8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第三条（节选）　市人民政府负责组织、领导全市行政执法责任制的建立、落实工作；
直接负责事项
-/
def check_a1cf67ed8b99_3 : Rule := ⟨.direct, "市人民政府", "组织、领导全市行政执法责任制的建立、落实工作"⟩
theorem rule_a1cf67ed8b99_3 (x : Record) :
    assess check_a1cf67ed8b99_3 x = .missing ↔
      x.inScope check_a1cf67ed8b99_3.office check_a1cf67ed8b99_3.matter = .yes ∧
      allocation check_a1cf67ed8b99_3 x = .yes ∧ x.performed check_a1cf67ed8b99_3.office check_a1cf67ed8b99_3.matter = .no :=
  missing_iff _ _
example : tests check_a1cf67ed8b99_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三条（节选）　市质量技术监督行政管理部门负责本市计量工作的统一监督管理；
直接负责事项
-/
def check_450c84cac489_3 : Rule := ⟨.direct, "市质量技术监督行政管理部门", "本市计量工作的统一监督管理"⟩
theorem rule_450c84cac489_3 (x : Record) :
    assess check_450c84cac489_3 x = .missing ↔
      x.inScope check_450c84cac489_3.office check_450c84cac489_3.matter = .yes ∧
      allocation check_450c84cac489_3 x = .yes ∧ x.performed check_450c84cac489_3.office check_450c84cac489_3.matter = .no :=
  missing_iff _ _
example : tests check_450c84cac489_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第四条（节选）　市质量技术监督行政管理部门负责统一规划并建立本市或区域性社会公用计量标准。
直接负责事项
-/
def check_450c84cac489_4 : Rule := ⟨.direct, "市质量技术监督行政管理部门", "统一规划并建立本市或区域性社会公用计量标准"⟩
theorem rule_450c84cac489_4 (x : Record) :
    assess check_450c84cac489_4 x = .missing ↔
      x.inScope check_450c84cac489_4.office check_450c84cac489_4.matter = .yes ∧
      allocation check_450c84cac489_4 x = .yes ∧ x.performed check_450c84cac489_4.office check_450c84cac489_4.matter = .no :=
  missing_iff _ _
example : tests check_450c84cac489_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第五条（节选）　市发展改革、公安、财政、规划自然资源、生态环境、城市管理、水利、文化旅游、卫生健康、应急管理、市场监管、国防动员、消防救援等部门应当按照各自职责，做好轨道交通有关管理工作。
职责分工事项
-/
def check_ffbbccced29c_5 : Rule := ⟨.allocated, "市发展改革、公安、财政、规划自然资源、生态环境、城市管理、水利、文化旅游、卫生健康、应急管理、市场监管、国防动员、消防救援等部门", "做好轨道交通有关管理工作"⟩
theorem rule_ffbbccced29c_5 (x : Record) :
    assess check_ffbbccced29c_5 x = .missing ↔
      x.inScope check_ffbbccced29c_5.office check_ffbbccced29c_5.matter = .yes ∧
      allocation check_ffbbccced29c_5 x = .yes ∧ x.performed check_ffbbccced29c_5.office check_ffbbccced29c_5.matter = .no :=
  missing_iff _ _
example : tests check_ffbbccced29c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第五条（节选）　区县（自治县）交通主管部门负责本行政区域内的道路运输管理工作。
直接负责事项
-/
def check_054a00526d21_5 : Rule := ⟨.direct, "区县（自治县）交通主管部门", "本行政区域内的道路运输管理工作"⟩
theorem rule_054a00526d21_5 (x : Record) :
    assess check_054a00526d21_5 x = .missing ↔
      x.inScope check_054a00526d21_5.office check_054a00526d21_5.matter = .yes ∧
      allocation check_054a00526d21_5 x = .yes ∧ x.performed check_054a00526d21_5.office check_054a00526d21_5.matter = .no :=
  missing_iff _ _
example : tests check_054a00526d21_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第五条（节选）　市、区县（自治县）卫生健康部门负责遗体和人体器官捐献工作的管理和监督工作。
直接负责事项
-/
def check_68808a260b78_5 : Rule := ⟨.direct, "市、区县（自治县）卫生健康部门", "遗体和人体器官捐献工作的管理和监督工作"⟩
theorem rule_68808a260b78_5 (x : Record) :
    assess check_68808a260b78_5 x = .missing ↔
      x.inScope check_68808a260b78_5.office check_68808a260b78_5.matter = .yes ∧
      allocation check_68808a260b78_5 x = .yes ∧ x.performed check_68808a260b78_5.office check_68808a260b78_5.matter = .no :=
  missing_iff _ _
example : tests check_68808a260b78_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第六条（节选）　发展改革、教育、经济信息、公安、规划自然资源、生态环境、住房城乡建设、城市管理、水行政、农业农村、应急管理、通信管理、林业等部门按照各自职责负责铁路沿线安全管理工作。
职责分工事项
-/
def check_a86ce9b2de09_6 : Rule := ⟨.allocated, "发展改革、教育、经济信息、公安、规划自然资源、生态环境、住房城乡建设、城市管理、水行政、农业农村、应急管理、通信管理、林业等部门", "负责铁路沿线安全管理工作"⟩
theorem rule_a86ce9b2de09_6 (x : Record) :
    assess check_a86ce9b2de09_6 x = .missing ↔
      x.inScope check_a86ce9b2de09_6.office check_a86ce9b2de09_6.matter = .yes ∧
      allocation check_a86ce9b2de09_6 x = .yes ∧ x.performed check_a86ce9b2de09_6.office check_a86ce9b2de09_6.matter = .no :=
  missing_iff _ _
example : tests check_a86ce9b2de09_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第五条（节选）　农业、水利、土地、环保等部门按照各自的职责，做好长江防护林体系建设管理的有关工作。
职责分工事项
-/
def check_57f5748c07d4_5 : Rule := ⟨.allocated, "农业、水利、土地、环保等部门", "做好长江防护林体系建设管理的有关工作"⟩
theorem rule_57f5748c07d4_5 (x : Record) :
    assess check_57f5748c07d4_5 x = .missing ↔
      x.inScope check_57f5748c07d4_5.office check_57f5748c07d4_5.matter = .yes ∧
      allocation check_57f5748c07d4_5 x = .yes ∧ x.performed check_57f5748c07d4_5.office check_57f5748c07d4_5.matter = .no :=
  missing_iff _ _
example : tests check_57f5748c07d4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第十九条（节选）　市城乡建设主管部门负责组织对超限高层建筑工程进行抗震设防专项审查、核准。
直接负责事项
-/
def check_552d0ab6a9d8_19 : Rule := ⟨.direct, "市城乡建设主管部门", "组织对超限高层建筑工程进行抗震设防专项审查、核准"⟩
theorem rule_552d0ab6a9d8_19 (x : Record) :
    assess check_552d0ab6a9d8_19 x = .missing ↔
      x.inScope check_552d0ab6a9d8_19.office check_552d0ab6a9d8_19.matter = .yes ∧
      allocation check_552d0ab6a9d8_19 x = .yes ∧ x.performed check_552d0ab6a9d8_19.office check_552d0ab6a9d8_19.matter = .no :=
  missing_iff _ _
example : tests check_552d0ab6a9d8_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第六条（节选）　发展改革、经济信息、教育、民族宗教、财政、城乡建设、城乡规划、农业、商业、卫生、体育、新闻出版、林业、旅游等有关部门在各自职责范围内，负责有关非物质文化遗产的保护、保存工作。
职责分工事项
-/
def check_004e049e1fa0_6 : Rule := ⟨.allocated, "发展改革、经济信息、教育、民族宗教、财政、城乡建设、城乡规划、农业、商业、卫生、体育、新闻出版、林业、旅游等有关部门", "负责有关非物质文化遗产的保护、保存工作"⟩
theorem rule_004e049e1fa0_6 (x : Record) :
    assess check_004e049e1fa0_6 x = .missing ↔
      x.inScope check_004e049e1fa0_6.office check_004e049e1fa0_6.matter = .yes ∧
      allocation check_004e049e1fa0_6 x = .yes ∧ x.performed check_004e049e1fa0_6.office check_004e049e1fa0_6.matter = .no :=
  missing_iff _ _
example : tests check_004e049e1fa0_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第六条（节选）　教育行政部门负责在校未成年人的犯罪预防工作；
直接负责事项
-/
def check_da9d7d22325c_6 : Rule := ⟨.direct, "教育行政部门", "在校未成年人的犯罪预防工作"⟩
theorem rule_da9d7d22325c_6 (x : Record) :
    assess check_da9d7d22325c_6 x = .missing ↔
      x.inScope check_da9d7d22325c_6.office check_da9d7d22325c_6.matter = .yes ∧
      allocation check_da9d7d22325c_6 x = .yes ∧ x.performed check_da9d7d22325c_6.office check_da9d7d22325c_6.matter = .no :=
  missing_iff _ _
example : tests check_da9d7d22325c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第六条（节选）　食品药品监督管理部门负责食品小作坊和食品摊贩的食品安全监督管理工作。
直接负责事项
-/
def check_979be1d2888f_6 : Rule := ⟨.direct, "食品药品监督管理部门", "食品小作坊和食品摊贩的食品安全监督管理工作"⟩
theorem rule_979be1d2888f_6 (x : Record) :
    assess check_979be1d2888f_6 x = .missing ↔
      x.inScope check_979be1d2888f_6.office check_979be1d2888f_6.matter = .yes ∧
      allocation check_979be1d2888f_6 x = .yes ∧ x.performed check_979be1d2888f_6.office check_979be1d2888f_6.matter = .no :=
  missing_iff _ _
example : tests check_979be1d2888f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第四条（节选）　商务部门负责统筹推进重庆火锅产业发展促进工作。
直接负责事项
-/
def check_e17ec1af8ed5_4 : Rule := ⟨.direct, "商务部门", "统筹推进重庆火锅产业发展促进工作"⟩
theorem rule_e17ec1af8ed5_4 (x : Record) :
    assess check_e17ec1af8ed5_4 x = .missing ↔
      x.inScope check_e17ec1af8ed5_4.office check_e17ec1af8ed5_4.matter = .yes ∧
      allocation check_e17ec1af8ed5_4 x = .yes ∧ x.performed check_e17ec1af8ed5_4.office check_e17ec1af8ed5_4.matter = .no :=
  missing_iff _ _
example : tests check_e17ec1af8ed5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
