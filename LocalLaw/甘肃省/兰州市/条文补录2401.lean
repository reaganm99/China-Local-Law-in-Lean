import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第二十四条（节选）　发生事故，学校应当在二小时内向教育行政主管部门及有关部门报告；
报告报送要求
-/
def check_96a78d067c72_24 : Rule := ⟨"发生事故，学校", none, "在二小时内向教育行政主管部门及有关部门", none, .report, "报告", ""⟩
theorem rule_96a78d067c72_24 (e : Evidence) :
    review check_96a78d067c72_24 e = .missing ↔ gap check_96a78d067c72_24 e :=
  gap_iff check_96a78d067c72_24 e
example : tests check_96a78d067c72_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第三十二条（节选）　重大事故的处理结果，教育行政主管部门应当向同级人民政府和上一级教育行政主管部门报告。
报告报送要求
-/
def check_96a78d067c72_32 : Rule := ⟨"重大事故的处理结果，教育行政主管部门", none, "向同级人民政府和上一级教育行政主管部门", none, .report, "报告", ""⟩
theorem rule_96a78d067c72_32 (e : Evidence) :
    review check_96a78d067c72_32 e = .missing ↔ gap check_96a78d067c72_32 e :=
  gap_iff check_96a78d067c72_32 e
example : tests check_96a78d067c72_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第九条（节选）　征地安置协议和征地补偿标准及具体补偿费用数额，有关人民政府应当在相关范围内张榜公布。
公示公开要求
-/
def check_c5bd880177c3_9 : Rule := ⟨"征地安置协议和征地补偿标准及具体补偿费用数额，有关人民政府", none, "在相关范围内张榜", none, .publish, "公布", ""⟩
theorem rule_c5bd880177c3_9 (e : Evidence) :
    review check_c5bd880177c3_9 e = .missing ↔ gap check_c5bd880177c3_9 e :=
  gap_iff check_c5bd880177c3_9 e
example : tests check_c5bd880177c3_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十八条（节选）　养老服务机构应当将收费项目和标准等内容在收费场所显著位置进行公示，
公示公开要求
-/
def check_e0f019f0edb5_58 : Rule := ⟨"养老服务机构", none, "将收费项目和标准等内容在收费场所显著位置", some "进行", .publish, "公示", ""⟩
theorem rule_e0f019f0edb5_58 (e : Evidence) :
    review check_e0f019f0edb5_58 e = .missing ↔ gap check_e0f019f0edb5_58 e :=
  gap_iff check_e0f019f0edb5_58 e
example : tests check_e0f019f0edb5_58 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十六条（节选）　年度立法计划应当向社会公布，
公示公开要求
-/
def check_e40e3e9871ba_16 : Rule := ⟨"年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_e40e3e9871ba_16 (e : Evidence) :
    review check_e40e3e9871ba_16 e = .missing ↔ gap check_e40e3e9871ba_16 e :=
  gap_iff check_e40e3e9871ba_16 e
example : tests check_e40e3e9871ba_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第十条（节选）　公共汽车客运发展专项规划确定的公共汽车客运设施用地应当在控制性详细规划中预留和公布，
公示公开要求
-/
def check_22902c37acd9_10 : Rule := ⟨"公共汽车客运发展专项规划确定的公共汽车客运设施用地", none, "在控制性详细规划中预留和", none, .publish, "公布", ""⟩
theorem rule_22902c37acd9_10 (e : Evidence) :
    review check_22902c37acd9_10 e = .missing ↔ gap check_22902c37acd9_10 e :=
  gap_iff check_22902c37acd9_10 e
example : tests check_22902c37acd9_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十条（节选）　市生态环境主管部门、机构应当依法公开大气环境质量信息，
公示公开要求
-/
def check_50618bb65177_10 : Rule := ⟨"市生态环境主管部门、机构", some "依法", "", none, .publish, "公开", "大气环境质量信息"⟩
theorem rule_50618bb65177_10 (e : Evidence) :
    review check_50618bb65177_10 e = .missing ↔ gap check_50618bb65177_10 e :=
  gap_iff check_50618bb65177_10 e
example : tests check_50618bb65177_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十条（节选）　实行排污许可重点管理和其他法定的应当披露生态环境信息的企业事业单位和其他生产经营者，
公示公开要求
-/
def check_50618bb65177_20 : Rule := ⟨"实行排污许可重点管理和其他法定的", none, "", none, .publish, "披露", "生态环境信息的企业事业单位和其他生产经营者"⟩
theorem rule_50618bb65177_20 (e : Evidence) :
    review check_50618bb65177_20 e = .missing ↔ gap check_50618bb65177_20 e :=
  gap_iff check_50618bb65177_20 e
example : tests check_50618bb65177_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五十七条（节选）　市、县（区）住建部门应当依法将企业事业单位和其他生产经营者有关生态环境违法信息记入信用记录。
登记备案要求
-/
def check_50618bb65177_57 : Rule := ⟨"市、县（区）住建部门", some "依法", "将企业事业单位和其他生产经营者有关生态环境违法信息记入信用", none, .register, "记录", ""⟩
theorem rule_50618bb65177_57 (e : Evidence) :
    review check_50618bb65177_57 e = .missing ↔ gap check_50618bb65177_57 e :=
  gap_iff check_50618bb65177_57 e
example : tests check_50618bb65177_57 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
