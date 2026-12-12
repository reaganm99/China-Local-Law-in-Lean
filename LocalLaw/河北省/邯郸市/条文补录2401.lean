import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_578ea3df8164_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_578ea3df8164_38 (e : Evidence) :
    review check_578ea3df8164_38 e = .missing ↔ gap check_578ea3df8164_38 e :=
  gap_iff check_578ea3df8164_38 e
example : tests check_578ea3df8164_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第五十六条（节选）　修改的地方性法规，应当公布其新的法规文本。
公示公开要求
-/
def check_578ea3df8164_56 : Rule := ⟨"修改的地方性法规，", none, "", none, .publish, "公布", "其新的法规文本"⟩
theorem rule_578ea3df8164_56 (e : Evidence) :
    review check_578ea3df8164_56 e = .missing ↔ gap check_578ea3df8164_56 e :=
  gap_iff check_578ea3df8164_56 e
example : tests check_578ea3df8164_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第六十三条（节选）　监督检查情况和处理结果应当依法向社会公开，
公示公开要求
-/
def check_9bed9089730c_63 : Rule := ⟨"监督检查情况和处理结果", some "依法", "向社会", none, .publish, "公开", ""⟩
theorem rule_9bed9089730c_63 (e : Evidence) :
    review check_9bed9089730c_63 e = .missing ↔ gap check_9bed9089730c_63 e :=
  gap_iff check_9bed9089730c_63 e
example : tests check_9bed9089730c_63 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
