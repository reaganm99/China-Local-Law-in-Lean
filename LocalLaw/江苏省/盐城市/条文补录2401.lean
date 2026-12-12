import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第四十四条（节选）　法制委员会、有关专门委员会、常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_3cc0e546483a_44 : Rule := ⟨"法制委员会、有关专门委员会、常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_3cc0e546483a_44 (e : Evidence) :
    review check_3cc0e546483a_44 e = .missing ↔ gap check_3cc0e546483a_44 e :=
  gap_iff check_3cc0e546483a_44 e
example : tests check_3cc0e546483a_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第四十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_3cc0e546483a_45 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_3cc0e546483a_45 (e : Evidence) :
    review check_3cc0e546483a_45 e = .missing ↔ gap check_3cc0e546483a_45 e :=
  gap_iff check_3cc0e546483a_45 e
example : tests check_3cc0e546483a_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第十一条（节选）　安全生产监督管理部门直接监管以及由国有资产监督管理部门履行出资人职责的生产经营单位，其主要负责人应当在每年年底前向负有安全生产监督管理职责的部门和国有资产监督管理部门提交安全生产履职报告。
报告报送要求
-/
def check_0919c8706069_11 : Rule := ⟨"安全生产监督管理部门直接监管以及由国有资产监督管理部门履行出资人职责的生产经营单位，其主要负责人", none, "在每年年底前向负有安全生产监督管理职责的部门和国有资产监督管理部门提交安全生产履职", none, .report, "报告", ""⟩
theorem rule_0919c8706069_11 (e : Evidence) :
    review check_0919c8706069_11 e = .missing ↔ gap check_0919c8706069_11 e :=
  gap_iff check_0919c8706069_11 e
example : tests check_0919c8706069_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
