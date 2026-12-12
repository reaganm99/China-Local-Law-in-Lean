import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第三十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_4aa6790e2e10_39 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_4aa6790e2e10_39 (e : Evidence) :
    review check_4aa6790e2e10_39 e = .missing ↔ gap check_4aa6790e2e10_39 e :=
  gap_iff check_4aa6790e2e10_39 e
example : tests check_4aa6790e2e10_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第五十七条（节选）　地方性法规、地方性法规解释应当依法报送备案。
报告报送要求
-/
def check_4aa6790e2e10_57 : Rule := ⟨"地方性法规、地方性法规解释", some "依法", "", none, .report, "报送", "备案"⟩
theorem rule_4aa6790e2e10_57 (e : Evidence) :
    review check_4aa6790e2e10_57 e = .missing ↔ gap check_4aa6790e2e10_57 e :=
  gap_iff check_4aa6790e2e10_57 e
example : tests check_4aa6790e2e10_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第五十九条（节选）　常务委员会法制工作机构应当通过新闻媒体发布公告，
公示公开要求
-/
def check_4aa6790e2e10_59 : Rule := ⟨"常务委员会法制工作机构", none, "通过新闻媒体发布", none, .publish, "公告", ""⟩
theorem rule_4aa6790e2e10_59 (e : Evidence) :
    review check_4aa6790e2e10_59 e = .missing ↔ gap check_4aa6790e2e10_59 e :=
  gap_iff check_4aa6790e2e10_59 e
example : tests check_4aa6790e2e10_59 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第六十五条（节选）　年度立法计划项目不能提请常务委员会会议审议的，法规案提案人应当向主任会议作出书面报告，
报告报送要求
-/
def check_4aa6790e2e10_65 : Rule := ⟨"年度立法计划项目不能提请常务委员会会议审议的，法规案提案人", none, "向主任会议作出", some "书面", .report, "报告", ""⟩
theorem rule_4aa6790e2e10_65 (e : Evidence) :
    review check_4aa6790e2e10_65 e = .missing ↔ gap check_4aa6790e2e10_65 e :=
  gap_iff check_4aa6790e2e10_65 e
example : tests check_4aa6790e2e10_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第二十条（节选）　因发展、民生、安全、环境保护、卫生、资源分布等原因需要独立选址的国家、省、市重点建设项目，应当依法向城乡规划主管部门提交规划选址可行性专题论证报告。
报告报送要求
-/
def check_bfe44ea86808_20 : Rule := ⟨"因发展、民生、安全、环境保护、卫生、资源分布等原因需要独立选址的国家、省、市重点建设项目，", some "依法", "向城乡规划主管部门", none, .report, "提交", "规划选址可行性专题论证报告"⟩
theorem rule_bfe44ea86808_20 (e : Evidence) :
    review check_bfe44ea86808_20 e = .missing ↔ gap check_bfe44ea86808_20 e :=
  gap_iff check_bfe44ea86808_20 e
example : tests check_bfe44ea86808_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十三条（节选）　政务服务的事项名称、设定依据、申请条件、数量、程序、期限以及需要提交的全部材料的目录和申请书示范文本等应当在办公场所公示。
公示公开要求
-/
def check_a1555adecda5_23 : Rule := ⟨"政务服务的事项名称、设定依据、申请条件、数量、程序、期限以及需要提交的全部材料的目录和申请书示范文本等", none, "在办公场所", none, .publish, "公示", ""⟩
theorem rule_a1555adecda5_23 (e : Evidence) :
    review check_a1555adecda5_23 e = .missing ↔ gap check_a1555adecda5_23 e :=
  gap_iff check_a1555adecda5_23 e
example : tests check_a1555adecda5_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
