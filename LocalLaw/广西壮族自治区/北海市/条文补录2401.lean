import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第十条（节选）　市、县（区）人民政府文物行政部门应当公布信箱、电话、电子邮箱等举报方式，
公示公开要求
-/
def check_cdb6d0aa831b_10 : Rule := ⟨"市、县（区）人民政府文物行政部门", none, "", none, .publish, "公布", "信箱、电话、电子邮箱等举报方式"⟩
theorem rule_cdb6d0aa831b_10 (e : Evidence) :
    review check_cdb6d0aa831b_10 e = .missing ↔ gap check_cdb6d0aa831b_10 e :=
  gap_iff check_cdb6d0aa831b_10 e
example : tests check_cdb6d0aa831b_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第八条（节选）　涠洲岛保护管理机构应当公布举报方式,接到举报及时办理。
公示公开要求
-/
def check_f3bf2095b7ad_8 : Rule := ⟨"涠洲岛保护管理机构", none, "", none, .publish, "公布", "举报方式,接到举报及时办理"⟩
theorem rule_f3bf2095b7ad_8 (e : Evidence) :
    review check_f3bf2095b7ad_8 e = .missing ↔ gap check_f3bf2095b7ad_8 e :=
  gap_iff check_f3bf2095b7ad_8 e
example : tests check_f3bf2095b7ad_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_321b9ca12ad7_47 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_321b9ca12ad7_47 (e : Evidence) :
    review check_321b9ca12ad7_47 e = .missing ↔ gap check_321b9ca12ad7_47 e :=
  gap_iff check_321b9ca12ad7_47 e
example : tests check_321b9ca12ad7_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
