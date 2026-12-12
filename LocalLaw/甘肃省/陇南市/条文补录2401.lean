import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第三十七条（节选）　专门委员会之间对法规案中的重要问题意见不一致时，法制委员会应当向主任会议报告，
报告报送要求
-/
def check_344d81a25f43_37 : Rule := ⟨"专门委员会之间对法规案中的重要问题意见不一致时，法制委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_344d81a25f43_37 (e : Evidence) :
    review check_344d81a25f43_37 e = .missing ↔ gap check_344d81a25f43_37 e :=
  gap_iff check_344d81a25f43_37 e
example : tests check_344d81a25f43_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_344d81a25f43_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_344d81a25f43_38 (e : Evidence) :
    review check_344d81a25f43_38 e = .missing ↔ gap check_344d81a25f43_38 e :=
  gap_iff check_344d81a25f43_38 e
example : tests check_344d81a25f43_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十条（节选）　市人民代表大会及其常务委员会公布地方性法规的公告，应当载明法规的制定机关、通过和施行日期。
登记备案要求
-/
def check_344d81a25f43_60 : Rule := ⟨"市人民代表大会及其常务委员会公布地方性法规的公告，", none, "", none, .register, "载明", "法规的制定机关、通过和施行日期"⟩
theorem rule_344d81a25f43_60 (e : Evidence) :
    review check_344d81a25f43_60 e = .missing ↔ gap check_344d81a25f43_60 e :=
  gap_iff check_344d81a25f43_60 e
example : tests check_344d81a25f43_60 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第三十五条（节选）　犬只收容留检场所对依法登记的走失犬只，应当通知养犬人在七个工作日内认领，
通知告知要求
-/
def check_e400bf82e349_35 : Rule := ⟨"犬只收容留检场所对依法登记的走失犬只，", none, "", none, .notify, "通知", "养犬人在七个工作日内认领"⟩
theorem rule_e400bf82e349_35 (e : Evidence) :
    review check_e400bf82e349_35 e = .missing ↔ gap check_e400bf82e349_35 e :=
  gap_iff check_e400bf82e349_35 e
example : tests check_e400bf82e349_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第二十一条（节选）　市、武都区人民代表大会常务委员会应当通过听取和审议专项工作报告，
报告报送要求
-/
def check_2147d27e730c_21 : Rule := ⟨"市、武都区人民代表大会常务委员会", none, "通过听取和审议专项工作", none, .report, "报告", ""⟩
theorem rule_2147d27e730c_21 (e : Evidence) :
    review check_2147d27e730c_21 e = .missing ↔ gap check_2147d27e730c_21 e :=
  gap_iff check_2147d27e730c_21 e
example : tests check_2147d27e730c_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
