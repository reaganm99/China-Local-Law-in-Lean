import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第十七条（节选）　市场监督管理部门应当将依法取得人参检验、检测资质资格的机构目录向社会公告。
公示公开要求
-/
def check_85df2b7f3237_17 : Rule := ⟨"市场监督管理部门", none, "将依法取得人参检验、检测资质资格的机构目录", some "向社会", .publish, "公告", ""⟩
theorem rule_85df2b7f3237_17 (e : Evidence) :
    review check_85df2b7f3237_17 e = .missing ↔ gap check_85df2b7f3237_17 e :=
  gap_iff check_85df2b7f3237_17 e
example : tests check_85df2b7f3237_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十四条（节选）　常务委员会举行会议时，常务委员会办公室应当通知新闻单位进行宣传报道。
通知告知要求
-/
def check_f389d2a4726d_14 : Rule := ⟨"常务委员会举行会议时，常务委员会办公室", none, "", none, .notify, "通知", "新闻单位进行宣传报道"⟩
theorem rule_f389d2a4726d_14 (e : Evidence) :
    review check_f389d2a4726d_14 e = .missing ↔ gap check_f389d2a4726d_14 e :=
  gap_iff check_f389d2a4726d_14 e
example : tests check_f389d2a4726d_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二十六条（节选）　调查委员会应当向常务委员会提出调查报告。
报告报送要求
-/
def check_f389d2a4726d_26 : Rule := ⟨"调查委员会", none, "向常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_f389d2a4726d_26 (e : Evidence) :
    review check_f389d2a4726d_26 e = .missing ↔ gap check_f389d2a4726d_26 e :=
  gap_iff check_f389d2a4726d_26 e
example : tests check_f389d2a4726d_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二十九条（节选）　有关机关应当自交办之日起三个月内将研究处理情况向常务委员会提出书面报告。
报告报送要求
-/
def check_f389d2a4726d_29 : Rule := ⟨"有关机关", none, "自交办之日起三个月内将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_f389d2a4726d_29 (e : Evidence) :
    review check_f389d2a4726d_29 e = .missing ↔ gap check_f389d2a4726d_29 e :=
  gap_iff check_f389d2a4726d_29 e
example : tests check_f389d2a4726d_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三十一条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当自交办之日起三个月内向常务委员会提交研究处理情况报告。
报告报送要求
-/
def check_f389d2a4726d_31 : Rule := ⟨"专题询问中提出的意见交由有关机关研究处理，有关机关", none, "自交办之日起三个月内向常务委员会提交研究处理情况", none, .report, "报告", ""⟩
theorem rule_f389d2a4726d_31 (e : Evidence) :
    review check_f389d2a4726d_31 e = .missing ↔ gap check_f389d2a4726d_31 e :=
  gap_iff check_f389d2a4726d_31 e
example : tests check_f389d2a4726d_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十七条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_cad2e06e1f75_17 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_cad2e06e1f75_17 (e : Evidence) :
    review check_cad2e06e1f75_17 e = .missing ↔ gap check_cad2e06e1f75_17 e :=
  gap_iff check_cad2e06e1f75_17 e
example : tests check_cad2e06e1f75_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第二十五条（节选）　犬只留检场所接收走失犬只，应当通知养犬人在七个工作日内领回。
通知告知要求
-/
def check_d1a1f976935f_25 : Rule := ⟨"犬只留检场所接收走失犬只，", none, "", none, .notify, "通知", "养犬人在七个工作日内领回"⟩
theorem rule_d1a1f976935f_25 (e : Evidence) :
    review check_d1a1f976935f_25 e = .missing ↔ gap check_d1a1f976935f_25 e :=
  gap_iff check_d1a1f976935f_25 e
example : tests check_d1a1f976935f_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第十五条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_1eeca84e8c15_15 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_1eeca84e8c15_15 (e : Evidence) :
    review check_1eeca84e8c15_15 e = .missing ↔ gap check_1eeca84e8c15_15 e :=
  gap_iff check_1eeca84e8c15_15 e
example : tests check_1eeca84e8c15_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_1eeca84e8c15_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1eeca84e8c15_38 (e : Evidence) :
    review check_1eeca84e8c15_38 e = .missing ↔ gap check_1eeca84e8c15_38 e :=
  gap_iff check_1eeca84e8c15_38 e
example : tests check_1eeca84e8c15_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_1eeca84e8c15_50 : Rule := ⟨"市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_1eeca84e8c15_50 (e : Evidence) :
    review check_1eeca84e8c15_50 e = .missing ↔ gap check_1eeca84e8c15_50 e :=
  gap_iff check_1eeca84e8c15_50 e
example : tests check_1eeca84e8c15_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
