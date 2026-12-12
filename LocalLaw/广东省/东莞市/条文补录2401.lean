import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第十三条（节选）　提出年度立法计划项目建议的，应当报送立法建议项目书，
报告报送要求
-/
def check_77da23ff9927_13 : Rule := ⟨"提出年度立法计划项目建议的，", none, "", none, .report, "报送", "立法建议项目书"⟩
theorem rule_77da23ff9927_13 (e : Evidence) :
    review check_77da23ff9927_13 e = .missing ↔ gap check_77da23ff9927_13 e :=
  gap_iff check_77da23ff9927_13 e
example : tests check_77da23ff9927_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第五十四条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_77da23ff9927_54 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_77da23ff9927_54 (e : Evidence) :
    review check_77da23ff9927_54 e = .missing ↔ gap check_77da23ff9927_54 e :=
  gap_iff check_77da23ff9927_54 e
example : tests check_77da23ff9927_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第五十五条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_77da23ff9927_55 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_77da23ff9927_55 (e : Evidence) :
    review check_77da23ff9927_55 e = .missing ↔ gap check_77da23ff9927_55 e :=
  gap_iff check_77da23ff9927_55 e
example : tests check_77da23ff9927_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第六十二条（节选）　经市人民代表大会及其常务委员会通过的地方性法规，应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_77da23ff9927_62 : Rule := ⟨"经市人民代表大会及其常务委员会通过的地方性法规，", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_77da23ff9927_62 (e : Evidence) :
    review check_77da23ff9927_62 e = .missing ↔ gap check_77da23ff9927_62 e :=
  gap_iff check_77da23ff9927_62 e
example : tests check_77da23ff9927_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七十五条（节选）　修改、废止有关的地方性法规的建议，应当向主任会议报告。
报告报送要求
-/
def check_77da23ff9927_75 : Rule := ⟨"修改、废止有关的地方性法规的建议，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_77da23ff9927_75 (e : Evidence) :
    review check_77da23ff9927_75 e = .missing ↔ gap check_77da23ff9927_75 e :=
  gap_iff check_77da23ff9927_75 e
example : tests check_77da23ff9927_75 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第二十五条（节选）　对正在进行的违法建设，城市管理综合执法部门应当通知供电、供水企业进行检查。
通知告知要求
-/
def check_ddb2befdfc25_25 : Rule := ⟨"对正在进行的违法建设，城市管理综合执法部门", none, "", none, .notify, "通知", "供电、供水企业进行检查"⟩
theorem rule_ddb2befdfc25_25 (e : Evidence) :
    review check_ddb2befdfc25_25 e = .missing ↔ gap check_ddb2befdfc25_25 e :=
  gap_iff check_ddb2befdfc25_25 e
example : tests check_ddb2befdfc25_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第二十条（节选）　综合利用运营单位应当对现场处理建筑垃圾的数量、类型、产出及产品流向进行登记。
登记备案要求
-/
def check_cc5fd54fd3b5_20 : Rule := ⟨"综合利用运营单位", none, "对现场处理建筑垃圾的数量、类型、产出及产品流向", some "进行", .register, "登记", ""⟩
theorem rule_cc5fd54fd3b5_20 (e : Evidence) :
    review check_cc5fd54fd3b5_20 e = .missing ↔ gap check_cc5fd54fd3b5_20 e :=
  gap_iff check_cc5fd54fd3b5_20 e
example : tests check_cc5fd54fd3b5_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第二十条（节选）　大型户外广告设施空置期间连续超过十日的，设置人应当发布公益广告。
公示公开要求
-/
def check_4e484efeb2e1_20 : Rule := ⟨"大型户外广告设施空置期间连续超过十日的，设置人", none, "", none, .publish, "发布", "公益广告"⟩
theorem rule_4e484efeb2e1_20 (e : Evidence) :
    review check_4e484efeb2e1_20 e = .missing ↔ gap check_4e484efeb2e1_20 e :=
  gap_iff check_4e484efeb2e1_20 e
example : tests check_4e484efeb2e1_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第十二条（节选）　市级非物质文化遗产代表性项目名录应当报省文化主管部门备案。
登记备案要求
-/
def check_3dc571c50201_12 : Rule := ⟨"市级非物质文化遗产代表性项目名录", none, "报省文化主管部门", none, .register, "备案", ""⟩
theorem rule_3dc571c50201_12 (e : Evidence) :
    review check_3dc571c50201_12 e = .missing ↔ gap check_3dc571c50201_12 e :=
  gap_iff check_3dc571c50201_12 e
example : tests check_3dc571c50201_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
