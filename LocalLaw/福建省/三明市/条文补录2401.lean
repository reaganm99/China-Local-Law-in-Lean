import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第九条（节选）　市、三元区人民政府应当公布投诉举报方式，
公示公开要求
-/
def check_ff7e433215ed_9 : Rule := ⟨"市、三元区人民政府", none, "", none, .publish, "公布", "投诉举报方式"⟩
theorem rule_ff7e433215ed_9 (e : Evidence) :
    review check_ff7e433215ed_9 e = .missing ↔ gap check_ff7e433215ed_9 e :=
  gap_iff check_ff7e433215ed_9 e
example : tests check_ff7e433215ed_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第十条（节选）　申请列入年度立法计划的，提出项目的单位应当提交法规草案初稿和立项申请报告，
报告报送要求
-/
def check_098a6b3f1848_10 : Rule := ⟨"申请列入年度立法计划的，提出项目的单位", none, "", none, .report, "提交", "法规草案初稿和立项申请报告"⟩
theorem rule_098a6b3f1848_10 (e : Evidence) :
    review check_098a6b3f1848_10 e = .missing ↔ gap check_098a6b3f1848_10 e :=
  gap_iff check_098a6b3f1848_10 e
example : tests check_098a6b3f1848_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_098a6b3f1848_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_098a6b3f1848_40 (e : Evidence) :
    review check_098a6b3f1848_40 e = .missing ↔ gap check_098a6b3f1848_40 e :=
  gap_iff check_098a6b3f1848_40 e
example : tests check_098a6b3f1848_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第六条（节选）　负有扬尘污染防治监督管理职责的部门应当依法公开扬尘污染防治信息，
公示公开要求
-/
def check_51ba0741494a_6 : Rule := ⟨"负有扬尘污染防治监督管理职责的部门", some "依法", "", none, .publish, "公开", "扬尘污染防治信息"⟩
theorem rule_51ba0741494a_6 (e : Evidence) :
    review check_51ba0741494a_6 e = .missing ↔ gap check_51ba0741494a_6 e :=
  gap_iff check_51ba0741494a_6 e
example : tests check_51ba0741494a_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
