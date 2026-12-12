import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第九条（节选）　集中审批部门应当将行政审批的事项、依据、条件、数量、程序、期限、需提交的申请材料、申请书示范文本等内容在政务服务窗口和网站公示。
公示公开要求
-/
def check_674456536423_9 : Rule := ⟨"集中审批部门", none, "将行政审批的事项、依据、条件、数量、程序、期限、需提交的申请材料、申请书示范文本等内容在政务服务窗口和网站", none, .publish, "公示", ""⟩
theorem rule_674456536423_9 (e : Evidence) :
    review check_674456536423_9 e = .missing ↔ gap check_674456536423_9 e :=
  gap_iff check_674456536423_9 e
example : tests check_674456536423_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第二十七条（节选）　对代表团提出的建议、批评和意见，应当答复代表团的每位代表和相关设区的市人民代表大会常务委员会。
通知告知要求
-/
def check_3cdd77cc9c63_27 : Rule := ⟨"对代表团提出的建议、批评和意见，", none, "", none, .notify, "答复", "代表团的每位代表和相关设区的市人民代表大会常务委员会"⟩
theorem rule_3cdd77cc9c63_27 (e : Evidence) :
    review check_3cdd77cc9c63_27 e = .missing ↔ gap check_3cdd77cc9c63_27 e :=
  gap_iff check_3cdd77cc9c63_27 e
example : tests check_3cdd77cc9c63_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第二十八条（节选）　情况复杂确实不能按时答复代表的，应当向交办机构说明理由，
通知告知要求
-/
def check_3cdd77cc9c63_28 : Rule := ⟨"情况复杂确实不能按时答复代表的，", none, "向交办机构", none, .notify, "说明理由", ""⟩
theorem rule_3cdd77cc9c63_28 (e : Evidence) :
    review check_3cdd77cc9c63_28 e = .missing ↔ gap check_3cdd77cc9c63_28 e :=
  gap_iff check_3cdd77cc9c63_28 e
example : tests check_3cdd77cc9c63_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十四条（节选）　在省人民代表大会闭会期间，常务委员会认为省高级人民法院院长需要撤换的，应当报请全国人民代表大会常务委员会批准；
报告报送要求
-/
def check_8e9e37f1adf5_34 : Rule := ⟨"在省人民代表大会闭会期间，常务委员会认为省高级人民法院院长需要撤换的，", none, "", none, .report, "报请", "全国人民代表大会常务委员会批准"⟩
theorem rule_8e9e37f1adf5_34 (e : Evidence) :
    review check_8e9e37f1adf5_34 e = .missing ↔ gap check_8e9e37f1adf5_34 e :=
  gap_iff check_8e9e37f1adf5_34 e
example : tests check_8e9e37f1adf5_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第十七条（节选）　常委会组成人员应当在每年12月底前向省人大常委会提交书面述职报告。
报告报送要求
-/
def check_a752b9a72230_17 : Rule := ⟨"常委会组成人员", none, "在每年12月底前向省人大常委会提交书面述职", none, .report, "报告", ""⟩
theorem rule_a752b9a72230_17 (e : Evidence) :
    review check_a752b9a72230_17 e = .missing ↔ gap check_a752b9a72230_17 e :=
  gap_iff check_a752b9a72230_17 e
example : tests check_a752b9a72230_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十八条（节选）　有关机关应当在三个月内将研究处理情况向常务委员会提出书面报告，
报告报送要求
-/
def check_b7c33371cae0_38 : Rule := ⟨"有关机关", none, "在三个月内将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_b7c33371cae0_38 (e : Evidence) :
    review check_b7c33371cae0_38 e = .missing ↔ gap check_b7c33371cae0_38 e :=
  gap_iff check_b7c33371cae0_38 e
example : tests check_b7c33371cae0_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十六条（节选）　代表大会举行会议时，省人民政府应当向会议提出关于本年度国民经济和社会发展计划及上一年度计划执行情况的报告、关于本年度财政预算及上一年度预算执行情况的报告，
报告报送要求
-/
def check_0e2a86c0d302_36 : Rule := ⟨"代表大会举行会议时，省人民政府", none, "向会议提出关于本年度国民经济和社会发展计划及上一年度计划执行情况的报告、关于本年度财政预算及上一年度预算执行情况的", none, .report, "报告", ""⟩
theorem rule_0e2a86c0d302_36 (e : Evidence) :
    review check_0e2a86c0d302_36 e = .missing ↔ gap check_0e2a86c0d302_36 e :=
  gap_iff check_0e2a86c0d302_36 e
example : tests check_0e2a86c0d302_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十二条（节选）　代表大会罢免由本省选举的全国人民代表大会代表的决议，应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_0e2a86c0d302_52 : Rule := ⟨"代表大会罢免由本省选举的全国人民代表大会代表的决议，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_0e2a86c0d302_52 (e : Evidence) :
    review check_0e2a86c0d302_52 e = .missing ↔ gap check_0e2a86c0d302_52 e :=
  gap_iff check_0e2a86c0d302_52 e
example : tests check_0e2a86c0d302_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第十七条（节选）　省、设区的市人民政府及其部门依照地方性法规的要求，对专门事项作出的配套规范性文件，应当报送法规制定机关备案。
登记备案要求
-/
def check_53cb005f1437_17 : Rule := ⟨"省、设区的市人民政府及其部门依照地方性法规的要求，对专门事项作出的配套规范性文件，", none, "报送法规制定机关", none, .register, "备案", ""⟩
theorem rule_53cb005f1437_17 (e : Evidence) :
    review check_53cb005f1437_17 e = .missing ↔ gap check_53cb005f1437_17 e :=
  gap_iff check_53cb005f1437_17 e
example : tests check_53cb005f1437_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第三十六条（节选）　正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
公示公开要求
-/
def check_4d4f4eb0ccae_36 : Rule := ⟨"正式代表候选人名单及代表候选人的基本情况", none, "在选举日的七日以前", none, .publish, "公布", ""⟩
theorem rule_4d4f4eb0ccae_36 (e : Evidence) :
    review check_4d4f4eb0ccae_36 e = .missing ↔ gap check_4d4f4eb0ccae_36 e :=
  gap_iff check_4d4f4eb0ccae_36 e
example : tests check_4d4f4eb0ccae_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第十六条（节选）　地方志书、地方综合年鉴、地情文献及其资料应当向社会公开。
公示公开要求
-/
def check_9b2b97be4d2e_16 : Rule := ⟨"地方志书、地方综合年鉴、地情文献及其资料", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_9b2b97be4d2e_16 (e : Evidence) :
    review check_9b2b97be4d2e_16 e = .missing ↔ gap check_9b2b97be4d2e_16 e :=
  gap_iff check_9b2b97be4d2e_16 e
example : tests check_9b2b97be4d2e_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十五条（节选）　常务委员会会议对法规草案的审议意见，应当印发省人民代表大会会议。
文件送达要求
-/
def check_5801dd930fe3_25 : Rule := ⟨"常务委员会会议对法规草案的审议意见，", none, "", none, .deliver, "印发", "省人民代表大会会议"⟩
theorem rule_5801dd930fe3_25 (e : Evidence) :
    review check_5801dd930fe3_25 e = .missing ↔ gap check_5801dd930fe3_25 e :=
  gap_iff check_5801dd930fe3_25 e
example : tests check_5801dd930fe3_25 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第八十四条（节选）　设区的市的人民代表大会常务委员会对法规作出的立法解释，应当报省人民代表大会常务委员会备案。
登记备案要求
-/
def check_5801dd930fe3_84 : Rule := ⟨"设区的市的人民代表大会常务委员会对法规作出的立法解释，", none, "报省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_5801dd930fe3_84 (e : Evidence) :
    review check_5801dd930fe3_84 e = .missing ↔ gap check_5801dd930fe3_84 e :=
  gap_iff check_5801dd930fe3_84 e
example : tests check_5801dd930fe3_84 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九十八条（节选）　公布法规的公告，应当载明该法规的制定机关、通过和施行日期；
登记备案要求
-/
def check_5801dd930fe3_98 : Rule := ⟨"公布法规的公告，", none, "", none, .register, "载明", "该法规的制定机关、通过和施行日期"⟩
theorem rule_5801dd930fe3_98 (e : Evidence) :
    review check_5801dd930fe3_98 e = .missing ↔ gap check_5801dd930fe3_98 e :=
  gap_iff check_5801dd930fe3_98 e
example : tests check_5801dd930fe3_98 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十六条（节选）　商品房销售广告应当载明房地产开发企业名称、商品房价格、环境、质量、交付使用日期等内容。
登记备案要求
-/
def check_f9c337ff9d6b_16 : Rule := ⟨"商品房销售广告", none, "", none, .register, "载明", "房地产开发企业名称、商品房价格、环境、质量、交付使用日期等内容"⟩
theorem rule_f9c337ff9d6b_16 (e : Evidence) :
    review check_f9c337ff9d6b_16 e = .missing ↔ gap check_f9c337ff9d6b_16 e :=
  gap_iff check_f9c337ff9d6b_16 e
example : tests check_f9c337ff9d6b_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十七条（节选）　对报告中提出的意见和建议的研究处理情况，有关机关、组织应当在三个月内向代表反馈。
通知告知要求
-/
def check_7c3410b654ad_27 : Rule := ⟨"对报告中提出的意见和建议的研究处理情况，有关机关、组织", none, "在三个月内向代表", none, .notify, "反馈", ""⟩
theorem rule_7c3410b654ad_27 (e : Evidence) :
    review check_7c3410b654ad_27 e = .missing ↔ gap check_7c3410b654ad_27 e :=
  gap_iff check_7c3410b654ad_27 e
example : tests check_7c3410b654ad_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二十条（节选）　民办学校的招生简章和广告应当载明学校的名称、性质、办学层次、专业设置、办学形式、办学地点、证书颁发、收费项目和标准等内容。
登记备案要求
-/
def check_047247a013ef_20 : Rule := ⟨"民办学校的招生简章和广告", none, "", none, .register, "载明", "学校的名称、性质、办学层次、专业设置、办学形式、办学地点、证书颁发、收费项目和标准等内容"⟩
theorem rule_047247a013ef_20 (e : Evidence) :
    review check_047247a013ef_20 e = .missing ↔ gap check_047247a013ef_20 e :=
  gap_iff check_047247a013ef_20 e
example : tests check_047247a013ef_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第七条（节选）　监督检查记录应当向社会公布。
公示公开要求
-/
def check_b38087747f40_7 : Rule := ⟨"监督检查记录", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_b38087747f40_7 (e : Evidence) :
    review check_b38087747f40_7 e = .missing ↔ gap check_b38087747f40_7 e :=
  gap_iff check_b38087747f40_7 e
example : tests check_b38087747f40_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第十二条（节选）　志愿服务组织招募志愿者，应当公告志愿服务项目和志愿者的条件、招募人数、服务内容以及在志愿服务过程中可能发生的风险等信息。
公示公开要求
-/
def check_ff656b7e3f30_12 : Rule := ⟨"志愿服务组织招募志愿者，", none, "", none, .publish, "公告", "志愿服务项目和志愿者的条件、招募人数、服务内容以及在志愿服务过程中可能发生的风险等信息"⟩
theorem rule_ff656b7e3f30_12 (e : Evidence) :
    review check_ff656b7e3f30_12 e = .missing ↔ gap check_ff656b7e3f30_12 e :=
  gap_iff check_ff656b7e3f30_12 e
example : tests check_ff656b7e3f30_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第十七条（节选）　授权情况应当报送政务信息管理部门备案。
登记备案要求
-/
def check_85f02f3fc469_17 : Rule := ⟨"授权情况", none, "报送政务信息管理部门", none, .register, "备案", ""⟩
theorem rule_85f02f3fc469_17 (e : Evidence) :
    review check_85f02f3fc469_17 e = .missing ↔ gap check_85f02f3fc469_17 e :=
  gap_iff check_85f02f3fc469_17 e
example : tests check_85f02f3fc469_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第八条（节选）　督学的姓名、联系方式和督导事项等信息，应当在学校门口醒目位置向社会公布。
公示公开要求
-/
def check_27bb3d4d71c2_8 : Rule := ⟨"督学的姓名、联系方式和督导事项等信息，", none, "在学校门口醒目位置", some "向社会", .publish, "公布", ""⟩
theorem rule_27bb3d4d71c2_8 (e : Evidence) :
    review check_27bb3d4d71c2_8 e = .missing ↔ gap check_27bb3d4d71c2_8 e :=
  gap_iff check_27bb3d4d71c2_8 e
example : tests check_27bb3d4d71c2_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第十一条（节选）　从省外同一适宜生态区的地域引种林木良种的，引种者应当将引种的品种和区域报省林业和草原主管部门备案。
登记备案要求
-/
def check_a376b6d26471_11 : Rule := ⟨"从省外同一适宜生态区的地域引种林木良种的，引种者", none, "将引种的品种和区域报省林业和草原主管部门", none, .register, "备案", ""⟩
theorem rule_a376b6d26471_11 (e : Evidence) :
    review check_a376b6d26471_11 e = .missing ↔ gap check_a376b6d26471_11 e :=
  gap_iff check_a376b6d26471_11 e
example : tests check_a376b6d26471_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第二十九条（节选）　下级档案主管部门应当向上级档案主管部门报送本行政区域年度档案工作情况。
报告报送要求
-/
def check_41982529919a_29 : Rule := ⟨"下级档案主管部门", none, "向上级档案主管部门", none, .report, "报送", "本行政区域年度档案工作情况"⟩
theorem rule_41982529919a_29 (e : Evidence) :
    review check_41982529919a_29 e = .missing ↔ gap check_41982529919a_29 e :=
  gap_iff check_41982529919a_29 e
example : tests check_41982529919a_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第四十九条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_13905b1b4cad_49 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_13905b1b4cad_49 (e : Evidence) :
    review check_13905b1b4cad_49 e = .missing ↔ gap check_13905b1b4cad_49 e :=
  gap_iff check_13905b1b4cad_49 e
example : tests check_13905b1b4cad_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第三十五条（节选）　取用水计划指标应当公开透明，
公示公开要求
-/
def check_1afa8a0a96d5_35 : Rule := ⟨"取用水计划指标", none, "", none, .publish, "公开", "透明"⟩
theorem rule_1afa8a0a96d5_35 (e : Evidence) :
    review check_1afa8a0a96d5_35 e = .missing ↔ gap check_1afa8a0a96d5_35 e :=
  gap_iff check_1afa8a0a96d5_35 e
example : tests check_1afa8a0a96d5_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第二十五条（节选）　申请设立省级湿地公园，应当提交申请文件、申报书和影像资料。
报告报送要求
-/
def check_fc7b5e9e58a3_25 : Rule := ⟨"申请设立省级湿地公园，", none, "", none, .report, "提交", "申请文件、申报书和影像资料"⟩
theorem rule_fc7b5e9e58a3_25 (e : Evidence) :
    review check_fc7b5e9e58a3_25 e = .missing ↔ gap check_fc7b5e9e58a3_25 e :=
  gap_iff check_fc7b5e9e58a3_25 e
example : tests check_fc7b5e9e58a3_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第二十二条（节选）　审计结果应当在物业服务区域内显著位置公示。
公示公开要求
-/
def check_17b1f4937134_22 : Rule := ⟨"审计结果", none, "在物业服务区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_17b1f4937134_22 (e : Evidence) :
    review check_17b1f4937134_22 e = .missing ↔ gap check_17b1f4937134_22 e :=
  gap_iff check_17b1f4937134_22 e
example : tests check_17b1f4937134_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第二十五条（节选）　依法确定的重点排污单位名录，应当向社会公布。
公示公开要求
-/
def check_56943767deaf_25 : Rule := ⟨"依法确定的重点排污单位名录，", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_56943767deaf_25 (e : Evidence) :
    review check_56943767deaf_25 e = .missing ↔ gap check_56943767deaf_25 e :=
  gap_iff check_56943767deaf_25 e
example : tests check_56943767deaf_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第三十四条（节选）　参加政府采购和招标投标、政府资金扶持、政府投资项目、表彰奖励评选等活动的单位和个人，应当向有关主管部门提交未侵犯他人知识产权的书面承诺。
报告报送要求
-/
def check_89a4654f3225_34 : Rule := ⟨"参加政府采购和招标投标、政府资金扶持、政府投资项目、表彰奖励评选等活动的单位和个人，", none, "向有关主管部门", none, .report, "提交", "未侵犯他人知识产权的书面承诺"⟩
theorem rule_89a4654f3225_34 (e : Evidence) :
    review check_89a4654f3225_34 e = .missing ↔ gap check_89a4654f3225_34 e :=
  gap_iff check_89a4654f3225_34 e
example : tests check_89a4654f3225_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第八条（节选）　私营企业工会的建立应当依法报请上一级工会批准。
报告报送要求
-/
def check_8ebf19f43179_8 : Rule := ⟨"私营企业工会的建立", some "依法", "", none, .report, "报请", "上一级工会批准"⟩
theorem rule_8ebf19f43179_8 (e : Evidence) :
    review check_8ebf19f43179_8 e = .missing ↔ gap check_8ebf19f43179_8 e :=
  gap_iff check_8ebf19f43179_8 e
example : tests check_8ebf19f43179_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第十三条（节选）　红色文化遗址保护名录应当载明红色文化遗址的名称、类型、产权归属、文化内涵、历史价值、地理坐标、四至、面积及相应的界址地形图等内容。
登记备案要求
-/
def check_22c37e5f6dd7_13 : Rule := ⟨"红色文化遗址保护名录", none, "", none, .register, "载明", "红色文化遗址的名称、类型、产权归属、文化内涵、历史价值、地理坐标、四至、面积及相应的界址地形图等内容"⟩
theorem rule_22c37e5f6dd7_13 (e : Evidence) :
    review check_22c37e5f6dd7_13 e = .missing ↔ gap check_22c37e5f6dd7_13 e :=
  gap_iff check_22c37e5f6dd7_13 e
example : tests check_22c37e5f6dd7_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第十三条（节选）　辅警招聘时应当发布公告。
公示公开要求
-/
def check_ffd170fc038b_13 : Rule := ⟨"辅警招聘时", none, "", none, .publish, "发布", "公告"⟩
theorem rule_ffd170fc038b_13 (e : Evidence) :
    review check_ffd170fc038b_13 e = .missing ↔ gap check_ffd170fc038b_13 e :=
  gap_iff check_ffd170fc038b_13 e
example : tests check_ffd170fc038b_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第十九条（节选）　县级以上人民代表大会应当在每年第一季度审查预算草案和上一年度预算执行情况的报告，
报告报送要求
-/
def check_b4b156ea0d40_19 : Rule := ⟨"县级以上人民代表大会", none, "在每年第一季度审查预算草案和上一年度预算执行情况的", none, .report, "报告", ""⟩
theorem rule_b4b156ea0d40_19 (e : Evidence) :
    review check_b4b156ea0d40_19 e = .missing ↔ gap check_b4b156ea0d40_19 e :=
  gap_iff check_b4b156ea0d40_19 e
example : tests check_b4b156ea0d40_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第二十五条（节选）　县（市、区）人民政府市场监督管理部门应当记录备案信息，
登记备案要求
-/
def check_e87f9fb5337d_25 : Rule := ⟨"县（市、区）人民政府市场监督管理部门", none, "", none, .register, "记录", "备案信息"⟩
theorem rule_e87f9fb5337d_25 (e : Evidence) :
    review check_e87f9fb5337d_25 e = .missing ↔ gap check_e87f9fb5337d_25 e :=
  gap_iff check_e87f9fb5337d_25 e
example : tests check_e87f9fb5337d_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第二十九条（节选）　县（市、区）人民政府市场监督管理部门应当记录备案信息，
登记备案要求
-/
def check_e87f9fb5337d_29 : Rule := ⟨"县（市、区）人民政府市场监督管理部门", none, "", none, .register, "记录", "备案信息"⟩
theorem rule_e87f9fb5337d_29 (e : Evidence) :
    review check_e87f9fb5337d_29 e = .missing ↔ gap check_e87f9fb5337d_29 e :=
  gap_iff check_e87f9fb5337d_29 e
example : tests check_e87f9fb5337d_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三十一条（节选）　高速公路服务区经营权整体转让的，应当向省人民政府交通运输主管部门备案，
登记备案要求
-/
def check_bc3d1024eb4a_31 : Rule := ⟨"高速公路服务区经营权整体转让的，", none, "向省人民政府交通运输主管部门", none, .register, "备案", ""⟩
theorem rule_bc3d1024eb4a_31 (e : Evidence) :
    review check_bc3d1024eb4a_31 e = .missing ↔ gap check_bc3d1024eb4a_31 e :=
  gap_iff check_bc3d1024eb4a_31 e
example : tests check_bc3d1024eb4a_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
