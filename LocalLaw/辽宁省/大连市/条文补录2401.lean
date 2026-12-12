import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第二十六条（节选）　市人民政府应当将合作创新区国有资产管理情况向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_45c98f39f27d_26 : Rule := ⟨"市人民政府", none, "将合作创新区国有资产管理情况向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_45c98f39f27d_26 (e : Evidence) :
    review check_45c98f39f27d_26 e = .missing ↔ gap check_45c98f39f27d_26 e :=
  gap_iff check_45c98f39f27d_26 e
example : tests check_45c98f39f27d_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第五十四条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_36c6976a8d08_54 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_36c6976a8d08_54 (e : Evidence) :
    review check_36c6976a8d08_54 e = .missing ↔ gap check_36c6976a8d08_54 e :=
  gap_iff check_36c6976a8d08_54 e
example : tests check_36c6976a8d08_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十五条（节选）　本市地方性法规、地方性法规解释、市政府规章应当依法报送备案。
报告报送要求
-/
def check_36c6976a8d08_85 : Rule := ⟨"本市地方性法规、地方性法规解释、市政府规章", some "依法", "", none, .report, "报送", "备案"⟩
theorem rule_36c6976a8d08_85 (e : Evidence) :
    review check_36c6976a8d08_85 e = .missing ↔ gap check_36c6976a8d08_85 e :=
  gap_iff check_36c6976a8d08_85 e
example : tests check_36c6976a8d08_85 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十七条（节选）　重大事项相关调研情况报告、论证报告、评估报告以及听证报告，应当印发市人大常委会会议，
文件送达要求
-/
def check_99d4e1d7223e_17 : Rule := ⟨"重大事项相关调研情况报告、论证报告、评估报告以及听证报告，", none, "", none, .deliver, "印发", "市人大常委会会议"⟩
theorem rule_99d4e1d7223e_17 (e : Evidence) :
    review check_99d4e1d7223e_17 e = .missing ↔ gap check_99d4e1d7223e_17 e :=
  gap_iff check_99d4e1d7223e_17 e
example : tests check_99d4e1d7223e_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第三十五条（节选）　水费交纳通知书应当载明抄录水表日期，
登记备案要求
-/
def check_eebe28fada6e_35 : Rule := ⟨"水费交纳通知书", none, "", none, .register, "载明", "抄录水表日期"⟩
theorem rule_eebe28fada6e_35 (e : Evidence) :
    review check_eebe28fada6e_35 e = .missing ↔ gap check_eebe28fada6e_35 e :=
  gap_iff check_eebe28fada6e_35 e
example : tests check_eebe28fada6e_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第十三条（节选）　历史建筑的批准情况，应当报送名城保护委员会。
报告报送要求
-/
def check_2028b2c6187d_13 : Rule := ⟨"历史建筑的批准情况，", none, "", none, .report, "报送", "名城保护委员会"⟩
theorem rule_2028b2c6187d_13 (e : Evidence) :
    review check_2028b2c6187d_13 e = .missing ↔ gap check_2028b2c6187d_13 e :=
  gap_iff check_2028b2c6187d_13 e
example : tests check_2028b2c6187d_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第十五条（节选）　调整后的保护名录应当向社会公布。
公示公开要求
-/
def check_2028b2c6187d_15 : Rule := ⟨"调整后的保护名录", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_2028b2c6187d_15 (e : Evidence) :
    review check_2028b2c6187d_15 e = .missing ↔ gap check_2028b2c6187d_15 e :=
  gap_iff check_2028b2c6187d_15 e
example : tests check_2028b2c6187d_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十条（节选）　经批准的保护规划，应当报送名城保护委员会。
报告报送要求
-/
def check_2028b2c6187d_20 : Rule := ⟨"经批准的保护规划，", none, "", none, .report, "报送", "名城保护委员会"⟩
theorem rule_2028b2c6187d_20 (e : Evidence) :
    review check_2028b2c6187d_20 e = .missing ↔ gap check_2028b2c6187d_20 e :=
  gap_iff check_2028b2c6187d_20 e
example : tests check_2028b2c6187d_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十一条（节选）　经批准的保护规划，应当报送名城保护委员会。
报告报送要求
-/
def check_2028b2c6187d_21 : Rule := ⟨"经批准的保护规划，", none, "", none, .report, "报送", "名城保护委员会"⟩
theorem rule_2028b2c6187d_21 (e : Evidence) :
    review check_2028b2c6187d_21 e = .missing ↔ gap check_2028b2c6187d_21 e :=
  gap_iff check_2028b2c6187d_21 e
example : tests check_2028b2c6187d_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十三条（节选）　经批准的保护规划，应当报送名城保护委员会。
报告报送要求
-/
def check_2028b2c6187d_23 : Rule := ⟨"经批准的保护规划，", none, "", none, .report, "报送", "名城保护委员会"⟩
theorem rule_2028b2c6187d_23 (e : Evidence) :
    review check_2028b2c6187d_23 e = .missing ↔ gap check_2028b2c6187d_23 e :=
  gap_iff check_2028b2c6187d_23 e
example : tests check_2028b2c6187d_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第十条（节选）　申请设立市场，应当向所在地工商行政管理部门申请企业（市场）名称登记。
登记备案要求
-/
def check_ba7d9dd75abb_10 : Rule := ⟨"申请设立市场，", none, "向所在地工商行政管理部门申请企业（市场）名称", none, .register, "登记", ""⟩
theorem rule_ba7d9dd75abb_10 (e : Evidence) :
    review check_ba7d9dd75abb_10 e = .missing ↔ gap check_ba7d9dd75abb_10 e :=
  gap_iff check_ba7d9dd75abb_10 e
example : tests check_ba7d9dd75abb_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第十一条（节选）　环境卫生主管部门对环境卫生维护责任区和责任人制度的实施情况进行指导、监督、检查，监督、检查情况应当向社会公布。
公示公开要求
-/
def check_48e1b85af5a7_11 : Rule := ⟨"环境卫生主管部门对环境卫生维护责任区和责任人制度的实施情况进行指导、监督、检查，监督、检查情况", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_48e1b85af5a7_11 (e : Evidence) :
    review check_48e1b85af5a7_11 e = .missing ↔ gap check_48e1b85af5a7_11 e :=
  gap_iff check_48e1b85af5a7_11 e
example : tests check_48e1b85af5a7_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第十二条（节选）　城市绿化工程设计方案应当报城市管理主管部门备案。
登记备案要求
-/
def check_a3e1d093d421_12 : Rule := ⟨"城市绿化工程设计方案", none, "报城市管理主管部门", none, .register, "备案", ""⟩
theorem rule_a3e1d093d421_12 (e : Evidence) :
    review check_a3e1d093d421_12 e = .missing ↔ gap check_a3e1d093d421_12 e :=
  gap_iff check_a3e1d093d421_12 e
example : tests check_a3e1d093d421_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十条（节选）　电力、邮电、公用、建筑、市政、路灯管理部门为保证管线的安全使用，需要修剪、截干、伐除树木时，各管线主管部门应当通知城市管理主管部门，
通知告知要求
-/
def check_a3e1d093d421_20 : Rule := ⟨"电力、邮电、公用、建筑、市政、路灯管理部门为保证管线的安全使用，需要修剪、截干、伐除树木时，各管线主管部门", none, "", none, .notify, "通知", "城市管理主管部门"⟩
theorem rule_a3e1d093d421_20 (e : Evidence) :
    review check_a3e1d093d421_20 e = .missing ↔ gap check_a3e1d093d421_20 e :=
  gap_iff check_a3e1d093d421_20 e
example : tests check_a3e1d093d421_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第九条（节选）　申请书应当载明申请人名称、用海项目、起止时间、位置、面积、坐标、用途、作业方式，
登记备案要求
-/
def check_b0d9c219fc9c_9 : Rule := ⟨"申请书", none, "", none, .register, "载明", "申请人名称、用海项目、起止时间、位置、面积、坐标、用途、作业方式"⟩
theorem rule_b0d9c219fc9c_9 (e : Evidence) :
    review check_b0d9c219fc9c_9 e = .missing ↔ gap check_b0d9c219fc9c_9 e :=
  gap_iff check_b0d9c219fc9c_9 e
example : tests check_b0d9c219fc9c_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第五十九条（节选）　市及区（市）县生态环境主管部门和其他负有环境保护监督管理职责的部门，应当依法公开环境信息、完善公众参与程序，
公示公开要求
-/
def check_320925f3caed_59 : Rule := ⟨"市及区（市）县生态环境主管部门和其他负有环境保护监督管理职责的部门，", some "依法", "", none, .publish, "公开", "环境信息、完善公众参与程序"⟩
theorem rule_320925f3caed_59 (e : Evidence) :
    review check_320925f3caed_59 e = .missing ↔ gap check_320925f3caed_59 e :=
  gap_iff check_320925f3caed_59 e
example : tests check_320925f3caed_59 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
