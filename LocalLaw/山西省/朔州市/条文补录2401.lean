import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第十七条（节选）　经大会主席团通过的议案审查委员会关于代表议案的审查报告，应当印发全体代表。
文件送达要求
-/
def check_14f0b318237e_17 : Rule := ⟨"经大会主席团通过的议案审查委员会关于代表议案的审查报告，", none, "", none, .deliver, "印发", "全体代表"⟩
theorem rule_14f0b318237e_17 (e : Evidence) :
    review check_14f0b318237e_17 e = .missing ↔ gap check_14f0b318237e_17 e :=
  gap_iff check_14f0b318237e_17 e
example : tests check_14f0b318237e_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院应当在会议结束后三个月内向常务委员会提出审议意见研究处理情况的书面报告。
报告报送要求
-/
def check_75b84e53d7f9_33 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院", none, "在会议结束后三个月内向常务委员会提出审议意见研究处理情况的", some "书面", .report, "报告", ""⟩
theorem rule_75b84e53d7f9_33 (e : Evidence) :
    review check_75b84e53d7f9_33 e = .missing ↔ gap check_75b84e53d7f9_33 e :=
  gap_iff check_75b84e53d7f9_33 e
example : tests check_75b84e53d7f9_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二十七条（节选）　主席团通过的议案处理意见报告应当印发会议。
文件送达要求
-/
def check_6dfd6f3d15ff_27 : Rule := ⟨"主席团通过的议案处理意见报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_6dfd6f3d15ff_27 (e : Evidence) :
    review check_6dfd6f3d15ff_27 e = .missing ↔ gap check_6dfd6f3d15ff_27 e :=
  gap_iff check_6dfd6f3d15ff_27 e
example : tests check_6dfd6f3d15ff_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第四十一条（节选）　市人民代表大会每年举行会议的时候，市人民政府应当向会议提出全市关于本年度国民经济和社会发展计划草案及上年度计划执行情况的报告、关于本年度地方财政预算草案及上年度预算执行情况的报告，
报告报送要求
-/
def check_6dfd6f3d15ff_41 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民政府", none, "向会议提出全市关于本年度国民经济和社会发展计划草案及上年度计划执行情况的报告、关于本年度地方财政预算草案及上年度预算执行情况的", none, .report, "报告", ""⟩
theorem rule_6dfd6f3d15ff_41 (e : Evidence) :
    review check_6dfd6f3d15ff_41 e = .missing ↔ gap check_6dfd6f3d15ff_41 e :=
  gap_iff check_6dfd6f3d15ff_41 e
example : tests check_6dfd6f3d15ff_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十四条（节选）　常务委员会接受辞职的决定，应当报市人民代表大会备案。
登记备案要求
-/
def check_6dfd6f3d15ff_54 : Rule := ⟨"常务委员会接受辞职的决定，", none, "报市人民代表大会", none, .register, "备案", ""⟩
theorem rule_6dfd6f3d15ff_54 (e : Evidence) :
    review check_6dfd6f3d15ff_54 e = .missing ↔ gap check_6dfd6f3d15ff_54 e :=
  gap_iff check_6dfd6f3d15ff_54 e
example : tests check_6dfd6f3d15ff_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十六条（节选）　罢免本市选出的省人民代表大会代表，应当报送省人民代表大会常务委员会备案。
登记备案要求
-/
def check_6dfd6f3d15ff_56 : Rule := ⟨"罢免本市选出的省人民代表大会代表，", none, "报送省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_6dfd6f3d15ff_56 (e : Evidence) :
    review check_6dfd6f3d15ff_56 e = .missing ↔ gap check_6dfd6f3d15ff_56 e :=
  gap_iff check_6dfd6f3d15ff_56 e
example : tests check_6dfd6f3d15ff_56 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七十条（节选）　调查委员会应当向市人民代表大会提出调查报告，
报告报送要求
-/
def check_6dfd6f3d15ff_70 : Rule := ⟨"调查委员会", none, "向市人民代表大会提出调查", none, .report, "报告", ""⟩
theorem rule_6dfd6f3d15ff_70 (e : Evidence) :
    review check_6dfd6f3d15ff_70 e = .missing ↔ gap check_6dfd6f3d15ff_70 e :=
  gap_iff check_6dfd6f3d15ff_70 e
example : tests check_6dfd6f3d15ff_70 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第三十八条（节选）　法规案在报请主任会议决定列入常务委员会会议议程三十日前，起草单位应当向专门委员会报送法规案文本及相关资料。
报告报送要求
-/
def check_c616770fb9e7_38 : Rule := ⟨"法规案在报请主任会议决定列入常务委员会会议议程三十日前，起草单位", none, "向专门委员会", none, .report, "报送", "法规案文本及相关资料"⟩
theorem rule_c616770fb9e7_38 (e : Evidence) :
    review check_c616770fb9e7_38 e = .missing ↔ gap check_c616770fb9e7_38 e :=
  gap_iff check_c616770fb9e7_38 e
example : tests check_c616770fb9e7_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第四条（节选）　县（市、区）人民政府应当将本行政区域内饮用水水源保护区的范围和等级向社会公告。
公示公开要求
-/
def check_98f323d8612d_4 : Rule := ⟨"县（市、区）人民政府", none, "将本行政区域内饮用水水源保护区的范围和等级", some "向社会", .publish, "公告", ""⟩
theorem rule_98f323d8612d_4 (e : Evidence) :
    review check_98f323d8612d_4 e = .missing ↔ gap check_98f323d8612d_4 e :=
  gap_iff check_98f323d8612d_4 e
example : tests check_98f323d8612d_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
