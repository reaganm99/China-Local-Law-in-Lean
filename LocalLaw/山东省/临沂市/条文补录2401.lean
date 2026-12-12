import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第三十六条（节选）　支持农业、工业、商贸、交通、文化、金融、城市治理、公共服务等领域构建数据开发应用场景，有关部门应当发布重点领域应用场景项目清单。
公示公开要求
-/
def check_4042fff46363_36 : Rule := ⟨"支持农业、工业、商贸、交通、文化、金融、城市治理、公共服务等领域构建数据开发应用场景，有关部门", none, "", none, .publish, "发布", "重点领域应用场景项目清单"⟩
theorem rule_4042fff46363_36 (e : Evidence) :
    review check_4042fff46363_36 e = .missing ↔ gap check_4042fff46363_36 e :=
  gap_iff check_4042fff46363_36 e
example : tests check_4042fff46363_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第三十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a839ff582847_31 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a839ff582847_31 (e : Evidence) :
    review check_a839ff582847_31 e = .missing ↔ gap check_a839ff582847_31 e :=
  gap_iff check_a839ff582847_31 e
example : tests check_a839ff582847_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
