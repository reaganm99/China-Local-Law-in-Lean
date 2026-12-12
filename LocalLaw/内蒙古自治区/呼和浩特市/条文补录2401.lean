import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第四十条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_6d9f1df4566d_40 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_6d9f1df4566d_40 (e : Evidence) :
    review check_6d9f1df4566d_40 e = .missing ↔ gap check_6d9f1df4566d_40 e :=
  gap_iff check_6d9f1df4566d_40 e
example : tests check_6d9f1df4566d_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三十一条（节选）　调查委员会应当向本级人民代表大会常务委员会提出调查报告。
报告报送要求
-/
def check_1e6d29cf4ee6_31 : Rule := ⟨"调查委员会", none, "向本级人民代表大会常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_1e6d29cf4ee6_31 (e : Evidence) :
    review check_1e6d29cf4ee6_31 e = .missing ↔ gap check_1e6d29cf4ee6_31 e :=
  gap_iff check_1e6d29cf4ee6_31 e
example : tests check_1e6d29cf4ee6_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第十九条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_c55ad1cb84af_19 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_c55ad1cb84af_19 (e : Evidence) :
    review check_c55ad1cb84af_19 e = .missing ↔ gap check_c55ad1cb84af_19 e :=
  gap_iff check_c55ad1cb84af_19 e
example : tests check_c55ad1cb84af_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第三十七条（节选）　市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院应当向会议提出工作报告，
报告报送要求
-/
def check_c55ad1cb84af_37 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院", none, "向会议提出工作", none, .report, "报告", ""⟩
theorem rule_c55ad1cb84af_37 (e : Evidence) :
    review check_c55ad1cb84af_37 e = .missing ↔ gap check_c55ad1cb84af_37 e :=
  gap_iff check_c55ad1cb84af_37 e
example : tests check_c55ad1cb84af_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四十一条（节选）　市人民代表大会每年举行会议的时候，市人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告，
报告报送要求
-/
def check_c55ad1cb84af_41 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民政府", none, "向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的", none, .report, "报告", ""⟩
theorem rule_c55ad1cb84af_41 (e : Evidence) :
    review check_c55ad1cb84af_41 e = .missing ↔ gap check_c55ad1cb84af_41 e :=
  gap_iff check_c55ad1cb84af_41 e
example : tests check_c55ad1cb84af_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第十八条（节选）　物业服务人应当将备案结果向业主公开。
公示公开要求
-/
def check_09efb66b2d87_18 : Rule := ⟨"物业服务人", none, "将备案结果向业主", none, .publish, "公开", ""⟩
theorem rule_09efb66b2d87_18 (e : Evidence) :
    review check_09efb66b2d87_18 e = .missing ↔ gap check_09efb66b2d87_18 e :=
  gap_iff check_09efb66b2d87_18 e
example : tests check_09efb66b2d87_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第二十六条（节选）　大型基础设施工程、重点地段标志性建筑物、公众关注且影响面广的重点项目，应当向社会公示。
公示公开要求
-/
def check_24cb41f81f3e_26 : Rule := ⟨"大型基础设施工程、重点地段标志性建筑物、公众关注且影响面广的重点项目，", none, "向社会", none, .publish, "公示", ""⟩
theorem rule_24cb41f81f3e_26 (e : Evidence) :
    review check_24cb41f81f3e_26 e = .missing ↔ gap check_24cb41f81f3e_26 e :=
  gap_iff check_24cb41f81f3e_26 e
example : tests check_24cb41f81f3e_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十三条（节选）　商品房预售广告应当载明《商品房预售许可证》的批准文号。
登记备案要求
-/
def check_fc7e751185bc_13 : Rule := ⟨"商品房预售广告", none, "", none, .register, "载明", "《商品房预售许可证》的批准文号"⟩
theorem rule_fc7e751185bc_13 (e : Evidence) :
    review check_fc7e751185bc_13 e = .missing ↔ gap check_fc7e751185bc_13 e :=
  gap_iff check_fc7e751185bc_13 e
example : tests check_fc7e751185bc_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第三十条（节选）　通过互联网渠道发布的房源信息还应当载明中介服务机构的名称、地址、资格等级证号，
登记备案要求
-/
def check_fc7e751185bc_30 : Rule := ⟨"通过互联网渠道发布的房源信息还", none, "", none, .register, "载明", "中介服务机构的名称、地址、资格等级证号"⟩
theorem rule_fc7e751185bc_30 (e : Evidence) :
    review check_fc7e751185bc_30 e = .missing ↔ gap check_fc7e751185bc_30 e :=
  gap_iff check_fc7e751185bc_30 e
example : tests check_fc7e751185bc_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第五条（节选）　市人民政府对本行政区域内大气环境质量改善目标和大气污染防治重点任务完成情况实施考核，考核结果应当向社会公开。
公示公开要求
-/
def check_27e40f54ab2c_5 : Rule := ⟨"市人民政府对本行政区域内大气环境质量改善目标和大气污染防治重点任务完成情况实施考核，考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_27e40f54ab2c_5 (e : Evidence) :
    review check_27e40f54ab2c_5 e = .missing ↔ gap check_27e40f54ab2c_5 e :=
  gap_iff check_27e40f54ab2c_5 e
example : tests check_27e40f54ab2c_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
