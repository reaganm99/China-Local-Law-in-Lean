import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第二十四条（节选）　业主委员会应当向全体业主公开业主委员会委员、专职工作人员的联系方式。
公示公开要求
-/
def check_5f4a28452e50_24 : Rule := ⟨"业主委员会", some "向全体业主", "", none, .publish, "公开", "业主委员会委员、专职工作人员的联系方式"⟩
theorem rule_5f4a28452e50_24 (e : Evidence) :
    review check_5f4a28452e50_24 e = .missing ↔ gap check_5f4a28452e50_24 e :=
  gap_iff check_5f4a28452e50_24 e
example : tests check_5f4a28452e50_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第四十五条（节选）　在本市从事物业服务的物业服务企业应当向县级人民政府房地产行政主管部门提交相关资料建立信用档案。
报告报送要求
-/
def check_5f4a28452e50_45 : Rule := ⟨"在本市从事物业服务的物业服务企业", none, "向县级人民政府房地产行政主管部门", none, .report, "提交", "相关资料建立信用档案"⟩
theorem rule_5f4a28452e50_45 (e : Evidence) :
    review check_5f4a28452e50_45 e = .missing ↔ gap check_5f4a28452e50_45 e :=
  gap_iff check_5f4a28452e50_45 e
example : tests check_5f4a28452e50_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第十三条（节选）　提出年度立法建议项目的，应当提交立法建议项目书，
报告报送要求
-/
def check_90a8829823c6_13 : Rule := ⟨"提出年度立法建议项目的，", none, "", none, .report, "提交", "立法建议项目书"⟩
theorem rule_90a8829823c6_13 (e : Evidence) :
    review check_90a8829823c6_13 e = .missing ↔ gap check_90a8829823c6_13 e :=
  gap_iff check_90a8829823c6_13 e
example : tests check_90a8829823c6_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第五十八条（节选）　论证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_90a8829823c6_58 : Rule := ⟨"论证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_90a8829823c6_58 (e : Evidence) :
    review check_90a8829823c6_58 e = .missing ↔ gap check_90a8829823c6_58 e :=
  gap_iff check_90a8829823c6_58 e
example : tests check_90a8829823c6_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第五十九条（节选）　听证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_90a8829823c6_59 : Rule := ⟨"听证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_90a8829823c6_59 (e : Evidence) :
    review check_90a8829823c6_59 e = .missing ↔ gap check_90a8829823c6_59 e :=
  gap_iff check_90a8829823c6_59 e
example : tests check_90a8829823c6_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六十四条（节选）　修改地方性法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_90a8829823c6_64 : Rule := ⟨"修改地方性法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_90a8829823c6_64 (e : Evidence) :
    review check_90a8829823c6_64 e = .missing ↔ gap check_90a8829823c6_64 e :=
  gap_iff check_90a8829823c6_64 e
example : tests check_90a8829823c6_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第七十三条（节选）　地方性法规清理情况以及处理意见，应当向主任会议报告。
报告报送要求
-/
def check_90a8829823c6_73 : Rule := ⟨"地方性法规清理情况以及处理意见，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_90a8829823c6_73 (e : Evidence) :
    review check_90a8829823c6_73 e = .missing ↔ gap check_90a8829823c6_73 e :=
  gap_iff check_90a8829823c6_73 e
example : tests check_90a8829823c6_73 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第七十四条（节选）　评估情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_90a8829823c6_74 : Rule := ⟨"评估情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_90a8829823c6_74 (e : Evidence) :
    review check_90a8829823c6_74 e = .missing ↔ gap check_90a8829823c6_74 e :=
  gap_iff check_90a8829823c6_74 e
example : tests check_90a8829823c6_74 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
