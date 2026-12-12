import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十条（节选）　该变更对其他抵押权人产生不利影响的，还应当提交其他抵押权人书面同意材料与身份证明等材料。
报告报送要求
-/
def check_4b6702646b86_70 : Rule := ⟨"该变更对其他抵押权人产生不利影响的，还", none, "", none, .report, "提交", "其他抵押权人书面同意材料与身份证明等材料"⟩
theorem rule_4b6702646b86_70 (e : Evidence) :
    review check_4b6702646b86_70 e = .missing ↔ gap check_4b6702646b86_70 e :=
  gap_iff check_4b6702646b86_70 e
example : tests check_4b6702646b86_70 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第五十九条（节选）　常务委员会通过的地方性法规，应当依法报全国人民代表大会常务委员会和国务院备案。
登记备案要求
-/
def check_4ed353778875_59 : Rule := ⟨"常务委员会通过的地方性法规，", some "依法", "报全国人民代表大会常务委员会和国务院", none, .register, "备案", ""⟩
theorem rule_4ed353778875_59 (e : Evidence) :
    review check_4ed353778875_59 e = .missing ↔ gap check_4ed353778875_59 e :=
  gap_iff check_4ed353778875_59 e
example : tests check_4ed353778875_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第六十一条（节选）　常务委员会通过的关于接受辞职请求的决定，应当依法报省人民代表大会会议备案。
登记备案要求
-/
def check_4ed353778875_61 : Rule := ⟨"常务委员会通过的关于接受辞职请求的决定，", some "依法", "报省人民代表大会会议", none, .register, "备案", ""⟩
theorem rule_4ed353778875_61 (e : Evidence) :
    review check_4ed353778875_61 e = .missing ↔ gap check_4ed353778875_61 e :=
  gap_iff check_4ed353778875_61 e
example : tests check_4ed353778875_61 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第十九条（节选）　会议讨论情况和意见应当向主席团报告。
报告报送要求
-/
def check_294b2a91c307_19 : Rule := ⟨"会议讨论情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_294b2a91c307_19 (e : Evidence) :
    review check_294b2a91c307_19 e = .missing ↔ gap check_294b2a91c307_19 e :=
  gap_iff check_294b2a91c307_19 e
example : tests check_294b2a91c307_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三十七条（节选）　省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院应当向会议提出工作报告；
报告报送要求
-/
def check_294b2a91c307_37 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院", none, "向会议提出工作", none, .report, "报告", ""⟩
theorem rule_294b2a91c307_37 (e : Evidence) :
    review check_294b2a91c307_37 e = .missing ↔ gap check_294b2a91c307_37 e :=
  gap_iff check_294b2a91c307_37 e
example : tests check_294b2a91c307_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十七条（节选）　候选人的得票数，应当向代表公布。
公示公开要求
-/
def check_294b2a91c307_47 : Rule := ⟨"候选人的得票数，", none, "向代表", none, .publish, "公布", ""⟩
theorem rule_294b2a91c307_47 (e : Evidence) :
    review check_294b2a91c307_47 e = .missing ↔ gap check_294b2a91c307_47 e :=
  gap_iff check_294b2a91c307_47 e
example : tests check_294b2a91c307_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十条（节选）　罢免本省出席全国人民代表大会代表的决议，应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_294b2a91c307_50 : Rule := ⟨"罢免本省出席全国人民代表大会代表的决议，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_294b2a91c307_50 (e : Evidence) :
    review check_294b2a91c307_50 e = .missing ↔ gap check_294b2a91c307_50 e :=
  gap_iff check_294b2a91c307_50 e
example : tests check_294b2a91c307_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十三条（节选）　人民调解委员会在调解前，应当告知当事人人民调解的性质、原则和效力，
通知告知要求
-/
def check_1ea037ef26d3_23 : Rule := ⟨"人民调解委员会在调解前，", none, "", none, .notify, "告知", "当事人人民调解的性质、原则和效力"⟩
theorem rule_1ea037ef26d3_23 (e : Evidence) :
    review check_1ea037ef26d3_23 e = .missing ↔ gap check_1ea037ef26d3_23 e :=
  gap_iff check_1ea037ef26d3_23 e
example : tests check_1ea037ef26d3_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第十四条（节选）　企业每年应当向职工代表大会报告职工代表大会决议的执行情况。
报告报送要求
-/
def check_ae37a3ab3520_14 : Rule := ⟨"企业每年", none, "向职工代表大会", none, .report, "报告", "职工代表大会决议的执行情况"⟩
theorem rule_ae37a3ab3520_14 (e : Evidence) :
    review check_ae37a3ab3520_14 e = .missing ↔ gap check_ae37a3ab3520_14 e :=
  gap_iff check_ae37a3ab3520_14 e
example : tests check_ae37a3ab3520_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十五条（节选）　听证应当公开举行，
公示公开要求
-/
def check_b6b5b679d27a_35 : Rule := ⟨"听证", none, "", none, .publish, "公开", "举行"⟩
theorem rule_b6b5b679d27a_35 (e : Evidence) :
    review check_b6b5b679d27a_35 e = .missing ↔ gap check_b6b5b679d27a_35 e :=
  gap_iff check_b6b5b679d27a_35 e
example : tests check_b6b5b679d27a_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第五十条（节选）　专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_b6c8d2f959a6_50 : Rule := ⟨"专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_b6c8d2f959a6_50 (e : Evidence) :
    review check_b6c8d2f959a6_50 e = .missing ↔ gap check_b6c8d2f959a6_50 e :=
  gap_iff check_b6c8d2f959a6_50 e
example : tests check_b6c8d2f959a6_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八十七条（节选）　地方性法规施行满二年的，法规规定的省有关主管机关应当向常务委员会书面报告法规的实施情况。
报告报送要求
-/
def check_b6c8d2f959a6_87 : Rule := ⟨"地方性法规施行满二年的，法规规定的省有关主管机关", none, "向常务委员会", some "书面", .report, "报告", "法规的实施情况"⟩
theorem rule_b6c8d2f959a6_87 (e : Evidence) :
    review check_b6c8d2f959a6_87 e = .missing ↔ gap check_b6c8d2f959a6_87 e :=
  gap_iff check_b6c8d2f959a6_87 e
example : tests check_b6c8d2f959a6_87 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第四十五条（节选）　各级人民代表大会常务委员会向人民代表大会报告工作，应当报告备案审查工作的有关情况。
报告报送要求
-/
def check_9e5d8d8cfb92_45 : Rule := ⟨"各级人民代表大会常务委员会向人民代表大会报告工作，", none, "", none, .report, "报告", "备案审查工作的有关情况"⟩
theorem rule_9e5d8d8cfb92_45 (e : Evidence) :
    review check_9e5d8d8cfb92_45 e = .missing ↔ gap check_9e5d8d8cfb92_45 e :=
  gap_iff check_9e5d8d8cfb92_45 e
example : tests check_9e5d8d8cfb92_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十条（节选）　设区的市、县（市、区）人民政府开展土地管理监督检查情况，应当于每年年底前向上一级人民政府报告。
报告报送要求
-/
def check_9ab3ca9b6267_70 : Rule := ⟨"设区的市、县（市、区）人民政府开展土地管理监督检查情况，", none, "于每年年底前向上一级人民政府", none, .report, "报告", ""⟩
theorem rule_9ab3ca9b6267_70 (e : Evidence) :
    review check_9ab3ca9b6267_70 e = .missing ↔ gap check_9ab3ca9b6267_70 e :=
  gap_iff check_9ab3ca9b6267_70 e
example : tests check_9ab3ca9b6267_70 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十六条（节选）　风险管控效果评估报告、修复效果评估报告应当报生态环境、农业农村、林业等主管部门备案。
登记备案要求
-/
def check_0a2b1f5bf235_36 : Rule := ⟨"风险管控效果评估报告、修复效果评估报告", none, "报生态环境、农业农村、林业等主管部门", none, .register, "备案", ""⟩
theorem rule_0a2b1f5bf235_36 (e : Evidence) :
    review check_0a2b1f5bf235_36 e = .missing ↔ gap check_0a2b1f5bf235_36 e :=
  gap_iff check_0a2b1f5bf235_36 e
example : tests check_0a2b1f5bf235_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第十五条（节选）　地方志工作机构组织编纂地方志，应当公开听取社会公众的意见、建议。
公示公开要求
-/
def check_d1b8ff1eb0d5_15 : Rule := ⟨"地方志工作机构组织编纂地方志，", none, "", none, .publish, "公开", "听取社会公众的意见、建议"⟩
theorem rule_d1b8ff1eb0d5_15 (e : Evidence) :
    review check_d1b8ff1eb0d5_15 e = .missing ↔ gap check_d1b8ff1eb0d5_15 e :=
  gap_iff check_d1b8ff1eb0d5_15 e
example : tests check_d1b8ff1eb0d5_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第十六条（节选）　商品房预售广告应当载明商品房预售许可证的批准文号。
登记备案要求
-/
def check_6f9de4c4238f_16 : Rule := ⟨"商品房预售广告", none, "", none, .register, "载明", "商品房预售许可证的批准文号"⟩
theorem rule_6f9de4c4238f_16 (e : Evidence) :
    review check_6f9de4c4238f_16 e = .missing ↔ gap check_6f9de4c4238f_16 e :=
  gap_iff check_6f9de4c4238f_16 e
example : tests check_6f9de4c4238f_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第十九条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当依法公开大气环境质量、削减和控制重点大气污染物排放总量、污染源监督监测以及相关的行政许可、行政处罚等信息，
公示公开要求
-/
def check_30fd59594ff7_19 : Rule := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门，", some "依法", "", none, .publish, "公开", "大气环境质量、削减和控制重点大气污染物排放总量、污染源监督监测以及相关的行政许可、行政处罚等信息"⟩
theorem rule_30fd59594ff7_19 (e : Evidence) :
    review check_30fd59594ff7_19 e = .missing ↔ gap check_30fd59594ff7_19 e :=
  gap_iff check_30fd59594ff7_19 e
example : tests check_30fd59594ff7_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二十九条（节选）　宗教团体、宗教院校、宗教活动场所应当按照国家和省有关规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_35d9f85b351c_29 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照国家和省有关规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_35d9f85b351c_29 (e : Evidence) :
    review check_35d9f85b351c_29 e = .missing ↔ gap check_35d9f85b351c_29 e :=
  gap_iff check_35d9f85b351c_29 e
example : tests check_35d9f85b351c_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二十四条（节选）　对报告中提出的意见和建议的研究处理情况，有关机关、组织应当在交办之日起三个月内向代表和转交机关反馈。
通知告知要求
-/
def check_082aca1a2496_24 : Rule := ⟨"对报告中提出的意见和建议的研究处理情况，有关机关、组织", none, "在交办之日起三个月内向代表和转交机关", none, .notify, "反馈", ""⟩
theorem rule_082aca1a2496_24 (e : Evidence) :
    review check_082aca1a2496_24 e = .missing ↔ gap check_082aca1a2496_24 e :=
  gap_iff check_082aca1a2496_24 e
example : tests check_082aca1a2496_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十六条（节选）　用人单位的安全生产和保障职工职业健康情况应当通过职工代表大会等形式进行专题报告，
报告报送要求
-/
def check_7c677d2a6b44_16 : Rule := ⟨"用人单位的安全生产和保障职工职业健康情况", none, "通过职工代表大会等形式进行专题", none, .report, "报告", ""⟩
theorem rule_7c677d2a6b44_16 (e : Evidence) :
    review check_7c677d2a6b44_16 e = .missing ↔ gap check_7c677d2a6b44_16 e :=
  gap_iff check_7c677d2a6b44_16 e
example : tests check_7c677d2a6b44_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二十三条（节选）　广告经营者、广告发布者应当公布其收费标准和收费办法。
公示公开要求
-/
def check_48cf6f57df5d_23 : Rule := ⟨"广告经营者、广告发布者", none, "", none, .publish, "公布", "其收费标准和收费办法"⟩
theorem rule_48cf6f57df5d_23 (e : Evidence) :
    review check_48cf6f57df5d_23 e = .missing ↔ gap check_48cf6f57df5d_23 e :=
  gap_iff check_48cf6f57df5d_23 e
example : tests check_48cf6f57df5d_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第二十一条（节选）　设区的市、县（市、区）非物质文化遗产代表性项目名录应当报上一级文化主管部门备案。
登记备案要求
-/
def check_3790a84de09f_21 : Rule := ⟨"设区的市、县（市、区）非物质文化遗产代表性项目名录", none, "报上一级文化主管部门", none, .register, "备案", ""⟩
theorem rule_3790a84de09f_21 (e : Evidence) :
    review check_3790a84de09f_21 e = .missing ↔ gap check_3790a84de09f_21 e :=
  gap_iff check_3790a84de09f_21 e
example : tests check_3790a84de09f_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
