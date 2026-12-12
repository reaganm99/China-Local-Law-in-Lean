import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十五条（节选）　法制工作委员会应当通过新闻媒体和常务委员会网站等发布公告，
公示公开要求
-/
def check_0bcc604ae9f4_15 : Rule := ⟨"法制工作委员会", none, "通过新闻媒体和常务委员会网站等发布", none, .publish, "公告", ""⟩
theorem rule_0bcc604ae9f4_15 (e : Evidence) :
    review check_0bcc604ae9f4_15 e = .missing ↔ gap check_0bcc604ae9f4_15 e :=
  gap_iff check_0bcc604ae9f4_15 e
example : tests check_0bcc604ae9f4_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第五十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_0bcc604ae9f4_51 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0bcc604ae9f4_51 (e : Evidence) :
    review check_0bcc604ae9f4_51 e = .missing ↔ gap check_0bcc604ae9f4_51 e :=
  gap_iff check_0bcc604ae9f4_51 e
example : tests check_0bcc604ae9f4_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第五十二条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_0bcc604ae9f4_52 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0bcc604ae9f4_52 (e : Evidence) :
    review check_0bcc604ae9f4_52 e = .missing ↔ gap check_0bcc604ae9f4_52 e :=
  gap_iff check_0bcc604ae9f4_52 e
example : tests check_0bcc604ae9f4_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四十四条（节选）　物业管理区域内的供水、供电、供气、供热、通信、有线电视等专业经营单位对专业经营设施设备及相关管线进行维修、养护和更新，需要临时占用、挖掘物业管理区域内道路和场地的，应当于施工前在物业管理区域内显著位置公告，
公示公开要求
-/
def check_c3e7ee6c0924_44 : Rule := ⟨"物业管理区域内的供水、供电、供气、供热、通信、有线电视等专业经营单位对专业经营设施设备及相关管线进行维修、养护和更新，需要临时占用、挖掘物业管理区域内道路和场地的，", none, "于施工前在物业管理区域内显著位置", none, .publish, "公告", ""⟩
theorem rule_c3e7ee6c0924_44 (e : Evidence) :
    review check_c3e7ee6c0924_44 e = .missing ↔ gap check_c3e7ee6c0924_44 e :=
  gap_iff check_c3e7ee6c0924_44 e
example : tests check_c3e7ee6c0924_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
