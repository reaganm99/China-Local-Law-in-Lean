import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十五条（节选）　延长授权期限应当向自治区人民代表大会常务委员会报告。
报告报送要求
-/
def check_b1817d99a17d_55 : Rule := ⟨"延长授权期限", none, "向自治区人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_b1817d99a17d_55 (e : Evidence) :
    review check_b1817d99a17d_55 e = .missing ↔ gap check_b1817d99a17d_55 e :=
  gap_iff check_b1817d99a17d_55 e
example : tests check_b1817d99a17d_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第九条（节选）　红色资源名录应当载明红色资源的名称、类型、保护级别、历史价值、产权归属、保护责任人及其保护责任等内容；
登记备案要求
-/
def check_4524668c2df9_9 : Rule := ⟨"红色资源名录", none, "", none, .register, "载明", "红色资源的名称、类型、保护级别、历史价值、产权归属、保护责任人及其保护责任等内容"⟩
theorem rule_4524668c2df9_9 (e : Evidence) :
    review check_4524668c2df9_9 e = .missing ↔ gap check_4524668c2df9_9 e :=
  gap_iff check_4524668c2df9_9 e
example : tests check_4524668c2df9_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
