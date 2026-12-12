import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第九条（节选）　申请列入年度立法计划的立法建议项目，提出项目的单位应当提交立项申请报告。
报告报送要求
-/
def check_be098a8d2e5b_9 : Rule := ⟨"申请列入年度立法计划的立法建议项目，提出项目的单位", none, "", none, .report, "提交", "立项申请报告"⟩
theorem rule_be098a8d2e5b_9 (e : Evidence) :
    review check_be098a8d2e5b_9 e = .missing ↔ gap check_be098a8d2e5b_9 e :=
  gap_iff check_be098a8d2e5b_9 e
example : tests check_be098a8d2e5b_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第四十七条（节选）　地方性法规部分条文被修改，应当公布新的法规文本。
公示公开要求
-/
def check_be098a8d2e5b_47 : Rule := ⟨"地方性法规部分条文被修改，", none, "", none, .publish, "公布", "新的法规文本"⟩
theorem rule_be098a8d2e5b_47 (e : Evidence) :
    review check_be098a8d2e5b_47 e = .missing ↔ gap check_be098a8d2e5b_47 e :=
  gap_iff check_be098a8d2e5b_47 e
example : tests check_be098a8d2e5b_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第十五条（节选）　不属于文物的，修缮方案应当报相应的县级保护管理部门备案。
登记备案要求
-/
def check_1ba834c66766_15 : Rule := ⟨"不属于文物的，修缮方案", none, "报相应的县级保护管理部门", none, .register, "备案", ""⟩
theorem rule_1ba834c66766_15 (e : Evidence) :
    review check_1ba834c66766_15 e = .missing ↔ gap check_1ba834c66766_15 e :=
  gap_iff check_1ba834c66766_15 e
example : tests check_1ba834c66766_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
