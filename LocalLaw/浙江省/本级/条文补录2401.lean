import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三十条（节选）　设区的市代表团提出的建议、批评和意见，应当答复相关设区的市人民代表大会常务委员会。
通知告知要求
-/
def check_79caa0aa885c_30 : Rule := ⟨"设区的市代表团提出的建议、批评和意见，", none, "", none, .notify, "答复", "相关设区的市人民代表大会常务委员会"⟩
theorem rule_79caa0aa885c_30 (e : Evidence) :
    review check_79caa0aa885c_30 e = .missing ↔ gap check_79caa0aa885c_30 e :=
  gap_iff check_79caa0aa885c_30 e
example : tests check_79caa0aa885c_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三十三条（节选）　承办单位对代表建议、批评和意见的答复，应当抄送省和相关设区的市人民代表大会常务委员会代表工作机构。
报告报送要求
-/
def check_79caa0aa885c_33 : Rule := ⟨"承办单位对代表建议、批评和意见的答复，", none, "", none, .report, "抄送", "省和相关设区的市人民代表大会常务委员会代表工作机构"⟩
theorem rule_79caa0aa885c_33 (e : Evidence) :
    review check_79caa0aa885c_33 e = .missing ↔ gap check_79caa0aa885c_33 e :=
  gap_iff check_79caa0aa885c_33 e
example : tests check_79caa0aa885c_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第四十二条（节选）　代表建议、批评和意见办理工作情况报告，应当通过浙江人大门户网站等向社会和代表公开。
公示公开要求
-/
def check_79caa0aa885c_42 : Rule := ⟨"代表建议、批评和意见办理工作情况报告，", none, "通过浙江人大门户网站等向社会和代表", none, .publish, "公开", ""⟩
theorem rule_79caa0aa885c_42 (e : Evidence) :
    review check_79caa0aa885c_42 e = .missing ↔ gap check_79caa0aa885c_42 e :=
  gap_iff check_79caa0aa885c_42 e
example : tests check_79caa0aa885c_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第十四条（节选）　经大会主席团通过的关于议案处理意见的报告，应当印发大会全体代表。
文件送达要求
-/
def check_e3cb0d9b003f_14 : Rule := ⟨"经大会主席团通过的关于议案处理意见的报告，", none, "", none, .deliver, "印发", "大会全体代表"⟩
theorem rule_e3cb0d9b003f_14 (e : Evidence) :
    review check_e3cb0d9b003f_14 e = .missing ↔ gap check_e3cb0d9b003f_14 e :=
  gap_iff check_e3cb0d9b003f_14 e
example : tests check_e3cb0d9b003f_14 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第二十条（节选）　省人民代表大会常务委员会会议审议通过的代表议案审议结果报告，应当印发省人民代表大会会议。
文件送达要求
-/
def check_e3cb0d9b003f_20 : Rule := ⟨"省人民代表大会常务委员会会议审议通过的代表议案审议结果报告，", none, "", none, .deliver, "印发", "省人民代表大会会议"⟩
theorem rule_e3cb0d9b003f_20 (e : Evidence) :
    review check_e3cb0d9b003f_20 e = .missing ↔ gap check_e3cb0d9b003f_20 e :=
  gap_iff check_e3cb0d9b003f_20 e
example : tests check_e3cb0d9b003f_20 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第十七条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_c378060d1ceb_17 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_c378060d1ceb_17 (e : Evidence) :
    review check_c378060d1ceb_17 e = .missing ↔ gap check_c378060d1ceb_17 e :=
  gap_iff check_c378060d1ceb_17 e
example : tests check_c378060d1ceb_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十六条（节选）　主席团通过的关于议案处理意见的报告应当印发会议。
文件送达要求
-/
def check_c378060d1ceb_26 : Rule := ⟨"主席团通过的关于议案处理意见的报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_c378060d1ceb_26 (e : Evidence) :
    review check_c378060d1ceb_26 e = .missing ↔ gap check_c378060d1ceb_26 e :=
  gap_iff check_c378060d1ceb_26 e
example : tests check_c378060d1ceb_26 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十二条（节选）　对本省出席全国人民代表大会代表的罢免案，经省人民代表大会通过后，罢免的决议应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_c378060d1ceb_52 : Rule := ⟨"对本省出席全国人民代表大会代表的罢免案，经省人民代表大会通过后，罢免的决议", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_c378060d1ceb_52 (e : Evidence) :
    review check_c378060d1ceb_52 e = .missing ↔ gap check_c378060d1ceb_52 e :=
  gap_iff check_c378060d1ceb_52 e
example : tests check_c378060d1ceb_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第十一条（节选）　发布招聘公告，应当载明招聘的岗位、人数、报名条件、需要提交的材料等内容。
登记备案要求
-/
def check_27ae4f0e088d_11 : Rule := ⟨"发布招聘公告，", none, "", none, .register, "载明", "招聘的岗位、人数、报名条件、需要提交的材料等内容"⟩
theorem rule_27ae4f0e088d_11 (e : Evidence) :
    review check_27ae4f0e088d_11 e = .missing ↔ gap check_27ae4f0e088d_11 e :=
  gap_iff check_27ae4f0e088d_11 e
example : tests check_27ae4f0e088d_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第八条（节选）　公益林保护管理协议应当载明四至范围及附图、权益归属、保护措施、资金补偿、违约责任等内容。
登记备案要求
-/
def check_2aee70f4b30d_8 : Rule := ⟨"公益林保护管理协议", none, "", none, .register, "载明", "四至范围及附图、权益归属、保护措施、资金补偿、违约责任等内容"⟩
theorem rule_2aee70f4b30d_8 (e : Evidence) :
    review check_2aee70f4b30d_8 e = .missing ↔ gap check_2aee70f4b30d_8 e :=
  gap_iff check_2aee70f4b30d_8 e
example : tests check_2aee70f4b30d_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第二十一条（节选）　监事会（监事）负责对本社的财务进行内部审计，审计结果应当向社员（代表）大会报告。
报告报送要求
-/
def check_8f538e7242cf_21 : Rule := ⟨"监事会（监事）负责对本社的财务进行内部审计，审计结果", none, "向社员（代表）大会", none, .report, "报告", ""⟩
theorem rule_8f538e7242cf_21 (e : Evidence) :
    review check_8f538e7242cf_21 e = .missing ↔ gap check_8f538e7242cf_21 e :=
  gap_iff check_8f538e7242cf_21 e
example : tests check_8f538e7242cf_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第十六条（节选）　仲裁员名册应当向社会公布。
公示公开要求
-/
def check_ab03911eb670_16 : Rule := ⟨"仲裁员名册", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_ab03911eb670_16 (e : Evidence) :
    review check_ab03911eb670_16 e = .missing ↔ gap check_ab03911eb670_16 e :=
  gap_iff check_ab03911eb670_16 e
example : tests check_ab03911eb670_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十八条（节选）　捐赠建设的工程项目竣工后，受赠人应当将工程建设、资金使用、工程质量验收情况向捐赠人报告。
报告报送要求
-/
def check_2e8ccd247d08_18 : Rule := ⟨"捐赠建设的工程项目竣工后，受赠人", none, "将工程建设、资金使用、工程质量验收情况向捐赠人", none, .report, "报告", ""⟩
theorem rule_2e8ccd247d08_18 (e : Evidence) :
    review check_2e8ccd247d08_18 e = .missing ↔ gap check_2e8ccd247d08_18 e :=
  gap_iff check_2e8ccd247d08_18 e
example : tests check_2e8ccd247d08_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第十三条（节选）　在保护区内从事科学研究研究、教学实习和标本采集活动的单位和个人，应当将其活动成果（包括照片、录像、资料、论文、图表等）的副本交送保护区管理机构存档。
登记备案要求
-/
def check_c28bcea0a3d9_13 : Rule := ⟨"在保护区内从事科学研究研究、教学实习和标本采集活动的单位和个人，", none, "将其活动成果（包括照片、录像、资料、论文、图表等）的副本交送保护区管理机构", none, .register, "存档", ""⟩
theorem rule_c28bcea0a3d9_13 (e : Evidence) :
    review check_c28bcea0a3d9_13 e = .missing ↔ gap check_c28bcea0a3d9_13 e :=
  gap_iff check_c28bcea0a3d9_13 e
example : tests check_c28bcea0a3d9_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第十三条（节选）　申报省历史文化名城，还应当提交历史文化街区的清单和说明材料。
报告报送要求
-/
def check_40b7dda35bc5_13 : Rule := ⟨"申报省历史文化名城，还", none, "", none, .report, "提交", "历史文化街区的清单和说明材料"⟩
theorem rule_40b7dda35bc5_13 (e : Evidence) :
    review check_40b7dda35bc5_13 e = .missing ↔ gap check_40b7dda35bc5_13 e :=
  gap_iff check_40b7dda35bc5_13 e
example : tests check_40b7dda35bc5_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第三十八条（节选）　规划编制部门应当将专项规划、区域规划的总结评估报告通过战略和规划数字化应用平台报送同级发展改革主管部门备案；
登记备案要求
-/
def check_df5b44209454_38 : Rule := ⟨"规划编制部门", none, "将专项规划、区域规划的总结评估报告通过战略和规划数字化应用平台报送同级发展改革主管部门", none, .register, "备案", ""⟩
theorem rule_df5b44209454_38 (e : Evidence) :
    review check_df5b44209454_38 e = .missing ↔ gap check_df5b44209454_38 e :=
  gap_iff check_df5b44209454_38 e
example : tests check_df5b44209454_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二十五条（节选）　台湾事务主管部门和其他有关部门应当公布本部门投诉电话，
公示公开要求
-/
def check_68e78f9bb642_25 : Rule := ⟨"台湾事务主管部门和其他有关部门", none, "", none, .publish, "公布", "本部门投诉电话"⟩
theorem rule_68e78f9bb642_25 (e : Evidence) :
    review check_68e78f9bb642_25 e = .missing ↔ gap check_68e78f9bb642_25 e :=
  gap_iff check_68e78f9bb642_25 e
example : tests check_68e78f9bb642_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第四十一条（节选）　省、设区的市司法行政部门应当将司法鉴定机构和司法鉴定人变更、处罚等情况及时向同级人民法院通报。
通知告知要求
-/
def check_e4ea9ff0f7c0_41 : Rule := ⟨"省、设区的市司法行政部门", none, "将司法鉴定机构和司法鉴定人变更、处罚等情况及时向同级人民法院", none, .notify, "通报", ""⟩
theorem rule_e4ea9ff0f7c0_41 (e : Evidence) :
    review check_e4ea9ff0f7c0_41 e = .missing ↔ gap check_e4ea9ff0f7c0_41 e :=
  gap_iff check_e4ea9ff0f7c0_41 e
example : tests check_e4ea9ff0f7c0_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十七条（节选）　本省各级人民代表大会和县级以上人民代表大会常务委员会，人民政府、监察委员会、人民法院、人民检察院制定的规范性文件，应当按照规定报送备案。
登记备案要求
-/
def check_7dd7269b174e_37 : Rule := ⟨"本省各级人民代表大会和县级以上人民代表大会常务委员会，人民政府、监察委员会、人民法院、人民检察院制定的规范性文件，", none, "按照规定报送", none, .register, "备案", ""⟩
theorem rule_7dd7269b174e_37 (e : Evidence) :
    review check_7dd7269b174e_37 e = .missing ↔ gap check_7dd7269b174e_37 e :=
  gap_iff check_7dd7269b174e_37 e
example : tests check_7dd7269b174e_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第六条（节选）　县级以上人民政府对事关本行政区域内经济社会发展全局、涉及人民群众切身利益的重大决策，应当依法在出台前向本级人民代表大会常务委员会报告。
报告报送要求
-/
def check_3c66e5e410a9_6 : Rule := ⟨"县级以上人民政府对事关本行政区域内经济社会发展全局、涉及人民群众切身利益的重大决策，", some "依法", "在出台前向本级人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_3c66e5e410a9_6 (e : Evidence) :
    review check_3c66e5e410a9_6 e = .missing ↔ gap check_3c66e5e410a9_6 e :=
  gap_iff check_3c66e5e410a9_6 e
example : tests check_3c66e5e410a9_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第十六条（节选）　有关办理情况应当按照要求及时向常务委员会报告。
报告报送要求
-/
def check_3c66e5e410a9_16 : Rule := ⟨"有关办理情况", none, "按照要求及时向常务委员会", none, .report, "报告", ""⟩
theorem rule_3c66e5e410a9_16 (e : Evidence) :
    review check_3c66e5e410a9_16 e = .missing ↔ gap check_3c66e5e410a9_16 e :=
  gap_iff check_3c66e5e410a9_16 e
example : tests check_3c66e5e410a9_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第四十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_c36d7bfedabb_41 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c36d7bfedabb_41 (e : Evidence) :
    review check_c36d7bfedabb_41 e = .missing ↔ gap check_c36d7bfedabb_41 e :=
  gap_iff check_c36d7bfedabb_41 e
example : tests check_c36d7bfedabb_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三十八条（节选）　搬迁安置方案应当在搬迁前向社会公布，
公示公开要求
-/
def check_ae19cd47572f_38 : Rule := ⟨"搬迁安置方案", none, "在搬迁前", some "向社会", .publish, "公布", ""⟩
theorem rule_ae19cd47572f_38 (e : Evidence) :
    review check_ae19cd47572f_38 e = .missing ↔ gap check_ae19cd47572f_38 e :=
  gap_iff check_ae19cd47572f_38 e
example : tests check_ae19cd47572f_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第二十五条（节选）　铁路、公路、水上、航空的货运和邮政、快递等物流运营单位，电信、互联网、金融、住宿、长途客运、机动车买卖和租赁、散装汽油和瓶装燃气销售等业务经营者、服务提供者，应当对客户身份进行查验、登记，
登记备案要求
-/
def check_e6d1aa177d08_25 : Rule := ⟨"铁路、公路、水上、航空的货运和邮政、快递等物流运营单位，电信、互联网、金融、住宿、长途客运、机动车买卖和租赁、散装汽油和瓶装燃气销售等业务经营者、服务提供者，", none, "对客户身份进行查验、", none, .register, "登记", ""⟩
theorem rule_e6d1aa177d08_25 (e : Evidence) :
    review check_e6d1aa177d08_25 e = .missing ↔ gap check_e6d1aa177d08_25 e :=
  gap_iff check_e6d1aa177d08_25 e
example : tests check_e6d1aa177d08_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第十七条（节选）　正式候选人名单应当在选举日的五日前按得票多少为序张榜公布。
公示公开要求
-/
def check_0a37f9b61e1a_17 : Rule := ⟨"正式候选人名单", none, "在选举日的五日前按得票多少为序张榜", none, .publish, "公布", ""⟩
theorem rule_0a37f9b61e1a_17 (e : Evidence) :
    review check_0a37f9b61e1a_17 e = .missing ↔ gap check_0a37f9b61e1a_17 e :=
  gap_iff check_0a37f9b61e1a_17 e
example : tests check_0a37f9b61e1a_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十一条（节选）　计量认证合格证书应当载明编号、检验机构的名称和住所、检验服务项目及有效期限。
登记备案要求
-/
def check_07db8d648960_11 : Rule := ⟨"计量认证合格证书", none, "", none, .register, "载明", "编号、检验机构的名称和住所、检验服务项目及有效期限"⟩
theorem rule_07db8d648960_11 (e : Evidence) :
    review check_07db8d648960_11 e = .missing ↔ gap check_07db8d648960_11 e :=
  gap_iff check_07db8d648960_11 e
example : tests check_07db8d648960_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第十四条（节选）　业主委员会需要讨论、决定的事项应当于会议召开三日前在物业管理区域内公告，
公示公开要求
-/
def check_5c9164b4ade8_14 : Rule := ⟨"业主委员会需要讨论、决定的事项", none, "于会议召开三日前在物业管理区域内", none, .publish, "公告", ""⟩
theorem rule_5c9164b4ade8_14 (e : Evidence) :
    review check_5c9164b4ade8_14 e = .missing ↔ gap check_5c9164b4ade8_14 e :=
  gap_iff check_5c9164b4ade8_14 e
example : tests check_5c9164b4ade8_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第六条（节选）　特种设备的使用单位，应当依法向设区的市特种设备安全监督管理部门办理登记；
登记备案要求
-/
def check_1b573c856149_6 : Rule := ⟨"特种设备的使用单位，", some "依法", "向设区的市特种设备安全监督管理部门办理", none, .register, "登记", ""⟩
theorem rule_1b573c856149_6 (e : Evidence) :
    review check_1b573c856149_6 e = .missing ↔ gap check_1b573c856149_6 e :=
  gap_iff check_1b573c856149_6 e
example : tests check_1b573c856149_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第九条（节选）　投资主管部门出具的建设项目批准、核准文件应当载明绿色建筑等级要求。
登记备案要求
-/
def check_1084ab218d70_9 : Rule := ⟨"投资主管部门出具的建设项目批准、核准文件", none, "", none, .register, "载明", "绿色建筑等级要求"⟩
theorem rule_1084ab218d70_9 (e : Evidence) :
    review check_1084ab218d70_9 e = .missing ↔ gap check_1084ab218d70_9 e :=
  gap_iff check_1084ab218d70_9 e
example : tests check_1084ab218d70_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三十七条（节选）　省交通运输主管部门应当公布有关航道设施重置价格参考标准。
公示公开要求
-/
def check_ca370df2a79b_37 : Rule := ⟨"省交通运输主管部门", none, "", none, .publish, "公布", "有关航道设施重置价格参考标准"⟩
theorem rule_ca370df2a79b_37 (e : Evidence) :
    review check_ca370df2a79b_37 e = .missing ↔ gap check_ca370df2a79b_37 e :=
  gap_iff check_ca370df2a79b_37 e
example : tests check_ca370df2a79b_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第二十九条（节选）　设区的市交通运输主管部门应当公布出租车电话召车服务号码，
公示公开要求
-/
def check_d5b278273081_29 : Rule := ⟨"设区的市交通运输主管部门", none, "", none, .publish, "公布", "出租车电话召车服务号码"⟩
theorem rule_d5b278273081_29 (e : Evidence) :
    review check_d5b278273081_29 e = .missing ↔ gap check_d5b278273081_29 e :=
  gap_iff check_d5b278273081_29 e
example : tests check_d5b278273081_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十六条（节选）　部门预算草案应当提交本级人民代表大会审查。
报告报送要求
-/
def check_010f64d20836_16 : Rule := ⟨"部门预算草案", none, "", none, .report, "提交", "本级人民代表大会审查"⟩
theorem rule_010f64d20836_16 (e : Evidence) :
    review check_010f64d20836_16 e = .missing ↔ gap check_010f64d20836_16 e :=
  gap_iff check_010f64d20836_16 e
example : tests check_010f64d20836_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第九条（节选）　登记证应当载明食品小作坊、小餐饮店、小食杂店的名称、地址、生产经营者姓名、生产经营食品的种类以及是否从事网络食品经营等信息。
登记备案要求
-/
def check_e8f2963ffbec_9 : Rule := ⟨"登记证", none, "", none, .register, "载明", "食品小作坊、小餐饮店、小食杂店的名称、地址、生产经营者姓名、生产经营食品的种类以及是否从事网络食品经营等信息"⟩
theorem rule_e8f2963ffbec_9 (e : Evidence) :
    review check_e8f2963ffbec_9 e = .missing ↔ gap check_e8f2963ffbec_9 e :=
  gap_iff check_e8f2963ffbec_9 e
example : tests check_e8f2963ffbec_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
