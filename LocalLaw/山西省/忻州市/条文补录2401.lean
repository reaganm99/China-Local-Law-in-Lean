import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第五十六条（节选）　常务委员会通过的关于接受辞职请求的决定，应当依法报市人民代表大会备案。
登记备案要求
-/
def check_8c9aadab148a_56 : Rule := ⟨"常务委员会通过的关于接受辞职请求的决定，", some "依法", "报市人民代表大会", none, .register, "备案", ""⟩
theorem rule_8c9aadab148a_56 (e : Evidence) :
    review check_8c9aadab148a_56 e = .missing ↔ gap check_8c9aadab148a_56 e :=
  gap_iff check_8c9aadab148a_56 e
example : tests check_8c9aadab148a_56 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第二十四条（节选）　主席团通过的关于议案处理意见的报告应当印发会议。
文件送达要求
-/
def check_7984eee300de_24 : Rule := ⟨"主席团通过的关于议案处理意见的报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_7984eee300de_24 (e : Evidence) :
    review check_7984eee300de_24 e = .missing ↔ gap check_7984eee300de_24 e :=
  gap_iff check_7984eee300de_24 e
example : tests check_7984eee300de_24 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第三十六条（节选）　代表大会举行会议时，市人民政府应当向会议提出关于本年度国民经济和社会发展计划及上一年度计划执行情况的报告、关于本年度财政预算及上一年度预算执行情况的报告，
报告报送要求
-/
def check_7984eee300de_36 : Rule := ⟨"代表大会举行会议时，市人民政府", none, "向会议提出关于本年度国民经济和社会发展计划及上一年度计划执行情况的报告、关于本年度财政预算及上一年度预算执行情况的", none, .report, "报告", ""⟩
theorem rule_7984eee300de_36 (e : Evidence) :
    review check_7984eee300de_36 e = .missing ↔ gap check_7984eee300de_36 e :=
  gap_iff check_7984eee300de_36 e
example : tests check_7984eee300de_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十二条（节选）　代表大会罢免由本市选举的省人民代表大会代表的决议，应当报省人民代表大会常务委员会备案。
登记备案要求
-/
def check_7984eee300de_52 : Rule := ⟨"代表大会罢免由本市选举的省人民代表大会代表的决议，", none, "报省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_7984eee300de_52 (e : Evidence) :
    review check_7984eee300de_52 e = .missing ↔ gap check_7984eee300de_52 e :=
  gap_iff check_7984eee300de_52 e
example : tests check_7984eee300de_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第二十二条（节选）　常务委员会会议对法规草案的审议意见，应当印发市人民代表大会会议。
文件送达要求
-/
def check_d7404f1a78c8_22 : Rule := ⟨"常务委员会会议对法规草案的审议意见，", none, "", none, .deliver, "印发", "市人民代表大会会议"⟩
theorem rule_d7404f1a78c8_22 (e : Evidence) :
    review check_d7404f1a78c8_22 e = .missing ↔ gap check_d7404f1a78c8_22 e :=
  gap_iff check_d7404f1a78c8_22 e
example : tests check_d7404f1a78c8_22 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
