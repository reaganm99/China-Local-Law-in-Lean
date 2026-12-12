import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十四条（节选）　在市人民代表大会闭会期间，市人大常委会认为市中级人民法院院长需要撤换的，应当报请省人民代表大会常务委员会批准；
报告报送要求
-/
def check_9fe493ce44e8_34 : Rule := ⟨"在市人民代表大会闭会期间，市人大常委会认为市中级人民法院院长需要撤换的，", none, "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_9fe493ce44e8_34 (e : Evidence) :
    review check_9fe493ce44e8_34 e = .missing ↔ gap check_9fe493ce44e8_34 e :=
  gap_iff check_9fe493ce44e8_34 e
example : tests check_9fe493ce44e8_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十条（节选）　市人民政府应当将研究处理情况向市人民代表大会常务委员会提出书面报告。
报告报送要求
-/
def check_d204bd00ac2f_30 : Rule := ⟨"市人民政府", none, "将研究处理情况向市人民代表大会常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_d204bd00ac2f_30 (e : Evidence) :
    review check_d204bd00ac2f_30 e = .missing ↔ gap check_d204bd00ac2f_30 e :=
  gap_iff check_d204bd00ac2f_30 e
example : tests check_d204bd00ac2f_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十三条（节选）　市人民代表大会常务委员会会议建议议题，应当向社会公开，
公示公开要求
-/
def check_d204bd00ac2f_73 : Rule := ⟨"市人民代表大会常务委员会会议建议议题，", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_d204bd00ac2f_73 (e : Evidence) :
    review check_d204bd00ac2f_73 e = .missing ↔ gap check_d204bd00ac2f_73 e :=
  gap_iff check_d204bd00ac2f_73 e
example : tests check_d204bd00ac2f_73 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十六条（节选）　市人民代表大会常务委员会进行立法调研、视察、执法检查和特定问题调查的十五日前，应当向社会公布，
公示公开要求
-/
def check_d204bd00ac2f_76 : Rule := ⟨"市人民代表大会常务委员会进行立法调研、视察、执法检查和特定问题调查的十五日前，", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_d204bd00ac2f_76 (e : Evidence) :
    review check_d204bd00ac2f_76 e = .missing ↔ gap check_d204bd00ac2f_76 e :=
  gap_iff check_d204bd00ac2f_76 e
example : tests check_d204bd00ac2f_76 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十六条（节选）　代表大会举行会议时，市人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况及本年度计划草案的报告、关于上一年度预算执行情况及本年度预算草案的报告，
报告报送要求
-/
def check_c1021ec9d121_36 : Rule := ⟨"代表大会举行会议时，市人民政府", none, "向会议提出关于上一年度国民经济和社会发展计划执行情况及本年度计划草案的报告、关于上一年度预算执行情况及本年度预算草案的", none, .report, "报告", ""⟩
theorem rule_c1021ec9d121_36 (e : Evidence) :
    review check_c1021ec9d121_36 e = .missing ↔ gap check_c1021ec9d121_36 e :=
  gap_iff check_c1021ec9d121_36 e
example : tests check_c1021ec9d121_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十二条（节选）　代表大会罢免由本市选举的省人民代表大会代表的决议，应当报省人民代表大会常务委员会备案。
登记备案要求
-/
def check_c1021ec9d121_52 : Rule := ⟨"代表大会罢免由本市选举的省人民代表大会代表的决议，", none, "报省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_c1021ec9d121_52 (e : Evidence) :
    review check_c1021ec9d121_52 e = .missing ↔ gap check_c1021ec9d121_52 e :=
  gap_iff check_c1021ec9d121_52 e
example : tests check_c1021ec9d121_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十七条（节选）　经大会主席团通过的议案审查委员会关于代表议案审查意见的报告，应当印发大会全体代表。
文件送达要求
-/
def check_d7a4c312e6e7_17 : Rule := ⟨"经大会主席团通过的议案审查委员会关于代表议案审查意见的报告，", none, "", none, .deliver, "印发", "大会全体代表"⟩
theorem rule_d7a4c312e6e7_17 (e : Evidence) :
    review check_d7a4c312e6e7_17 e = .missing ↔ gap check_d7a4c312e6e7_17 e :=
  gap_iff check_d7a4c312e6e7_17 e
example : tests check_d7a4c312e6e7_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第四十四条（节选）　市人民代表大会常务委员会办理的代表建议、批评和意见的报告，应当印发市人民代表大会下次会议。
文件送达要求
-/
def check_d7a4c312e6e7_44 : Rule := ⟨"市人民代表大会常务委员会办理的代表建议、批评和意见的报告，", none, "", none, .deliver, "印发", "市人民代表大会下次会议"⟩
theorem rule_d7a4c312e6e7_44 (e : Evidence) :
    review check_d7a4c312e6e7_44 e = .missing ↔ gap check_d7a4c312e6e7_44 e :=
  gap_iff check_d7a4c312e6e7_44 e
example : tests check_d7a4c312e6e7_44 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第五十六条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_96651660d287_56 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_96651660d287_56 (e : Evidence) :
    review check_96651660d287_56 e = .missing ↔ gap check_96651660d287_56 e :=
  gap_iff check_96651660d287_56 e
example : tests check_96651660d287_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第十条（节选）　市、县（区）人民政府应当向本级人民代表大会及其常务委员会报告年度环境空气质量和重点工作任务完成的情况。
报告报送要求
-/
def check_6937638dab03_10 : Rule := ⟨"市、县（区）人民政府", none, "向本级人民代表大会及其常务委员会", none, .report, "报告", "年度环境空气质量和重点工作任务完成的情况"⟩
theorem rule_6937638dab03_10 (e : Evidence) :
    review check_6937638dab03_10 e = .missing ↔ gap check_6937638dab03_10 e :=
  gap_iff check_6937638dab03_10 e
example : tests check_6937638dab03_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第二十三条（节选）　市、流域内县人民政府应当向本级人民代表大会及其常务委员会报告大清河流域年度生态修复与保护情况。
报告报送要求
-/
def check_347b81e41c5a_23 : Rule := ⟨"市、流域内县人民政府", none, "向本级人民代表大会及其常务委员会", none, .report, "报告", "大清河流域年度生态修复与保护情况"⟩
theorem rule_347b81e41c5a_23 (e : Evidence) :
    review check_347b81e41c5a_23 e = .missing ↔ gap check_347b81e41c5a_23 e :=
  gap_iff check_347b81e41c5a_23 e
example : tests check_347b81e41c5a_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第二十条（节选）　建筑施工企业与作业人员订立的劳动合同，其中应当载明有关保障作业人员劳动安全的事项。
登记备案要求
-/
def check_163982b22200_20 : Rule := ⟨"建筑施工企业与作业人员订立的劳动合同，其中", none, "", none, .register, "载明", "有关保障作业人员劳动安全的事项"⟩
theorem rule_163982b22200_20 (e : Evidence) :
    review check_163982b22200_20 e = .missing ↔ gap check_163982b22200_20 e :=
  gap_iff check_163982b22200_20 e
example : tests check_163982b22200_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第十八条（节选）　经施工图审查机构审查合格的建筑工程项目，施工图审查机构应当将施工图设计文件等相关资料报送建筑节能管理机构备案。
登记备案要求
-/
def check_f8c9cf8043e2_18 : Rule := ⟨"经施工图审查机构审查合格的建筑工程项目，施工图审查机构", none, "将施工图设计文件等相关资料报送建筑节能管理机构", none, .register, "备案", ""⟩
theorem rule_f8c9cf8043e2_18 (e : Evidence) :
    review check_f8c9cf8043e2_18 e = .missing ↔ gap check_f8c9cf8043e2_18 e :=
  gap_iff check_f8c9cf8043e2_18 e
example : tests check_f8c9cf8043e2_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第二十八条（节选）　景区应当公布景区主管部门核定的最大承载量，
公示公开要求
-/
def check_6749ea80942f_28 : Rule := ⟨"景区", none, "", none, .publish, "公布", "景区主管部门核定的最大承载量"⟩
theorem rule_6749ea80942f_28 (e : Evidence) :
    review check_6749ea80942f_28 e = .missing ↔ gap check_6749ea80942f_28 e :=
  gap_iff check_6749ea80942f_28 e
example : tests check_6749ea80942f_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第九条（节选）　水土保持规划实施情况应当向同级人民政府报告。
报告报送要求
-/
def check_361576ddd06d_9 : Rule := ⟨"水土保持规划实施情况", none, "向同级人民政府", none, .report, "报告", ""⟩
theorem rule_361576ddd06d_9 (e : Evidence) :
    review check_361576ddd06d_9 e = .missing ↔ gap check_361576ddd06d_9 e :=
  gap_iff check_361576ddd06d_9 e
example : tests check_361576ddd06d_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第十四条（节选）　召开业主大会会议，应当于会议召开十五日前将有关事项公告，
公示公开要求
-/
def check_e3545483c009_14 : Rule := ⟨"召开业主大会会议，", none, "于会议召开十五日前将有关事项", none, .publish, "公告", ""⟩
theorem rule_e3545483c009_14 (e : Evidence) :
    review check_e3545483c009_14 e = .missing ↔ gap check_e3545483c009_14 e :=
  gap_iff check_e3545483c009_14 e
example : tests check_e3545483c009_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第十八条（节选）　业主委员会名单应当在物业管理区域内公告。
公示公开要求
-/
def check_e3545483c009_18 : Rule := ⟨"业主委员会名单", none, "在物业管理区域内", none, .publish, "公告", ""⟩
theorem rule_e3545483c009_18 (e : Evidence) :
    review check_e3545483c009_18 e = .missing ↔ gap check_e3545483c009_18 e :=
  gap_iff check_e3545483c009_18 e
example : tests check_e3545483c009_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第十条（节选）　互联网租赁电动自行车，应当按照规定申办登记。
登记备案要求
-/
def check_e5991f501558_10 : Rule := ⟨"互联网租赁电动自行车，", none, "按照规定申办", none, .register, "登记", ""⟩
theorem rule_e5991f501558_10 (e : Evidence) :
    review check_e5991f501558_10 e = .missing ↔ gap check_e5991f501558_10 e :=
  gap_iff check_e5991f501558_10 e
example : tests check_e5991f501558_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
