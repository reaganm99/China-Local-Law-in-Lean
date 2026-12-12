import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_9b09218cc756_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_9b09218cc756_36 (e : Evidence) :
    review check_9b09218cc756_36 e = .missing ↔ gap check_9b09218cc756_36 e :=
  gap_iff check_9b09218cc756_36 e
example : tests check_9b09218cc756_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四十八条（节选）　市人民代表大会及其常务委会制定的地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_9b09218cc756_48 : Rule := ⟨"市人民代表大会及其常务委会制定的地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_9b09218cc756_48 (e : Evidence) :
    review check_9b09218cc756_48 e = .missing ↔ gap check_9b09218cc756_48 e :=
  gap_iff check_9b09218cc756_48 e
example : tests check_9b09218cc756_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四十九条（节选）　常务委员会公告应当载明该地方性法规的制定机关、通过日期、批准机关、批准日期和施行日期。
登记备案要求
-/
def check_9b09218cc756_49 : Rule := ⟨"常务委员会公告", none, "", none, .register, "载明", "该地方性法规的制定机关、通过日期、批准机关、批准日期和施行日期"⟩
theorem rule_9b09218cc756_49 (e : Evidence) :
    review check_9b09218cc756_49 e = .missing ↔ gap check_9b09218cc756_49 e :=
  gap_iff check_9b09218cc756_49 e
example : tests check_9b09218cc756_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第六十四条（节选）　地方性法规标题的题注应当载明通过机关、通过日期和批准机关、批准日期。
登记备案要求
-/
def check_9b09218cc756_64 : Rule := ⟨"地方性法规标题的题注", none, "", none, .register, "载明", "通过机关、通过日期和批准机关、批准日期"⟩
theorem rule_9b09218cc756_64 (e : Evidence) :
    review check_9b09218cc756_64 e = .missing ↔ gap check_9b09218cc756_64 e :=
  gap_iff check_9b09218cc756_64 e
example : tests check_9b09218cc756_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第十一条（节选）　婺剧资源名录应当载明名称、类型、保护级别、保护责任人等内容。
登记备案要求
-/
def check_cf9ac6fcf076_11 : Rule := ⟨"婺剧资源名录", none, "", none, .register, "载明", "名称、类型、保护级别、保护责任人等内容"⟩
theorem rule_cf9ac6fcf076_11 (e : Evidence) :
    review check_cf9ac6fcf076_11 e = .missing ↔ gap check_cf9ac6fcf076_11 e :=
  gap_iff check_cf9ac6fcf076_11 e
example : tests check_cf9ac6fcf076_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第十二条（节选）　首次业主大会会议召开后，筹备组应当将筹备经费使用情况向全体业主公布，
公示公开要求
-/
def check_9d30557dfcb1_12 : Rule := ⟨"首次业主大会会议召开后，筹备组", none, "将筹备经费使用情况", some "向全体业主", .publish, "公布", ""⟩
theorem rule_9d30557dfcb1_12 (e : Evidence) :
    review check_9d30557dfcb1_12 e = .missing ↔ gap check_9d30557dfcb1_12 e :=
  gap_iff check_9d30557dfcb1_12 e
example : tests check_9d30557dfcb1_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
