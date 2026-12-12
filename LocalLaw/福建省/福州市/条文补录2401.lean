import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_9a18f0e06cd7_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_9a18f0e06cd7_40 (e : Evidence) :
    review check_9a18f0e06cd7_40 e = .missing ↔ gap check_9a18f0e06cd7_40 e :=
  gap_iff check_9a18f0e06cd7_40 e
example : tests check_9a18f0e06cd7_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十条（节选）　撤销市中级人民法院院长的职务，必须报请省高级人民法院报经省人大常委会批准；
报告报送要求
-/
def check_06b594e3f5ab_10 : Rule := ⟨"撤销市中级人民法院院长的职务，", none, "", none, .report, "报请", "省高级人民法院报经省人大常委会批准"⟩
theorem rule_06b594e3f5ab_10 (e : Evidence) :
    review check_06b594e3f5ab_10 e = .missing ↔ gap check_06b594e3f5ab_10 e :=
  gap_iff check_06b594e3f5ab_10 e
example : tests check_06b594e3f5ab_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第九条（节选）　常委会办公厅应当在听证会举行的二十日前将听证会的时间、地点、听证事项和陈述人、旁听人员报名事项等在《福州日报》上公告。
公示公开要求
-/
def check_71a1000ee845_9 : Rule := ⟨"常委会办公厅", none, "在听证会举行的二十日前将听证会的时间、地点、听证事项和陈述人、旁听人员报名事项等在《福州日报》上", none, .publish, "公告", ""⟩
theorem rule_71a1000ee845_9 (e : Evidence) :
    review check_71a1000ee845_9 e = .missing ↔ gap check_71a1000ee845_9 e :=
  gap_iff check_71a1000ee845_9 e
example : tests check_71a1000ee845_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第十一条（节选）　申请作为陈述人，应当按照公告的要求向听证机构登记，
登记备案要求
-/
def check_71a1000ee845_11 : Rule := ⟨"申请作为陈述人，", none, "按照公告的要求向听证机构", none, .register, "登记", ""⟩
theorem rule_71a1000ee845_11 (e : Evidence) :
    review check_71a1000ee845_11 e = .missing ↔ gap check_71a1000ee845_11 e :=
  gap_iff check_71a1000ee845_11 e
example : tests check_71a1000ee845_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十条（节选）　决定代理市人民检察院检察长，应当报省人民检察院和省人民代表大会常务委员会备案。
登记备案要求
-/
def check_89354d4785b3_50 : Rule := ⟨"决定代理市人民检察院检察长，", none, "报省人民检察院和省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_89354d4785b3_50 (e : Evidence) :
    review check_89354d4785b3_50 e = .missing ↔ gap check_89354d4785b3_50 e :=
  gap_iff check_89354d4785b3_50 e
example : tests check_89354d4785b3_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十三条（节选）　罢免由本市选出的省人民代表大会代表的决议，应当依法报省人民代表大会常务委员会备案。
登记备案要求
-/
def check_89354d4785b3_53 : Rule := ⟨"罢免由本市选出的省人民代表大会代表的决议，", some "依法", "报省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_89354d4785b3_53 (e : Evidence) :
    review check_89354d4785b3_53 e = .missing ↔ gap check_89354d4785b3_53 e :=
  gap_iff check_89354d4785b3_53 e
example : tests check_89354d4785b3_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第二十三条（节选）　收费项目、标准和依据应当在招生简章中载明。
登记备案要求
-/
def check_03b79c1e8901_23 : Rule := ⟨"收费项目、标准和依据", none, "在招生简章中", none, .register, "载明", ""⟩
theorem rule_03b79c1e8901_23 (e : Evidence) :
    review check_03b79c1e8901_23 e = .missing ↔ gap check_03b79c1e8901_23 e :=
  gap_iff check_03b79c1e8901_23 e
example : tests check_03b79c1e8901_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第二十条（节选）　市容环境卫生行政主管部门应当公开投诉、举报电话，
公示公开要求
-/
def check_f4ed72f05a64_20 : Rule := ⟨"市容环境卫生行政主管部门", none, "", none, .publish, "公开", "投诉、举报电话"⟩
theorem rule_f4ed72f05a64_20 (e : Evidence) :
    review check_f4ed72f05a64_20 e = .missing ↔ gap check_f4ed72f05a64_20 e :=
  gap_iff check_f4ed72f05a64_20 e
example : tests check_f4ed72f05a64_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十四条（节选）　私营企业在研究决定有关生活福利、奖惩制度、工作时间、劳动保护、社会保险等涉及职工切身利益的问题时，应当通知工会代表列席会议，
通知告知要求
-/
def check_5fb2c26f7de6_14 : Rule := ⟨"私营企业在研究决定有关生活福利、奖惩制度、工作时间、劳动保护、社会保险等涉及职工切身利益的问题时，", none, "", none, .notify, "通知", "工会代表列席会议"⟩
theorem rule_5fb2c26f7de6_14 (e : Evidence) :
    review check_5fb2c26f7de6_14 e = .missing ↔ gap check_5fb2c26f7de6_14 e :=
  gap_iff check_5fb2c26f7de6_14 e
example : tests check_5fb2c26f7de6_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十一条（节选）　详细规划应当报同级规划主管部门备案。
登记备案要求
-/
def check_f0449ff03fe0_11 : Rule := ⟨"详细规划", none, "报同级规划主管部门", none, .register, "备案", ""⟩
theorem rule_f0449ff03fe0_11 (e : Evidence) :
    review check_f0449ff03fe0_11 e = .missing ↔ gap check_f0449ff03fe0_11 e :=
  gap_iff check_f0449ff03fe0_11 e
example : tests check_f0449ff03fe0_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
