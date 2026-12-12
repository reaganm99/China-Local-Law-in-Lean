import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第十一条（节选）　首次业主大会召开后，业主大会筹备组应当将筹备经费的使用情况向全体业主公布，
公示公开要求
-/
def check_9df7081475d8_11 : Rule := ⟨"首次业主大会召开后，业主大会筹备组", none, "将筹备经费的使用情况", some "向全体业主", .publish, "公布", ""⟩
theorem rule_9df7081475d8_11 (e : Evidence) :
    review check_9df7081475d8_11 e = .missing ↔ gap check_9df7081475d8_11 e :=
  gap_iff check_9df7081475d8_11 e
example : tests check_9df7081475d8_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第四十七条（节选）　法制委员会、有关专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_293e5007a7be_47 : Rule := ⟨"法制委员会、有关专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_293e5007a7be_47 (e : Evidence) :
    review check_293e5007a7be_47 e = .missing ↔ gap check_293e5007a7be_47 e :=
  gap_iff check_293e5007a7be_47 e
example : tests check_293e5007a7be_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第四十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_293e5007a7be_48 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_293e5007a7be_48 (e : Evidence) :
    review check_293e5007a7be_48 e = .missing ↔ gap check_293e5007a7be_48 e :=
  gap_iff check_293e5007a7be_48 e
example : tests check_293e5007a7be_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七十三条（节选）　地方性法规施行满二年的，法规规定的市有关主管部门应当向常务委员会书面报告法规的实施情况。
报告报送要求
-/
def check_293e5007a7be_73 : Rule := ⟨"地方性法规施行满二年的，法规规定的市有关主管部门", none, "向常务委员会", some "书面", .report, "报告", "法规的实施情况"⟩
theorem rule_293e5007a7be_73 (e : Evidence) :
    review check_293e5007a7be_73 e = .missing ↔ gap check_293e5007a7be_73 e :=
  gap_iff check_293e5007a7be_73 e
example : tests check_293e5007a7be_73 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第九条（节选）　市、县绿化行政主管部门应当对城市绿线范围内的绿地进行登记，
登记备案要求
-/
def check_bd5ad874cf01_9 : Rule := ⟨"市、县绿化行政主管部门", none, "对城市绿线范围内的绿地", some "进行", .register, "登记", ""⟩
theorem rule_bd5ad874cf01_9 (e : Evidence) :
    review check_bd5ad874cf01_9 e = .missing ↔ gap check_bd5ad874cf01_9 e :=
  gap_iff check_bd5ad874cf01_9 e
example : tests check_bd5ad874cf01_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第九条（节选）　户外广告设施设置规划和店招标牌设置方案应当向社会公布，
公示公开要求
-/
def check_7efeecd3398a_9 : Rule := ⟨"户外广告设施设置规划和店招标牌设置方案", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_7efeecd3398a_9 (e : Evidence) :
    review check_7efeecd3398a_9 e = .missing ↔ gap check_7efeecd3398a_9 e :=
  gap_iff check_7efeecd3398a_9 e
example : tests check_7efeecd3398a_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
