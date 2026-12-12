import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十七条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_1083206f7556_37 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_1083206f7556_37 (e : Evidence) :
    review check_1083206f7556_37 e = .missing ↔ gap check_1083206f7556_37 e :=
  gap_iff check_1083206f7556_37 e
example : tests check_1083206f7556_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第十一条（节选）　市人民代表大会及其常务委员会通过的地方性法规，应当报请省人民代表大会常务委员会批准后施行。
报告报送要求
-/
def check_2171a2ca3155_11 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，", none, "", none, .report, "报请", "省人民代表大会常务委员会批准后施行"⟩
theorem rule_2171a2ca3155_11 (e : Evidence) :
    review check_2171a2ca3155_11 e = .missing ↔ gap check_2171a2ca3155_11 e :=
  gap_iff check_2171a2ca3155_11 e
example : tests check_2171a2ca3155_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第四十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_2171a2ca3155_43 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_2171a2ca3155_43 (e : Evidence) :
    review check_2171a2ca3155_43 e = .missing ↔ gap check_2171a2ca3155_43 e :=
  gap_iff check_2171a2ca3155_43 e
example : tests check_2171a2ca3155_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第三十二条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_dbc64dfbe1ad_32 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_dbc64dfbe1ad_32 (e : Evidence) :
    review check_dbc64dfbe1ad_32 e = .missing ↔ gap check_dbc64dfbe1ad_32 e :=
  gap_iff check_dbc64dfbe1ad_32 e
example : tests check_dbc64dfbe1ad_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第三十八条（节选）　活动实施方案应当载明举行活动的基本情况、污染防治、安全救援、应急处置等事项。
登记备案要求
-/
def check_dbc64dfbe1ad_38 : Rule := ⟨"活动实施方案", none, "", none, .register, "载明", "举行活动的基本情况、污染防治、安全救援、应急处置等事项"⟩
theorem rule_dbc64dfbe1ad_38 (e : Evidence) :
    review check_dbc64dfbe1ad_38 e = .missing ↔ gap check_dbc64dfbe1ad_38 e :=
  gap_iff check_dbc64dfbe1ad_38 e
example : tests check_dbc64dfbe1ad_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第四十四条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_a155eacb85eb_44 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_a155eacb85eb_44 (e : Evidence) :
    review check_a155eacb85eb_44 e = .missing ↔ gap check_a155eacb85eb_44 e :=
  gap_iff check_a155eacb85eb_44 e
example : tests check_a155eacb85eb_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
