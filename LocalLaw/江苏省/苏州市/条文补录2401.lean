import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第十四条（节选）　主席团通过的代表议案处理意见的报告，应当印发全体代表。
文件送达要求
-/
def check_7041f0cb600a_14 : Rule := ⟨"主席团通过的代表议案处理意见的报告，", none, "", none, .deliver, "印发", "全体代表"⟩
theorem rule_7041f0cb600a_14 (e : Evidence) :
    review check_7041f0cb600a_14 e = .missing ↔ gap check_7041f0cb600a_14 e :=
  gap_iff check_7041f0cb600a_14 e
example : tests check_7041f0cb600a_14 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第十三条（节选）　有关部门应当发布重点领域应用场景项目清单。
公示公开要求
-/
def check_2395f509a9ed_13 : Rule := ⟨"有关部门", none, "", none, .publish, "发布", "重点领域应用场景项目清单"⟩
theorem rule_2395f509a9ed_13 (e : Evidence) :
    review check_2395f509a9ed_13 e = .missing ↔ gap check_2395f509a9ed_13 e :=
  gap_iff check_2395f509a9ed_13 e
example : tests check_2395f509a9ed_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三十条（节选）　经批准设置的低空公共航路应当向社会公布。
公示公开要求
-/
def check_5960372a926a_30 : Rule := ⟨"经批准设置的低空公共航路", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_5960372a926a_30 (e : Evidence) :
    review check_5960372a926a_30 e = .missing ↔ gap check_5960372a926a_30 e :=
  gap_iff check_5960372a926a_30 e
example : tests check_5960372a926a_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第十八条（节选）　房地产经纪机构应当告知出租人、承租人按照规定办理住房租赁备案。
通知告知要求
-/
def check_04ff206d1311_18 : Rule := ⟨"房地产经纪机构", none, "", none, .notify, "告知", "出租人、承租人按照规定办理住房租赁备案"⟩
theorem rule_04ff206d1311_18 (e : Evidence) :
    review check_04ff206d1311_18 e = .missing ↔ gap check_04ff206d1311_18 e :=
  gap_iff check_04ff206d1311_18 e
example : tests check_04ff206d1311_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十七条（节选）　法制工作委员会应当通过《苏州日报》、苏州人大网等媒体发布公告，
公示公开要求
-/
def check_7b2fa61a8f39_17 : Rule := ⟨"法制工作委员会", none, "通过《苏州日报》、苏州人大网等媒体发布", none, .publish, "公告", ""⟩
theorem rule_7b2fa61a8f39_17 (e : Evidence) :
    review check_7b2fa61a8f39_17 e = .missing ↔ gap check_7b2fa61a8f39_17 e :=
  gap_iff check_7b2fa61a8f39_17 e
example : tests check_7b2fa61a8f39_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第六十条（节选）　延长授权期限应当向省人民代表大会常务委员会报告。
报告报送要求
-/
def check_7b2fa61a8f39_60 : Rule := ⟨"延长授权期限", none, "向省人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_7b2fa61a8f39_60 (e : Evidence) :
    review check_7b2fa61a8f39_60 e = .missing ↔ gap check_7b2fa61a8f39_60 e :=
  gap_iff check_7b2fa61a8f39_60 e
example : tests check_7b2fa61a8f39_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第十六条（节选）　行政复议机构应当公开联系方式，
公示公开要求
-/
def check_e1b40d7d1d8a_16 : Rule := ⟨"行政复议机构", none, "", none, .publish, "公开", "联系方式"⟩
theorem rule_e1b40d7d1d8a_16 (e : Evidence) :
    review check_e1b40d7d1d8a_16 e = .missing ↔ gap check_e1b40d7d1d8a_16 e :=
  gap_iff check_e1b40d7d1d8a_16 e
example : tests check_e1b40d7d1d8a_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第四十一条（节选）　对查处的典型案例，应当依法向社会公布。
公示公开要求
-/
def check_d1d6580b7926_41 : Rule := ⟨"对查处的典型案例，", some "依法", "向社会", none, .publish, "公布", ""⟩
theorem rule_d1d6580b7926_41 (e : Evidence) :
    review check_d1d6580b7926_41 e = .missing ↔ gap check_d1d6580b7926_41 e :=
  gap_iff check_d1d6580b7926_41 e
example : tests check_d1d6580b7926_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第十六条（节选）　设立博物馆以及具有博物馆性质的纪念馆、陈列馆等文物收藏单位（以下简称文物收藏单位），应当依法报省文物行政主管部门备案。
登记备案要求
-/
def check_2e2051e25932_16 : Rule := ⟨"设立博物馆以及具有博物馆性质的纪念馆、陈列馆等文物收藏单位（以下简称文物收藏单位），", some "依法", "报省文物行政主管部门", none, .register, "备案", ""⟩
theorem rule_2e2051e25932_16 (e : Evidence) :
    review check_2e2051e25932_16 e = .missing ↔ gap check_2e2051e25932_16 e :=
  gap_iff check_2e2051e25932_16 e
example : tests check_2e2051e25932_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第十五条（节选）　专门档案馆、部门档案馆档案的进馆单位名称、范围和年限，应当向同级档案行政管理部门备案。
登记备案要求
-/
def check_3bcc3d766935_15 : Rule := ⟨"专门档案馆、部门档案馆档案的进馆单位名称、范围和年限，", none, "向同级档案行政管理部门", none, .register, "备案", ""⟩
theorem rule_3bcc3d766935_15 (e : Evidence) :
    review check_3bcc3d766935_15 e = .missing ↔ gap check_3bcc3d766935_15 e :=
  gap_iff check_3bcc3d766935_15 e
example : tests check_3bcc3d766935_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第十条（节选）　总河长、河长名单应当向社会公布。
公示公开要求
-/
def check_11feb2690c8f_10 : Rule := ⟨"总河长、河长名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_11feb2690c8f_10 (e : Evidence) :
    review check_11feb2690c8f_10 e = .missing ↔ gap check_11feb2690c8f_10 e :=
  gap_iff check_11feb2690c8f_10 e
example : tests check_11feb2690c8f_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三十三条（节选）　遇有紧急情况，需要在其他水域停泊的，应当向海事管理机构报告。
报告报送要求
-/
def check_11feb2690c8f_33 : Rule := ⟨"遇有紧急情况，需要在其他水域停泊的，", none, "向海事管理机构", none, .report, "报告", ""⟩
theorem rule_11feb2690c8f_33 (e : Evidence) :
    review check_11feb2690c8f_33 e = .missing ↔ gap check_11feb2690c8f_33 e :=
  gap_iff check_11feb2690c8f_33 e
example : tests check_11feb2690c8f_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第十七条（节选）　湿地保护标志应当注明湿地名称、保护级别、保护范围等内容，
登记备案要求
-/
def check_e1a12cb1528a_17 : Rule := ⟨"湿地保护标志", none, "", none, .register, "注明", "湿地名称、保护级别、保护范围等内容"⟩
theorem rule_e1a12cb1528a_17 (e : Evidence) :
    review check_e1a12cb1528a_17 e = .missing ↔ gap check_e1a12cb1528a_17 e :=
  gap_iff check_e1a12cb1528a_17 e
example : tests check_e1a12cb1528a_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
