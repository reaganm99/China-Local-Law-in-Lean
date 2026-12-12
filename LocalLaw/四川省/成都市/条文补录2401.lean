import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第十六条（节选）　因特殊情况不能保证最低水位线的，有关单位和个人应当通知养殖生产者及时采取补救措施，
通知告知要求
-/
def check_10943c2a2fd2_16 : Rule := ⟨"因特殊情况不能保证最低水位线的，有关单位和个人", none, "", none, .notify, "通知", "养殖生产者及时采取补救措施"⟩
theorem rule_10943c2a2fd2_16 (e : Evidence) :
    review check_10943c2a2fd2_16 e = .missing ↔ gap check_10943c2a2fd2_16 e :=
  gap_iff check_10943c2a2fd2_16 e
example : tests check_10943c2a2fd2_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第二十二条（节选）　市人大常委会任命的人员，在就职时应当公开进行宪法宣誓。
公示公开要求
-/
def check_fd803b1c39d5_22 : Rule := ⟨"市人大常委会任命的人员，在就职时", none, "", none, .publish, "公开", "进行宪法宣誓"⟩
theorem rule_fd803b1c39d5_22 (e : Evidence) :
    review check_fd803b1c39d5_22 e = .missing ↔ gap check_fd803b1c39d5_22 e :=
  gap_iff check_fd803b1c39d5_22 e
example : tests check_fd803b1c39d5_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第二十五条（节选）　在市人民代表大会闭会期间，市人大常委会认为市中级人民法院院长需要撤换的，应当报请省人大常委会批准。
报告报送要求
-/
def check_fd803b1c39d5_25 : Rule := ⟨"在市人民代表大会闭会期间，市人大常委会认为市中级人民法院院长需要撤换的，", none, "", none, .report, "报请", "省人大常委会批准"⟩
theorem rule_fd803b1c39d5_25 (e : Evidence) :
    review check_fd803b1c39d5_25 e = .missing ↔ gap check_fd803b1c39d5_25 e :=
  gap_iff check_fd803b1c39d5_25 e
example : tests check_fd803b1c39d5_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三十条（节选）　市人大常委会作出的撤销职务的决定，应当通知提案人。
通知告知要求
-/
def check_fd803b1c39d5_30 : Rule := ⟨"市人大常委会作出的撤销职务的决定，", none, "", none, .notify, "通知", "提案人"⟩
theorem rule_fd803b1c39d5_30 (e : Evidence) :
    review check_fd803b1c39d5_30 e = .missing ↔ gap check_fd803b1c39d5_30 e :=
  gap_iff check_fd803b1c39d5_30 e
example : tests check_fd803b1c39d5_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第二十五条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_13842227fe27_25 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_13842227fe27_25 (e : Evidence) :
    review check_13842227fe27_25 e = .missing ↔ gap check_13842227fe27_25 e :=
  gap_iff check_13842227fe27_25 e
example : tests check_13842227fe27_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十三条（节选）　城乡规划主管部门应当公开城乡规划信息，
公示公开要求
-/
def check_e8fa2328d344_13 : Rule := ⟨"城乡规划主管部门", none, "", none, .publish, "公开", "城乡规划信息"⟩
theorem rule_e8fa2328d344_13 (e : Evidence) :
    review check_e8fa2328d344_13 e = .missing ↔ gap check_e8fa2328d344_13 e :=
  gap_iff check_e8fa2328d344_13 e
example : tests check_e8fa2328d344_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十五条（节选）　总体规划的组织编制机关，应当将城市总体规划实施的年度评估情况纳入本级人民政府年度工作报告，
报告报送要求
-/
def check_e8fa2328d344_25 : Rule := ⟨"总体规划的组织编制机关，", none, "将城市总体规划实施的年度评估情况纳入本级人民政府年度工作", none, .report, "报告", ""⟩
theorem rule_e8fa2328d344_25 (e : Evidence) :
    review check_e8fa2328d344_25 e = .missing ↔ gap check_e8fa2328d344_25 e :=
  gap_iff check_e8fa2328d344_25 e
example : tests check_e8fa2328d344_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五十七条（节选）　不动产登记应当按照建设工程规划许可证及其附图和附件、乡村建设规划许可证、建设工程规划核实意见书、乡村建设规划核实意见书载明的用途予以登记。
登记备案要求
-/
def check_e8fa2328d344_57 : Rule := ⟨"不动产登记", none, "按照建设工程规划许可证及其附图和附件、乡村建设规划许可证、建设工程规划核实意见书、乡村建设规划核实意见书载明的用途", some "予以", .register, "登记", ""⟩
theorem rule_e8fa2328d344_57 (e : Evidence) :
    review check_e8fa2328d344_57 e = .missing ↔ gap check_e8fa2328d344_57 e :=
  gap_iff check_e8fa2328d344_57 e
example : tests check_e8fa2328d344_57 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第十三条（节选）　约定共同管辖应当向市城市管理综合行政执法部门和同级人民政府备案。
登记备案要求
-/
def check_0828bd8d83dc_13 : Rule := ⟨"约定共同管辖", none, "向市城市管理综合行政执法部门和同级人民政府", none, .register, "备案", ""⟩
theorem rule_0828bd8d83dc_13 (e : Evidence) :
    review check_0828bd8d83dc_13 e = .missing ↔ gap check_0828bd8d83dc_13 e :=
  gap_iff check_0828bd8d83dc_13 e
example : tests check_0828bd8d83dc_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第十六条（节选）　本市因大气环境质量限期达标规划、重污染天气应急等对排污许可有更严格要求的，应当在排污许可证中载明，
登记备案要求
-/
def check_e5d34c41c2db_16 : Rule := ⟨"本市因大气环境质量限期达标规划、重污染天气应急等对排污许可有更严格要求的，", none, "在排污许可证中", none, .register, "载明", ""⟩
theorem rule_e5d34c41c2db_16 (e : Evidence) :
    review check_e5d34c41c2db_16 e = .missing ↔ gap check_e5d34c41c2db_16 e :=
  gap_iff check_e5d34c41c2db_16 e
example : tests check_e5d34c41c2db_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第十条（节选）　规划、城市管理和交通运输行政主管部门应当公开户外广告设置规划、户外广告和招牌设置技术规范，
公示公开要求
-/
def check_1d3a7abe210d_10 : Rule := ⟨"规划、城市管理和交通运输行政主管部门", none, "", none, .publish, "公开", "户外广告设置规划、户外广告和招牌设置技术规范"⟩
theorem rule_1d3a7abe210d_10 (e : Evidence) :
    review check_1d3a7abe210d_10 e = .missing ↔ gap check_1d3a7abe210d_10 e :=
  gap_iff check_1d3a7abe210d_10 e
example : tests check_1d3a7abe210d_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第十五条（节选）　因水环境质量限期达标规划、特别排放限值要求等对排污许可有更严格要求的，生态环境主管部门应当在排污许可证中载明，
登记备案要求
-/
def check_709a0cf85ff7_15 : Rule := ⟨"因水环境质量限期达标规划、特别排放限值要求等对排污许可有更严格要求的，生态环境主管部门", none, "在排污许可证中", none, .register, "载明", ""⟩
theorem rule_709a0cf85ff7_15 (e : Evidence) :
    review check_709a0cf85ff7_15 e = .missing ↔ gap check_709a0cf85ff7_15 e :=
  gap_iff check_709a0cf85ff7_15 e
example : tests check_709a0cf85ff7_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第八条（节选）　国家机关、事业单位、社会团体和大中型企业应当将本单位法制宣传教育计划报送所在地司法行政主管部门备案。
登记备案要求
-/
def check_f7b7ac4345d5_8 : Rule := ⟨"国家机关、事业单位、社会团体和大中型企业", none, "将本单位法制宣传教育计划报送所在地司法行政主管部门", none, .register, "备案", ""⟩
theorem rule_f7b7ac4345d5_8 (e : Evidence) :
    review check_f7b7ac4345d5_8 e = .missing ↔ gap check_f7b7ac4345d5_8 e :=
  gap_iff check_f7b7ac4345d5_8 e
example : tests check_f7b7ac4345d5_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
