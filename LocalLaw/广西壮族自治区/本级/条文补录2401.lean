import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二十七条（节选）　主席团通过的关于议案处理意见的报告应当印发会议。
文件送达要求
-/
def check_b0c84ee8f95e_27 : Rule := ⟨"主席团通过的关于议案处理意见的报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_b0c84ee8f95e_27 (e : Evidence) :
    review check_b0c84ee8f95e_27 e = .missing ↔ gap check_b0c84ee8f95e_27 e :=
  gap_iff check_b0c84ee8f95e_27 e
example : tests check_b0c84ee8f95e_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十七条（节选）　自治区人民代表大会选举、通过的国家工作人员，在依照法定程序产生后，应当公开进行宪法宣誓。
公示公开要求
-/
def check_b0c84ee8f95e_47 : Rule := ⟨"自治区人民代表大会选举、通过的国家工作人员，在依照法定程序产生后，", none, "", none, .publish, "公开", "进行宪法宣誓"⟩
theorem rule_b0c84ee8f95e_47 (e : Evidence) :
    review check_b0c84ee8f95e_47 e = .missing ↔ gap check_b0c84ee8f95e_47 e :=
  gap_iff check_b0c84ee8f95e_47 e
example : tests check_b0c84ee8f95e_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十条（节选）　自治区人民检察院代理检察长的人选，经自治区人民代表大会常务委员会通过后，应当报最高人民检察院和全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_b0c84ee8f95e_50 : Rule := ⟨"自治区人民检察院代理检察长的人选，经自治区人民代表大会常务委员会通过后，", none, "报最高人民检察院和全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_b0c84ee8f95e_50 (e : Evidence) :
    review check_b0c84ee8f95e_50 e = .missing ↔ gap check_b0c84ee8f95e_50 e :=
  gap_iff check_b0c84ee8f95e_50 e
example : tests check_b0c84ee8f95e_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第十六条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_3d2ad24e5d8b_16 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_3d2ad24e5d8b_16 (e : Evidence) :
    review check_3d2ad24e5d8b_16 e = .missing ↔ gap check_3d2ad24e5d8b_16 e :=
  gap_iff check_3d2ad24e5d8b_16 e
example : tests check_3d2ad24e5d8b_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二十三条（节选）　挂牌督办情况应当向社会公开。
公示公开要求
-/
def check_3d2ad24e5d8b_23 : Rule := ⟨"挂牌督办情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_3d2ad24e5d8b_23 (e : Evidence) :
    review check_3d2ad24e5d8b_23 e = .missing ↔ gap check_3d2ad24e5d8b_23 e :=
  gap_iff check_3d2ad24e5d8b_23 e
example : tests check_3d2ad24e5d8b_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_0c4bde179be1_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0c4bde179be1_40 (e : Evidence) :
    review check_0c4bde179be1_40 e = .missing ↔ gap check_0c4bde179be1_40 e :=
  gap_iff check_0c4bde179be1_40 e
example : tests check_0c4bde179be1_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四十七条（节选）　主任会议认为应当提交自治区人民代表大会审议的法规案，
报告报送要求
-/
def check_0c4bde179be1_47 : Rule := ⟨"主任会议认为", none, "", none, .report, "提交", "自治区人民代表大会审议的法规案"⟩
theorem rule_0c4bde179be1_47 (e : Evidence) :
    review check_0c4bde179be1_47 e = .missing ↔ gap check_0c4bde179be1_47 e :=
  gap_iff check_0c4bde179be1_47 e
example : tests check_0c4bde179be1_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
