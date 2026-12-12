import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十三条（节选）　森林、林木的种类、等级等内容应当在不动产登记簿上予以记载。
登记备案要求
-/
def check_7def60b050f4_23 : Rule := ⟨"森林、林木的种类、等级等内容", none, "在不动产登记簿上", some "予以", .register, "记载", ""⟩
theorem rule_7def60b050f4_23 (e : Evidence) :
    review check_7def60b050f4_23 e = .missing ↔ gap check_7def60b050f4_23 e :=
  gap_iff check_7def60b050f4_23 e
example : tests check_7def60b050f4_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十条（节选）　因跨境融资等情形，抵押人依法将其在本市的不动产抵押给境外债权人的，当事人应当向不动产登记机构共同申请办理抵押登记。
登记备案要求
-/
def check_7def60b050f4_30 : Rule := ⟨"因跨境融资等情形，抵押人依法将其在本市的不动产抵押给境外债权人的，当事人", none, "向不动产登记机构共同申请办理抵押", none, .register, "登记", ""⟩
theorem rule_7def60b050f4_30 (e : Evidence) :
    review check_7def60b050f4_30 e = .missing ↔ gap check_7def60b050f4_30 e :=
  gap_iff check_7def60b050f4_30 e
example : tests check_7def60b050f4_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第十一条（节选）　主席团关于代表议案的处理决定以及议案审查委员会关于代表议案处理意见的报告，应当印发代表大会会议。
文件送达要求
-/
def check_9fcdfb0695fa_11 : Rule := ⟨"主席团关于代表议案的处理决定以及议案审查委员会关于代表议案处理意见的报告，", none, "", none, .deliver, "印发", "代表大会会议"⟩
theorem rule_9fcdfb0695fa_11 (e : Evidence) :
    review check_9fcdfb0695fa_11 e = .missing ↔ gap check_9fcdfb0695fa_11 e :=
  gap_iff check_9fcdfb0695fa_11 e
example : tests check_9fcdfb0695fa_11 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第二十一条（节选）　常务委员会关于代表议案的决议、决定和市人民政府、市中级人民法院、市人民检察院的实施方案及其实施、完成情况的报告，应当印发市人民代表大会会议。
文件送达要求
-/
def check_9fcdfb0695fa_21 : Rule := ⟨"常务委员会关于代表议案的决议、决定和市人民政府、市中级人民法院、市人民检察院的实施方案及其实施、完成情况的报告，", none, "", none, .deliver, "印发", "市人民代表大会会议"⟩
theorem rule_9fcdfb0695fa_21 (e : Evidence) :
    review check_9fcdfb0695fa_21 e = .missing ↔ gap check_9fcdfb0695fa_21 e :=
  gap_iff check_9fcdfb0695fa_21 e
example : tests check_9fcdfb0695fa_21 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十一条（节选）　政府采购和招标投标等公共资源交易活动，应当公开透明、公平公正，
公示公开要求
-/
def check_0b518ae15e59_21 : Rule := ⟨"政府采购和招标投标等公共资源交易活动，", none, "", none, .publish, "公开", "透明、公平公正"⟩
theorem rule_0b518ae15e59_21 (e : Evidence) :
    review check_0b518ae15e59_21 e = .missing ↔ gap check_0b518ae15e59_21 e :=
  gap_iff check_0b518ae15e59_21 e
example : tests check_0b518ae15e59_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文节选
第六条（节选）　保护名录应当载明传统风貌建筑的名称、区位、建成时间、建筑层数、建筑面积、本体范围、保存现状、历史价值等内容。
登记备案要求
-/
def check_c6754fa86e76_6 : Rule := ⟨"保护名录", none, "", none, .register, "载明", "传统风貌建筑的名称、区位、建成时间、建筑层数、建筑面积、本体范围、保存现状、历史价值等内容"⟩
theorem rule_c6754fa86e76_6 (e : Evidence) :
    review check_c6754fa86e76_6 e = .missing ↔ gap check_c6754fa86e76_6 e :=
  gap_iff check_c6754fa86e76_6 e
example : tests check_c6754fa86e76_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第二十八条（节选）　重大行政决策出台前，市、区人民政府党组应当按照规定向同级党委请示报告。
报告报送要求
-/
def check_d6ee9170b8fc_28 : Rule := ⟨"重大行政决策出台前，市、区人民政府党组", none, "按照规定向同级党委请示", none, .report, "报告", ""⟩
theorem rule_d6ee9170b8fc_28 (e : Evidence) :
    review check_d6ee9170b8fc_28 e = .missing ↔ gap check_d6ee9170b8fc_28 e :=
  gap_iff check_d6ee9170b8fc_28 e
example : tests check_d6ee9170b8fc_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第二十条（节选）　使用非财政资金建设的全市性公共信息基础设施建设工程，项目单位应当自工程竣工验收后三个月内将工程信息报市信息化主管部门备案。
登记备案要求
-/
def check_ee33a9bef93f_20 : Rule := ⟨"使用非财政资金建设的全市性公共信息基础设施建设工程，项目单位", none, "自工程竣工验收后三个月内将工程信息报市信息化主管部门", none, .register, "备案", ""⟩
theorem rule_ee33a9bef93f_20 (e : Evidence) :
    review check_ee33a9bef93f_20 e = .missing ↔ gap check_ee33a9bef93f_20 e :=
  gap_iff check_ee33a9bef93f_20 e
example : tests check_ee33a9bef93f_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十八条（节选）　评估结果应当向社会公开，
公示公开要求
-/
def check_9082bdd79955_68 : Rule := ⟨"评估结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_9082bdd79955_68 (e : Evidence) :
    review check_9082bdd79955_68 e = .missing ↔ gap check_9082bdd79955_68 e :=
  gap_iff check_9082bdd79955_68 e
example : tests check_9082bdd79955_68 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第十八条（节选）　三方协商会议办公室发现调停申请不属于本会受理范围的，应当告知申请人向有受理权的三方协商会议办公室提出，
通知告知要求
-/
def check_a711f98c7327_18 : Rule := ⟨"三方协商会议办公室发现调停申请不属于本会受理范围的，", none, "", none, .notify, "告知", "申请人向有受理权的三方协商会议办公室提出"⟩
theorem rule_a711f98c7327_18 (e : Evidence) :
    review check_a711f98c7327_18 e = .missing ↔ gap check_a711f98c7327_18 e :=
  gap_iff check_a711f98c7327_18 e
example : tests check_a711f98c7327_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十二条（节选）　餐饮服务经营者在提供自助餐服务中，应当主动告知消费规则，
通知告知要求
-/
def check_dda2d2695802_12 : Rule := ⟨"餐饮服务经营者在提供自助餐服务中，", some "主动", "", none, .notify, "告知", "消费规则"⟩
theorem rule_dda2d2695802_12 (e : Evidence) :
    review check_dda2d2695802_12 e = .missing ↔ gap check_dda2d2695802_12 e :=
  gap_iff check_dda2d2695802_12 e
example : tests check_dda2d2695802_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_c864b564e634_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c864b564e634_42 (e : Evidence) :
    review check_c864b564e634_42 e = .missing ↔ gap check_c864b564e634_42 e :=
  gap_iff check_c864b564e634_42 e
example : tests check_c864b564e634_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第七十四条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_c864b564e634_74 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c864b564e634_74 (e : Evidence) :
    review check_c864b564e634_74 e = .missing ↔ gap check_c864b564e634_74 e :=
  gap_iff check_c864b564e634_74 e
example : tests check_c864b564e634_74 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第四十五条（节选）　水量调度方案及其年度调度计划应当报流溪河流域管理机构备案。
登记备案要求
-/
def check_d74ff28c1361_45 : Rule := ⟨"水量调度方案及其年度调度计划", none, "报流溪河流域管理机构", none, .register, "备案", ""⟩
theorem rule_d74ff28c1361_45 (e : Evidence) :
    review check_d74ff28c1361_45 e = .missing ↔ gap check_d74ff28c1361_45 e :=
  gap_iff check_d74ff28c1361_45 e
example : tests check_d74ff28c1361_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第八条（节选）　燃气管理部门和相关行政管理部门应当按照职责及时受理、依法处理、及时反馈。
通知告知要求
-/
def check_bec106dd19b2_8 : Rule := ⟨"燃气管理部门和相关行政管理部门", none, "按照职责及时受理、依法处理、", some "及时", .notify, "反馈", ""⟩
theorem rule_bec106dd19b2_8 (e : Evidence) :
    review check_bec106dd19b2_8 e = .missing ↔ gap check_bec106dd19b2_8 e :=
  gap_iff check_bec106dd19b2_8 e
example : tests check_bec106dd19b2_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第十六条（节选）　市、区林业行政主管部门应当对生态公益林进行登记，
登记备案要求
-/
def check_94541b94951b_16 : Rule := ⟨"市、区林业行政主管部门", none, "对生态公益林", some "进行", .register, "登记", ""⟩
theorem rule_94541b94951b_16 (e : Evidence) :
    review check_94541b94951b_16 e = .missing ↔ gap check_94541b94951b_16 e :=
  gap_iff check_94541b94951b_16 e
example : tests check_94541b94951b_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第五十二条（节选）　社会监督员发现问题的，应当向城市管理行政主管部门报告，
报告报送要求
-/
def check_b0306e9adc9d_52 : Rule := ⟨"社会监督员发现问题的，", none, "向城市管理行政主管部门", none, .report, "报告", ""⟩
theorem rule_b0306e9adc9d_52 (e : Evidence) :
    review check_b0306e9adc9d_52 e = .missing ↔ gap check_b0306e9adc9d_52 e :=
  gap_iff check_b0306e9adc9d_52 e
example : tests check_b0306e9adc9d_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第四条（节选）　年度计划应当向社会公开。
公示公开要求
-/
def check_7daeeaac5c0a_4 : Rule := ⟨"年度计划", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_7daeeaac5c0a_4 (e : Evidence) :
    review check_7daeeaac5c0a_4 e = .missing ↔ gap check_7daeeaac5c0a_4 e :=
  gap_iff check_7daeeaac5c0a_4 e
example : tests check_7daeeaac5c0a_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
