import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十六条（节选）　质询案由主席团决定交受质询的机关，受质询的机关必须在会议期间答复。
通知告知要求
-/
def check_a5e50f10c443_16 : Rule := ⟨"质询案由主席团决定交受质询的机关，受质询的机关", none, "在会议期间", none, .notify, "答复", ""⟩
theorem rule_a5e50f10c443_16 (e : Evidence) :
    review check_a5e50f10c443_16 e = .missing ↔ gap check_a5e50f10c443_16 e :=
  gap_iff check_a5e50f10c443_16 e
example : tests check_a5e50f10c443_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第二十三条（节选）　每年年底前，常务委员会委员应当提交个人年度履职情况书面报告，
报告报送要求
-/
def check_f951edc41cab_23 : Rule := ⟨"每年年底前，常务委员会委员", none, "", none, .report, "提交", "个人年度履职情况书面报告"⟩
theorem rule_f951edc41cab_23 (e : Evidence) :
    review check_f951edc41cab_23 e = .missing ↔ gap check_f951edc41cab_23 e :=
  gap_iff check_f951edc41cab_23 e
example : tests check_f951edc41cab_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_812790524f39_20 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_812790524f39_20 (e : Evidence) :
    review check_812790524f39_20 e = .missing ↔ gap check_812790524f39_20 e :=
  gap_iff check_812790524f39_20 e
example : tests check_812790524f39_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十三条（节选）　会议期间应当向所在代表团报告，
报告报送要求
-/
def check_812790524f39_23 : Rule := ⟨"会议期间", none, "向所在代表团", none, .report, "报告", ""⟩
theorem rule_812790524f39_23 (e : Evidence) :
    review check_812790524f39_23 e = .missing ↔ gap check_812790524f39_23 e :=
  gap_iff check_812790524f39_23 e
example : tests check_812790524f39_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十条（节选）　涉及面广、办理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_812790524f39_40 : Rule := ⟨"涉及面广、办理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_812790524f39_40 (e : Evidence) :
    review check_812790524f39_40 e = .missing ↔ gap check_812790524f39_40 e :=
  gap_iff check_812790524f39_40 e
example : tests check_812790524f39_40 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十一条（节选）　省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院应当向会议提出工作报告，
报告报送要求
-/
def check_812790524f39_41 : Rule := ⟨"省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院", none, "向会议提出工作", none, .report, "报告", ""⟩
theorem rule_812790524f39_41 (e : Evidence) :
    review check_812790524f39_41 e = .missing ↔ gap check_812790524f39_41 e :=
  gap_iff check_812790524f39_41 e
example : tests check_812790524f39_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第六十九条（节选）　省人民代表大会通过的法规、决议、决定和主席团发布的公告，应当在《黑龙江省人民代表大会常务委员会公报》上公布，
公示公开要求
-/
def check_812790524f39_69 : Rule := ⟨"省人民代表大会通过的法规、决议、决定和主席团发布的公告，", none, "在《黑龙江省人民代表大会常务委员会公报》上", none, .publish, "公布", ""⟩
theorem rule_812790524f39_69 (e : Evidence) :
    review check_812790524f39_69 e = .missing ↔ gap check_812790524f39_69 e :=
  gap_iff check_812790524f39_69 e
example : tests check_812790524f39_69 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十二条（节选）　职工代表大会决议、决定的落实情况应当向下一次职工代表大会会议报告。
报告报送要求
-/
def check_6093593b1cdf_12 : Rule := ⟨"职工代表大会决议、决定的落实情况", none, "向下一次职工代表大会会议", none, .report, "报告", ""⟩
theorem rule_6093593b1cdf_12 (e : Evidence) :
    review check_6093593b1cdf_12 e = .missing ↔ gap check_6093593b1cdf_12 e :=
  gap_iff check_6093593b1cdf_12 e
example : tests check_6093593b1cdf_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第二十九条（节选）　物业管理委员会成员名单应当在物业管理区域显著位置公示。
公示公开要求
-/
def check_e2ed5c52b1e0_29 : Rule := ⟨"物业管理委员会成员名单", none, "在物业管理区域显著位置", none, .publish, "公示", ""⟩
theorem rule_e2ed5c52b1e0_29 (e : Evidence) :
    review check_e2ed5c52b1e0_29 e = .missing ↔ gap check_e2ed5c52b1e0_29 e :=
  gap_iff check_e2ed5c52b1e0_29 e
example : tests check_e2ed5c52b1e0_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第四十六条（节选）　景区应当公布景区主管部门核定的最大承载量，
公示公开要求
-/
def check_1d49744e4d96_46 : Rule := ⟨"景区", none, "", none, .publish, "公布", "景区主管部门核定的最大承载量"⟩
theorem rule_1d49744e4d96_46 (e : Evidence) :
    review check_1d49744e4d96_46 e = .missing ↔ gap check_1d49744e4d96_46 e :=
  gap_iff check_1d49744e4d96_46 e
example : tests check_1d49744e4d96_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十四条（节选）　农村公路建设项目的施工，应当报请县级以上地方人民政府交通运输主管部门批准。
报告报送要求
-/
def check_9f51e910a6a9_14 : Rule := ⟨"农村公路建设项目的施工，", none, "", none, .report, "报请", "县级以上地方人民政府交通运输主管部门批准"⟩
theorem rule_9f51e910a6a9_14 (e : Evidence) :
    review check_9f51e910a6a9_14 e = .missing ↔ gap check_9f51e910a6a9_14 e :=
  gap_iff check_9f51e910a6a9_14 e
example : tests check_9f51e910a6a9_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第二十条（节选）　从事农村可再生能源产品规模化生产经营的单位和个人，应当向所在地农业行政主管部门备案。
登记备案要求
-/
def check_fbffbd5cd8bd_20 : Rule := ⟨"从事农村可再生能源产品规模化生产经营的单位和个人，", none, "向所在地农业行政主管部门", none, .register, "备案", ""⟩
theorem rule_fbffbd5cd8bd_20 (e : Evidence) :
    review check_fbffbd5cd8bd_20 e = .missing ↔ gap check_fbffbd5cd8bd_20 e :=
  gap_iff check_fbffbd5cd8bd_20 e
example : tests check_fbffbd5cd8bd_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第十条（节选）　用人单位应当按照规定办理职工基本医疗保险登记，
登记备案要求
-/
def check_afcbd31cdcbd_10 : Rule := ⟨"用人单位", none, "按照规定办理职工基本医疗保险", none, .register, "登记", ""⟩
theorem rule_afcbd31cdcbd_10 (e : Evidence) :
    review check_afcbd31cdcbd_10 e = .missing ↔ gap check_afcbd31cdcbd_10 e :=
  gap_iff check_afcbd31cdcbd_10 e
example : tests check_afcbd31cdcbd_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第六条（节选）　县级以上文物和城乡规划主管部门应当公布举报方式，
公示公开要求
-/
def check_6a7768162515_6 : Rule := ⟨"县级以上文物和城乡规划主管部门", none, "", none, .publish, "公布", "举报方式"⟩
theorem rule_6a7768162515_6 (e : Evidence) :
    review check_6a7768162515_6 e = .missing ↔ gap check_6a7768162515_6 e :=
  gap_iff check_6a7768162515_6 e
example : tests check_6a7768162515_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十一条（节选）　选举委员会的组成人员被确定为正式代表候选人的，应当向县级人民代表大会常务委员会主任会议提出辞职报告，
报告报送要求
-/
def check_187968d4aeae_11 : Rule := ⟨"选举委员会的组成人员被确定为正式代表候选人的，", none, "向县级人民代表大会常务委员会主任会议提出辞职", none, .report, "报告", ""⟩
theorem rule_187968d4aeae_11 (e : Evidence) :
    review check_187968d4aeae_11 e = .missing ↔ gap check_187968d4aeae_11 e :=
  gap_iff check_187968d4aeae_11 e
example : tests check_187968d4aeae_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三十六条（节选）　实行凭选民证参加投票选举的，并应当发给选民证。
文件送达要求
-/
def check_187968d4aeae_36 : Rule := ⟨"实行凭选民证参加投票选举的，并", none, "", none, .deliver, "发给", "选民证"⟩
theorem rule_187968d4aeae_36 (e : Evidence) :
    review check_187968d4aeae_36 e = .missing ↔ gap check_187968d4aeae_36 e :=
  gap_iff check_187968d4aeae_36 e
example : tests check_187968d4aeae_36 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十一条（节选）　正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
公示公开要求
-/
def check_187968d4aeae_41 : Rule := ⟨"正式代表候选人名单及代表候选人的基本情况", none, "在选举日的七日以前", none, .publish, "公布", ""⟩
theorem rule_187968d4aeae_41 (e : Evidence) :
    review check_187968d4aeae_41 e = .missing ↔ gap check_187968d4aeae_41 e :=
  gap_iff check_187968d4aeae_41 e
example : tests check_187968d4aeae_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十九条（节选）　人大常委会讨论决定重大事项的情况，应当向本级人民代表大会报告。
报告报送要求
-/
def check_bfd7338bf585_19 : Rule := ⟨"人大常委会讨论决定重大事项的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_bfd7338bf585_19 (e : Evidence) :
    review check_bfd7338bf585_19 e = .missing ↔ gap check_bfd7338bf585_19 e :=
  gap_iff check_bfd7338bf585_19 e
example : tests check_bfd7338bf585_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第五十条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_84ad85b43a94_50 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_84ad85b43a94_50 (e : Evidence) :
    review check_84ad85b43a94_50 e = .missing ↔ gap check_84ad85b43a94_50 e :=
  gap_iff check_84ad85b43a94_50 e
example : tests check_84ad85b43a94_50 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第二十三条（节选）　重要地块的修建性详细规划应当报上级城乡规划主管部门备案。
登记备案要求
-/
def check_2f5df1a2147b_23 : Rule := ⟨"重要地块的修建性详细规划", none, "报上级城乡规划主管部门", none, .register, "备案", ""⟩
theorem rule_2f5df1a2147b_23 (e : Evidence) :
    review check_2f5df1a2147b_23 e = .missing ↔ gap check_2f5df1a2147b_23 e :=
  gap_iff check_2f5df1a2147b_23 e
example : tests check_2f5df1a2147b_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第十六条（节选）　燃气管理部门应当公布受理对燃气经营企业举报和投诉的监督电话。
公示公开要求
-/
def check_0a5e361c8c30_16 : Rule := ⟨"燃气管理部门", none, "", none, .publish, "公布", "受理对燃气经营企业举报和投诉的监督电话"⟩
theorem rule_0a5e361c8c30_16 (e : Evidence) :
    review check_0a5e361c8c30_16 e = .missing ↔ gap check_0a5e361c8c30_16 e :=
  gap_iff check_0a5e361c8c30_16 e
example : tests check_0a5e361c8c30_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第十一条（节选）　民政部门应当将宗教团体准予成立和注销登记的情况依法公告。
公示公开要求
-/
def check_38e54e2cbd06_11 : Rule := ⟨"民政部门", none, "将宗教团体准予成立和注销登记的情况", some "依法", .publish, "公告", ""⟩
theorem rule_38e54e2cbd06_11 (e : Evidence) :
    review check_38e54e2cbd06_11 e = .missing ↔ gap check_38e54e2cbd06_11 e :=
  gap_iff check_38e54e2cbd06_11 e
example : tests check_38e54e2cbd06_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第九条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_4c1bc09cc0a7_9 : Rule := ⟨"常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_4c1bc09cc0a7_9 (e : Evidence) :
    review check_4c1bc09cc0a7_9 e = .missing ↔ gap check_4c1bc09cc0a7_9 e :=
  gap_iff check_4c1bc09cc0a7_9 e
example : tests check_4c1bc09cc0a7_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第二十二条（节选）　对疑问、异议的公开答复应当在同一媒介、同一栏目发布。
公示公开要求
-/
def check_ad3088d52116_22 : Rule := ⟨"对疑问、异议的公开答复", none, "在同一媒介、同一栏目", none, .publish, "发布", ""⟩
theorem rule_ad3088d52116_22 (e : Evidence) :
    review check_ad3088d52116_22 e = .missing ↔ gap check_ad3088d52116_22 e :=
  gap_iff check_ad3088d52116_22 e
example : tests check_ad3088d52116_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五十五条（节选）　县级以上国家档案馆和机关、群团组织、国有企业事业单位应当向同级档案主管部门报送本单位年度档案工作情况。
报告报送要求
-/
def check_ed81c7c294a7_55 : Rule := ⟨"县级以上国家档案馆和机关、群团组织、国有企业事业单位", none, "向同级档案主管部门", none, .report, "报送", "本单位年度档案工作情况"⟩
theorem rule_ed81c7c294a7_55 (e : Evidence) :
    review check_ed81c7c294a7_55 e = .missing ↔ gap check_ed81c7c294a7_55 e :=
  gap_iff check_ed81c7c294a7_55 e
example : tests check_ed81c7c294a7_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第二十六条（节选）　生产建设项目开工建设十个工作日内，生产建设单位应当向水土保持方案审批机关书面报告开工信息。
报告报送要求
-/
def check_6a7349b3b443_26 : Rule := ⟨"生产建设项目开工建设十个工作日内，生产建设单位", none, "向水土保持方案审批机关", some "书面", .report, "报告", "开工信息"⟩
theorem rule_6a7349b3b443_26 (e : Evidence) :
    review check_6a7349b3b443_26 e = .missing ↔ gap check_6a7349b3b443_26 e :=
  gap_iff check_6a7349b3b443_26 e
example : tests check_6a7349b3b443_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_2c25f6946a96_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_2c25f6946a96_6 (e : Evidence) :
    review check_2c25f6946a96_6 e = .missing ↔ gap check_2c25f6946a96_6 e :=
  gap_iff check_2c25f6946a96_6 e
example : tests check_2c25f6946a96_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四十七条（节选）　抽查检验部门应当按照有关规定将抽查检验结果通过政务网站等途径向社会公布。
公示公开要求
-/
def check_5f56872ff003_47 : Rule := ⟨"抽查检验部门", none, "按照有关规定将抽查检验结果通过政务网站等途径", some "向社会", .publish, "公布", ""⟩
theorem rule_5f56872ff003_47 (e : Evidence) :
    review check_5f56872ff003_47 e = .missing ↔ gap check_5f56872ff003_47 e :=
  gap_iff check_5f56872ff003_47 e
example : tests check_5f56872ff003_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第十四条（节选）　勘查许可证有效期最长为３年，需要延长勘查工作时间的，应当在勘查许可证有效期届满的３０日前申请延续登记，
登记备案要求
-/
def check_0ec45ceee83f_14 : Rule := ⟨"勘查许可证有效期最长为３年，需要延长勘查工作时间的，", none, "在勘查许可证有效期届满的３０日前申请延续", none, .register, "登记", ""⟩
theorem rule_0ec45ceee83f_14 (e : Evidence) :
    review check_0ec45ceee83f_14 e = .missing ↔ gap check_0ec45ceee83f_14 e :=
  gap_iff check_0ec45ceee83f_14 e
example : tests check_0ec45ceee83f_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四十四条（节选）　书面申请的，申请书应当载明申请人和对方当事人的基本信息、调解请求及事实和理由、相关证据等内容。
登记备案要求
-/
def check_018ffe94b876_44 : Rule := ⟨"书面申请的，申请书", none, "", none, .register, "载明", "申请人和对方当事人的基本信息、调解请求及事实和理由、相关证据等内容"⟩
theorem rule_018ffe94b876_44 (e : Evidence) :
    review check_018ffe94b876_44 e = .missing ↔ gap check_018ffe94b876_44 e :=
  gap_iff check_018ffe94b876_44 e
example : tests check_018ffe94b876_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四十七条（节选）　当事人未签名的，调解员应当注明原因。
登记备案要求
-/
def check_018ffe94b876_47 : Rule := ⟨"当事人未签名的，调解员", none, "", none, .register, "注明", "原因"⟩
theorem rule_018ffe94b876_47 (e : Evidence) :
    review check_018ffe94b876_47 e = .missing ↔ gap check_018ffe94b876_47 e :=
  gap_iff check_018ffe94b876_47 e
example : tests check_018ffe94b876_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第四十九条（节选）　机动车驾驶员培训机构应当对经营类别、培训范围、收费项目和标准、教练员、教学场地、投诉举报电话等情况予以公示。
公示公开要求
-/
def check_12453068b92d_49 : Rule := ⟨"机动车驾驶员培训机构", none, "对经营类别、培训范围、收费项目和标准、教练员、教学场地、投诉举报电话等情况", some "予以", .publish, "公示", ""⟩
theorem rule_12453068b92d_49 (e : Evidence) :
    review check_12453068b92d_49 e = .missing ↔ gap check_12453068b92d_49 e :=
  gap_iff check_12453068b92d_49 e
example : tests check_12453068b92d_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第三十四条（节选）　较大的市的地震应急预案，还应当报国务院地震工作主管部门备案。
登记备案要求
-/
def check_8120980145dc_34 : Rule := ⟨"较大的市的地震应急预案，还", none, "报国务院地震工作主管部门", none, .register, "备案", ""⟩
theorem rule_8120980145dc_34 (e : Evidence) :
    review check_8120980145dc_34 e = .missing ↔ gap check_8120980145dc_34 e :=
  gap_iff check_8120980145dc_34 e
example : tests check_8120980145dc_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第八十六条（节选）　食品摊贩登记卡应当载明食品摊贩的姓名、摊位号、经营品种、经营方式（销售、制售）、联系方式、投诉电话等内容。
登记备案要求
-/
def check_0060519ef94d_86 : Rule := ⟨"食品摊贩登记卡", none, "", none, .register, "载明", "食品摊贩的姓名、摊位号、经营品种、经营方式（销售、制售）、联系方式、投诉电话等内容"⟩
theorem rule_0060519ef94d_86 (e : Evidence) :
    review check_0060519ef94d_86 e = .missing ↔ gap check_0060519ef94d_86 e :=
  gap_iff check_0060519ef94d_86 e
example : tests check_0060519ef94d_86 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第八条（节选）　政府还贷高速公路年度养护计划应当报有关部门批准,企业经营高速公路年度养护计划报省交通运输行政主管部门确定的高速公路管理机构备案。
登记备案要求
-/
def check_41a05fc83c29_8 : Rule := ⟨"政府还贷高速公路年度养护计划", none, "报有关部门批准,企业经营高速公路年度养护计划报省交通运输行政主管部门确定的高速公路管理机构", none, .register, "备案", ""⟩
theorem rule_41a05fc83c29_8 (e : Evidence) :
    review check_41a05fc83c29_8 e = .missing ↔ gap check_41a05fc83c29_8 e :=
  gap_iff check_41a05fc83c29_8 e
example : tests check_41a05fc83c29_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第六十二条（节选）　约谈情况应当向社会公开，
公示公开要求
-/
def check_66727f392d76_62 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_66727f392d76_62 (e : Evidence) :
    review check_66727f392d76_62 e = .missing ↔ gap check_66727f392d76_62 e :=
  gap_iff check_66727f392d76_62 e
example : tests check_66727f392d76_62 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
