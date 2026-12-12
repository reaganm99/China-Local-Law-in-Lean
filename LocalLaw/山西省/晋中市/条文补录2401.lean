import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第十六条（节选）　承担地方性法规草案起草工作的有关国家机关、组织，不能如期完成起草任务的，应当向主任会议提出书面报告。
报告报送要求
-/
def check_f3155e3327e6_16 : Rule := ⟨"承担地方性法规草案起草工作的有关国家机关、组织，不能如期完成起草任务的，", none, "向主任会议提出", some "书面", .report, "报告", ""⟩
theorem rule_f3155e3327e6_16 (e : Evidence) :
    review check_f3155e3327e6_16 e = .missing ↔ gap check_f3155e3327e6_16 e :=
  gap_iff check_f3155e3327e6_16 e
example : tests check_f3155e3327e6_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二十一条（节选）　常务委员会会议对法规草案的审议意见，应当印发市人民代表大会会议。
文件送达要求
-/
def check_f3155e3327e6_21 : Rule := ⟨"常务委员会会议对法规草案的审议意见，", none, "", none, .deliver, "印发", "市人民代表大会会议"⟩
theorem rule_f3155e3327e6_21 (e : Evidence) :
    review check_f3155e3327e6_21 e = .missing ↔ gap check_f3155e3327e6_21 e :=
  gap_iff check_f3155e3327e6_21 e
example : tests check_f3155e3327e6_21 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第六十四条（节选）　具体应用问题的解释应当报市人民代表大会常务委员会备案。
登记备案要求
-/
def check_f3155e3327e6_64 : Rule := ⟨"具体应用问题的解释", none, "报市人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_f3155e3327e6_64 (e : Evidence) :
    review check_f3155e3327e6_64 e = .missing ↔ gap check_f3155e3327e6_64 e :=
  gap_iff check_f3155e3327e6_64 e
example : tests check_f3155e3327e6_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七十七条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_f3155e3327e6_77 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f3155e3327e6_77 (e : Evidence) :
    review check_f3155e3327e6_77 e = .missing ↔ gap check_f3155e3327e6_77 e :=
  gap_iff check_f3155e3327e6_77 e
example : tests check_f3155e3327e6_77 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
