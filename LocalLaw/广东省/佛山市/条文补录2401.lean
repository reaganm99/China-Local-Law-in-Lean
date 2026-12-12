import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第八条（节选）　提出年度立法计划项目建议的，应当报送立法建议项目书，
报告报送要求
-/
def check_2dca31dee04a_8 : Rule := ⟨"提出年度立法计划项目建议的，", none, "", none, .report, "报送", "立法建议项目书"⟩
theorem rule_2dca31dee04a_8 (e : Evidence) :
    review check_2dca31dee04a_8 e = .missing ↔ gap check_2dca31dee04a_8 e :=
  gap_iff check_2dca31dee04a_8 e
example : tests check_2dca31dee04a_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第四十九条（节选）　修改地方性法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_2dca31dee04a_49 : Rule := ⟨"修改地方性法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_2dca31dee04a_49 (e : Evidence) :
    review check_2dca31dee04a_49 e = .missing ↔ gap check_2dca31dee04a_49 e :=
  gap_iff check_2dca31dee04a_49 e
example : tests check_2dca31dee04a_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第五十九条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_2dca31dee04a_59 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_2dca31dee04a_59 (e : Evidence) :
    review check_2dca31dee04a_59 e = .missing ↔ gap check_2dca31dee04a_59 e :=
  gap_iff check_2dca31dee04a_59 e
example : tests check_2dca31dee04a_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第六十条（节选）　修改、废止有关地方性法规的建议，应当向主任会议报告。
报告报送要求
-/
def check_2dca31dee04a_60 : Rule := ⟨"修改、废止有关地方性法规的建议，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_2dca31dee04a_60 (e : Evidence) :
    review check_2dca31dee04a_60 e = .missing ↔ gap check_2dca31dee04a_60 e :=
  gap_iff check_2dca31dee04a_60 e
example : tests check_2dca31dee04a_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第二十三条（节选）　污水处理费的收取、使用情况应当向社会公开。
公示公开要求
-/
def check_a285240b510d_23 : Rule := ⟨"污水处理费的收取、使用情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_a285240b510d_23 (e : Evidence) :
    review check_a285240b510d_23 e = .missing ↔ gap check_a285240b510d_23 e :=
  gap_iff check_a285240b510d_23 e
example : tests check_a285240b510d_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
