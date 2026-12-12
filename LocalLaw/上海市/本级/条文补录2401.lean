import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第十九条（节选）　建设单位保留自有的不动产和用于销售的商品房，应当在不动产登记簿中予以记载，
登记备案要求
-/
def check_bf55877ae53a_19 : Rule := ⟨"建设单位保留自有的不动产和用于销售的商品房，", none, "在不动产登记簿中", some "予以", .register, "记载", ""⟩
theorem rule_bf55877ae53a_19 (e : Evidence) :
    review check_bf55877ae53a_19 e = .missing ↔ gap check_bf55877ae53a_19 e :=
  gap_iff check_bf55877ae53a_19 e
example : tests check_bf55877ae53a_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第七十二条（节选）　乡镇人民政府应当向本级人民代表大会报告乡村振兴促进工作情况。
报告报送要求
-/
def check_94f4eb59eabd_72 : Rule := ⟨"乡镇人民政府", none, "向本级人民代表大会", none, .report, "报告", "乡村振兴促进工作情况"⟩
theorem rule_94f4eb59eabd_72 (e : Evidence) :
    review check_94f4eb59eabd_72 e = .missing ↔ gap check_94f4eb59eabd_72 e :=
  gap_iff check_94f4eb59eabd_72 e
example : tests check_94f4eb59eabd_72 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十八条（节选）　对规范性文件进行审查研究，发现规范性文件可能存在违背宪法规定、宪法原则或宪法精神问题的，应当向全国人大常委会报告。
报告报送要求
-/
def check_5b5b877011dc_28 : Rule := ⟨"对规范性文件进行审查研究，发现规范性文件可能存在违背宪法规定、宪法原则或宪法精神问题的，", none, "向全国人大常委会", none, .report, "报告", ""⟩
theorem rule_5b5b877011dc_28 (e : Evidence) :
    review check_5b5b877011dc_28 e = .missing ↔ gap check_5b5b877011dc_28 e :=
  gap_iff check_5b5b877011dc_28 e
example : tests check_5b5b877011dc_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十七条（节选）　常务委员会接受辞职的决定应当报市人民代表大会备案。
登记备案要求
-/
def check_7de648ef3620_57 : Rule := ⟨"常务委员会接受辞职的决定", none, "报市人民代表大会", none, .register, "备案", ""⟩
theorem rule_7de648ef3620_57 (e : Evidence) :
    review check_7de648ef3620_57 e = .missing ↔ gap check_7de648ef3620_57 e :=
  gap_iff check_7de648ef3620_57 e
example : tests check_7de648ef3620_57 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十九条（节选）　市人民代表大会罢免由本市选举的全国人民代表大会代表的决议，必须报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_7de648ef3620_59 : Rule := ⟨"市人民代表大会罢免由本市选举的全国人民代表大会代表的决议，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_7de648ef3620_59 (e : Evidence) :
    review check_7de648ef3620_59 e = .missing ↔ gap check_7de648ef3620_59 e :=
  gap_iff check_7de648ef3620_59 e
example : tests check_7de648ef3620_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十条（节选）　代表在会议期间对市级国家机关提出的询问，有关机关应当在会议期间作出答复。
通知告知要求
-/
def check_7de648ef3620_60 : Rule := ⟨"代表在会议期间对市级国家机关提出的询问，有关机关", none, "在会议期间作出", none, .notify, "答复", ""⟩
theorem rule_7de648ef3620_60 (e : Evidence) :
    review check_7de648ef3620_60 e = .missing ↔ gap check_7de648ef3620_60 e :=
  gap_iff check_7de648ef3620_60 e
example : tests check_7de648ef3620_60 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第四十六条（节选）　海关应当公布报关企业整体通关时间。
公示公开要求
-/
def check_9f983cac7d49_46 : Rule := ⟨"海关", none, "", none, .publish, "公布", "报关企业整体通关时间"⟩
theorem rule_9f983cac7d49_46 (e : Evidence) :
    review check_9f983cac7d49_46 e = .missing ↔ gap check_9f983cac7d49_46 e :=
  gap_iff check_9f983cac7d49_46 e
example : tests check_9f983cac7d49_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十八条（节选）　本市设立的研究开发机构、高等院校应当于每年3月30日前向其主管部门提交上一年度科技成果转化情况年度报告。
报告报送要求
-/
def check_b064a02fb8d5_18 : Rule := ⟨"本市设立的研究开发机构、高等院校", none, "于每年3月30日前向其主管部门提交上一年度科技成果转化情况年度", none, .report, "报告", ""⟩
theorem rule_b064a02fb8d5_18 (e : Evidence) :
    review check_b064a02fb8d5_18 e = .missing ↔ gap check_b064a02fb8d5_18 e :=
  gap_iff check_b064a02fb8d5_18 e
example : tests check_b064a02fb8d5_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第二十八条（节选）　听证应当公开举行，
公示公开要求
-/
def check_aed97cad5d74_28 : Rule := ⟨"听证", none, "", none, .publish, "公开", "举行"⟩
theorem rule_aed97cad5d74_28 (e : Evidence) :
    review check_aed97cad5d74_28 e = .missing ↔ gap check_aed97cad5d74_28 e :=
  gap_iff check_aed97cad5d74_28 e
example : tests check_aed97cad5d74_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十五条（节选）　选民名单应当在选举日的二十日以前公布。
公示公开要求
-/
def check_c4eb1675a11e_25 : Rule := ⟨"选民名单", none, "在选举日的二十日以前", none, .publish, "公布", ""⟩
theorem rule_c4eb1675a11e_25 (e : Evidence) :
    review check_c4eb1675a11e_25 e = .missing ↔ gap check_c4eb1675a11e_25 e :=
  gap_iff check_c4eb1675a11e_25 e
example : tests check_c4eb1675a11e_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第三十二条（节选）　正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
公示公开要求
-/
def check_c4eb1675a11e_32 : Rule := ⟨"正式代表候选人名单及代表候选人的基本情况", none, "在选举日的七日以前", none, .publish, "公布", ""⟩
theorem rule_c4eb1675a11e_32 (e : Evidence) :
    review check_c4eb1675a11e_32 e = .missing ↔ gap check_c4eb1675a11e_32 e :=
  gap_iff check_c4eb1675a11e_32 e
example : tests check_c4eb1675a11e_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第九条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_c63def2813fc_9 : Rule := ⟨"常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_c63def2813fc_9 (e : Evidence) :
    review check_c63def2813fc_9 e = .missing ↔ gap check_c63def2813fc_9 e :=
  gap_iff check_c63def2813fc_9 e
example : tests check_c63def2813fc_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十四条（节选）　区人民政府应当向区人民代表大会常务委员会报告对审议意见的采纳情况，
报告报送要求
-/
def check_f9563f9fdfd6_14 : Rule := ⟨"区人民政府", none, "向区人民代表大会常务委员会", none, .report, "报告", "对审议意见的采纳情况"⟩
theorem rule_f9563f9fdfd6_14 (e : Evidence) :
    review check_f9563f9fdfd6_14 e = .missing ↔ gap check_f9563f9fdfd6_14 e :=
  gap_iff check_f9563f9fdfd6_14 e
example : tests check_f9563f9fdfd6_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十五条（节选）　区人民政府应当向区人民代表大会常务委员会报告对审议意见的采纳情况，
报告报送要求
-/
def check_f9563f9fdfd6_15 : Rule := ⟨"区人民政府", none, "向区人民代表大会常务委员会", none, .report, "报告", "对审议意见的采纳情况"⟩
theorem rule_f9563f9fdfd6_15 (e : Evidence) :
    review check_f9563f9fdfd6_15 e = .missing ↔ gap check_f9563f9fdfd6_15 e :=
  gap_iff check_f9563f9fdfd6_15 e
example : tests check_f9563f9fdfd6_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第六十八条（节选）　机关、企事业单位、园区、商务楼宇等设立托育点提供福利性临时照护服务的，应当按照规定向所在地的区教育部门备案，
登记备案要求
-/
def check_c1af9d7fab8a_68 : Rule := ⟨"机关、企事业单位、园区、商务楼宇等设立托育点提供福利性临时照护服务的，", none, "按照规定向所在地的区教育部门", none, .register, "备案", ""⟩
theorem rule_c1af9d7fab8a_68 (e : Evidence) :
    review check_c1af9d7fab8a_68 e = .missing ↔ gap check_c1af9d7fab8a_68 e :=
  gap_iff check_c1af9d7fab8a_68 e
example : tests check_c1af9d7fab8a_68 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第八十一条（节选）　事故调查组应当在法定时间内形成事故调查报告，
报告报送要求
-/
def check_52431c4bad2c_81 : Rule := ⟨"事故调查组", none, "在法定时间内形成事故调查", none, .report, "报告", ""⟩
theorem rule_52431c4bad2c_81 (e : Evidence) :
    review check_52431c4bad2c_81 e = .missing ↔ gap check_52431c4bad2c_81 e :=
  gap_iff check_52431c4bad2c_81 e
example : tests check_52431c4bad2c_81 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_d24e8c610dab_30 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_d24e8c610dab_30 (e : Evidence) :
    review check_d24e8c610dab_30 e = .missing ↔ gap check_d24e8c610dab_30 e :=
  gap_iff check_d24e8c610dab_30 e
example : tests check_d24e8c610dab_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十八条（节选）　宗教团体、宗教院校、宗教活动场所应当向所在地宗教事务部门报告财务状况、收支情况和接受、使用捐赠情况，
报告报送要求
-/
def check_d24e8c610dab_38 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "向所在地宗教事务部门", none, .report, "报告", "财务状况、收支情况和接受、使用捐赠情况"⟩
theorem rule_d24e8c610dab_38 (e : Evidence) :
    review check_d24e8c610dab_38 e = .missing ↔ gap check_d24e8c610dab_38 e :=
  gap_iff check_d24e8c610dab_38 e
example : tests check_d24e8c610dab_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三十八条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_862463fa6200_38 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_862463fa6200_38 (e : Evidence) :
    review check_862463fa6200_38 e = .missing ↔ gap check_862463fa6200_38 e :=
  gap_iff check_862463fa6200_38 e
example : tests check_862463fa6200_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第二十八条（节选）　经修订的地震应急预案应当按照原程序报送备案。
登记备案要求
-/
def check_5883591698f6_28 : Rule := ⟨"经修订的地震应急预案", none, "按照原程序报送", none, .register, "备案", ""⟩
theorem rule_5883591698f6_28 (e : Evidence) :
    review check_5883591698f6_28 e = .missing ↔ gap check_5883591698f6_28 e :=
  gap_iff check_5883591698f6_28 e
example : tests check_5883591698f6_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第六条（节选）　申请书应当载明集会、游行、示威的目的、方式、标语、口号、人数，
登记备案要求
-/
def check_eb353d980f9d_6 : Rule := ⟨"申请书", none, "", none, .register, "载明", "集会、游行、示威的目的、方式、标语、口号、人数"⟩
theorem rule_eb353d980f9d_6 (e : Evidence) :
    review check_eb353d980f9d_6 e = .missing ↔ gap check_eb353d980f9d_6 e :=
  gap_iff check_eb353d980f9d_6 e
example : tests check_eb353d980f9d_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第五十一条（节选）　检测单位应当通过检测信息管理系统出具检测报告。
报告报送要求
-/
def check_d7062fcb715b_51 : Rule := ⟨"检测单位", none, "通过检测信息管理系统出具检测", none, .report, "报告", ""⟩
theorem rule_d7062fcb715b_51 (e : Evidence) :
    review check_d7062fcb715b_51 e = .missing ↔ gap check_d7062fcb715b_51 e :=
  gap_iff check_d7062fcb715b_51 e
example : tests check_d7062fcb715b_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十六条（节选）　慈善组织对募集的财产，应当登记造册，
登记备案要求
-/
def check_c72788648042_16 : Rule := ⟨"慈善组织对募集的财产，", none, "", none, .register, "登记", "造册"⟩
theorem rule_c72788648042_16 (e : Evidence) :
    review check_c72788648042_16 e = .missing ↔ gap check_c72788648042_16 e :=
  gap_iff check_c72788648042_16 e
example : tests check_c72788648042_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十一条（节选）　制定监管措施时，应当公告相关方案，
公示公开要求
-/
def check_4201e9beaee2_51 : Rule := ⟨"制定监管措施时，", none, "", none, .publish, "公告", "相关方案"⟩
theorem rule_4201e9beaee2_51 (e : Evidence) :
    review check_4201e9beaee2_51 e = .missing ↔ gap check_4201e9beaee2_51 e :=
  gap_iff check_4201e9beaee2_51 e
example : tests check_4201e9beaee2_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四十五条（节选）　旅游经营者应当公开服务项目、内容和收费标准，
公示公开要求
-/
def check_e522a675232f_45 : Rule := ⟨"旅游经营者", none, "", none, .publish, "公开", "服务项目、内容和收费标准"⟩
theorem rule_e522a675232f_45 (e : Evidence) :
    review check_e522a675232f_45 e = .missing ↔ gap check_e522a675232f_45 e :=
  gap_iff check_e522a675232f_45 e
example : tests check_e522a675232f_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第三十四条（节选）　检验检测机构应当依法向市市场监管部门报送相关统计信息。
报告报送要求
-/
def check_7efc45a17005_34 : Rule := ⟨"检验检测机构", some "依法", "向市市场监管部门", none, .report, "报送", "相关统计信息"⟩
theorem rule_7efc45a17005_34 (e : Evidence) :
    review check_7efc45a17005_34 e = .missing ↔ gap check_7efc45a17005_34 e :=
  gap_iff check_7efc45a17005_34 e
example : tests check_7efc45a17005_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第七十二条（节选）　本市开展消费领域企业和个人信用体系建设，有关行政管理部门应当依法公示行政许可、行政处罚、抽查检验结果等信息，
公示公开要求
-/
def check_f4f5dee5a30b_72 : Rule := ⟨"本市开展消费领域企业和个人信用体系建设，有关行政管理部门", some "依法", "", none, .publish, "公示", "行政许可、行政处罚、抽查检验结果等信息"⟩
theorem rule_f4f5dee5a30b_72 (e : Evidence) :
    review check_f4f5dee5a30b_72 e = .missing ↔ gap check_f4f5dee5a30b_72 e :=
  gap_iff check_f4f5dee5a30b_72 e
example : tests check_f4f5dee5a30b_72 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十六条（节选）　职业学校和职业培训机构应当公示收费项目、收费标准等收费信息。
公示公开要求
-/
def check_e2b9ecad8a81_56 : Rule := ⟨"职业学校和职业培训机构", none, "", none, .publish, "公示", "收费项目、收费标准等收费信息"⟩
theorem rule_e2b9ecad8a81_56 (e : Evidence) :
    review check_e2b9ecad8a81_56 e = .missing ↔ gap check_e2b9ecad8a81_56 e :=
  gap_iff check_e2b9ecad8a81_56 e
example : tests check_e2b9ecad8a81_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第三十二条（节选）　职工代表大会审议通过的事项和决议应当在职工代表大会闭会后向全体职工公布。
公示公开要求
-/
def check_2e3e8cbd58a1_32 : Rule := ⟨"职工代表大会审议通过的事项和决议", none, "在职工代表大会闭会后向全体职工", none, .publish, "公布", ""⟩
theorem rule_2e3e8cbd58a1_32 (e : Evidence) :
    review check_2e3e8cbd58a1_32 e = .missing ↔ gap check_2e3e8cbd58a1_32 e :=
  gap_iff check_2e3e8cbd58a1_32 e
example : tests check_2e3e8cbd58a1_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第四十二条（节选）　区域性、行业性职工代表大会通过的集体合同、专项集体合同以及有关决议应当向全体职工公布。
公示公开要求
-/
def check_2e3e8cbd58a1_42 : Rule := ⟨"区域性、行业性职工代表大会通过的集体合同、专项集体合同以及有关决议", none, "向全体职工", none, .publish, "公布", ""⟩
theorem rule_2e3e8cbd58a1_42 (e : Evidence) :
    review check_2e3e8cbd58a1_42 e = .missing ↔ gap check_2e3e8cbd58a1_42 e :=
  gap_iff check_2e3e8cbd58a1_42 e
example : tests check_2e3e8cbd58a1_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第八条（节选）　区防汛专项规划应当报市水行政主管部门备案。
登记备案要求
-/
def check_80cb2a349fed_8 : Rule := ⟨"区防汛专项规划", none, "报市水行政主管部门", none, .register, "备案", ""⟩
theorem rule_80cb2a349fed_8 (e : Evidence) :
    review check_80cb2a349fed_8 e = .missing ↔ gap check_80cb2a349fed_8 e :=
  gap_iff check_80cb2a349fed_8 e
example : tests check_80cb2a349fed_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第十七条（节选）　区、县非物质文化遗产代表性项目名录应当报市文化行政管理部门备案。
登记备案要求
-/
def check_866ab8169fa6_17 : Rule := ⟨"区、县非物质文化遗产代表性项目名录", none, "报市文化行政管理部门", none, .register, "备案", ""⟩
theorem rule_866ab8169fa6_17 (e : Evidence) :
    review check_866ab8169fa6_17 e = .missing ↔ gap check_866ab8169fa6_17 e :=
  gap_iff check_866ab8169fa6_17 e
example : tests check_866ab8169fa6_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三十六条（节选）　市、区政府应当将研究处理情况向本级人大常委会提出书面报告。
报告报送要求
-/
def check_9b22b1f1488f_36 : Rule := ⟨"市、区政府", none, "将研究处理情况向本级人大常委会提出", some "书面", .report, "报告", ""⟩
theorem rule_9b22b1f1488f_36 (e : Evidence) :
    review check_9b22b1f1488f_36 e = .missing ↔ gap check_9b22b1f1488f_36 e :=
  gap_iff check_9b22b1f1488f_36 e
example : tests check_9b22b1f1488f_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十九条（节选）　市、区政府应当将研究处理情况向本级人大常委会提出书面报告。
报告报送要求
-/
def check_9b22b1f1488f_59 : Rule := ⟨"市、区政府", none, "将研究处理情况向本级人大常委会提出", some "书面", .report, "报告", ""⟩
theorem rule_9b22b1f1488f_59 (e : Evidence) :
    review check_9b22b1f1488f_59 e = .missing ↔ gap check_9b22b1f1488f_59 e :=
  gap_iff check_9b22b1f1488f_59 e
example : tests check_9b22b1f1488f_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
