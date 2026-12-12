import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第十五条（节选）　决定终止审议的单行条例、地方性法规案，应当报下一次自治州人民代表大会备案。
登记备案要求
-/
def check_e6983cc7edef_15 : Rule := ⟨"决定终止审议的单行条例、地方性法规案，", none, "报下一次自治州人民代表大会", none, .register, "备案", ""⟩
theorem rule_e6983cc7edef_15 (e : Evidence) :
    review check_e6983cc7edef_15 e = .missing ↔ gap check_e6983cc7edef_15 e :=
  gap_iff check_e6983cc7edef_15 e
example : tests check_e6983cc7edef_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第二十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_e6983cc7edef_28 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e6983cc7edef_28 (e : Evidence) :
    review check_e6983cc7edef_28 e = .missing ↔ gap check_e6983cc7edef_28 e :=
  gap_iff check_e6983cc7edef_28 e
example : tests check_e6983cc7edef_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第三十六条（节选）　常务委员会编制的立法规划和立法计划，应当报送省人民代表大会常务委员会。
报告报送要求
-/
def check_e6983cc7edef_36 : Rule := ⟨"常务委员会编制的立法规划和立法计划，", none, "", none, .report, "报送", "省人民代表大会常务委员会"⟩
theorem rule_e6983cc7edef_36 (e : Evidence) :
    review check_e6983cc7edef_36 e = .missing ↔ gap check_e6983cc7edef_36 e :=
  gap_iff check_e6983cc7edef_36 e
example : tests check_e6983cc7edef_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第五十五条（节选）　有关专门委员会、法制工作机构应当将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
通知告知要求
-/
def check_e6983cc7edef_55 : Rule := ⟨"有关专门委员会、法制工作机构", none, "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民", none, .notify, "反馈", ""⟩
theorem rule_e6983cc7edef_55 (e : Evidence) :
    review check_e6983cc7edef_55 e = .missing ↔ gap check_e6983cc7edef_55 e :=
  gap_iff check_e6983cc7edef_55 e
example : tests check_e6983cc7edef_55 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
