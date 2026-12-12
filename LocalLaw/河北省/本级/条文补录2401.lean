import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第十三条（节选）　考核结果应当向社会公布。
公示公开要求
-/
def check_7b6cd4d00a7e_13 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_7b6cd4d00a7e_13 (e : Evidence) :
    review check_7b6cd4d00a7e_13 e = .missing ↔ gap check_7b6cd4d00a7e_13 e :=
  gap_iff check_7b6cd4d00a7e_13 e
example : tests check_7b6cd4d00a7e_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第二十五条（节选）　由代表团提出的建议、批评和意见，应当答复相关设区的市和定州市、辛集市人大常委会。
通知告知要求
-/
def check_4a7ff8c618e2_25 : Rule := ⟨"由代表团提出的建议、批评和意见，", none, "", none, .notify, "答复", "相关设区的市和定州市、辛集市人大常委会"⟩
theorem rule_4a7ff8c618e2_25 (e : Evidence) :
    review check_4a7ff8c618e2_25 e = .missing ↔ gap check_4a7ff8c618e2_25 e :=
  gap_iff check_4a7ff8c618e2_25 e
example : tests check_4a7ff8c618e2_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十五条（节选）　常务委员会任命的省高级人民法院审判委员会委员、省人民检察院检察委员会委员，应当向常务委员会报告履职情况。
报告报送要求
-/
def check_65abac0ec069_15 : Rule := ⟨"常务委员会任命的省高级人民法院审判委员会委员、省人民检察院检察委员会委员，", none, "向常务委员会", none, .report, "报告", "履职情况"⟩
theorem rule_65abac0ec069_15 (e : Evidence) :
    review check_65abac0ec069_15 e = .missing ↔ gap check_65abac0ec069_15 e :=
  gap_iff check_65abac0ec069_15 e
example : tests check_65abac0ec069_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第十三条（节选）　对社会关注度高的重大事项，应当公开相关信息、进行解释说明，
公示公开要求
-/
def check_f9c78d68042c_13 : Rule := ⟨"对社会关注度高的重大事项，", none, "", none, .publish, "公开", "相关信息、进行解释说明"⟩
theorem rule_f9c78d68042c_13 (e : Evidence) :
    review check_f9c78d68042c_13 e = .missing ↔ gap check_f9c78d68042c_13 e :=
  gap_iff check_f9c78d68042c_13 e
example : tests check_f9c78d68042c_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第十九条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_e331197abdc3_19 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_e331197abdc3_19 (e : Evidence) :
    review check_e331197abdc3_19 e = .missing ↔ gap check_e331197abdc3_19 e :=
  gap_iff check_e331197abdc3_19 e
example : tests check_e331197abdc3_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十条（节选）　罢免本省选出的全国人民代表大会代表，应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_e331197abdc3_50 : Rule := ⟨"罢免本省选出的全国人民代表大会代表，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_e331197abdc3_50 (e : Evidence) :
    review check_e331197abdc3_50 e = .missing ↔ gap check_e331197abdc3_50 e :=
  gap_iff check_e331197abdc3_50 e
example : tests check_e331197abdc3_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十四条（节选）　代表在会议期间提出的询问，有关机关应当在会议期间作出答复。
通知告知要求
-/
def check_e331197abdc3_54 : Rule := ⟨"代表在会议期间提出的询问，有关机关", none, "在会议期间作出", none, .notify, "答复", ""⟩
theorem rule_e331197abdc3_54 (e : Evidence) :
    review check_e331197abdc3_54 e = .missing ↔ gap check_e331197abdc3_54 e :=
  gap_iff check_e331197abdc3_54 e
example : tests check_e331197abdc3_54 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六十条（节选）　调查委员会应当向省人民代表大会提出调查报告，
报告报送要求
-/
def check_e331197abdc3_60 : Rule := ⟨"调查委员会", none, "向省人民代表大会提出调查", none, .report, "报告", ""⟩
theorem rule_e331197abdc3_60 (e : Evidence) :
    review check_e331197abdc3_60 e = .missing ↔ gap check_e331197abdc3_60 e :=
  gap_iff check_e331197abdc3_60 e
example : tests check_e331197abdc3_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第三十九条（节选）　企业实行企（厂）务公开的主要途径是职工代表大会，还应当通过公开栏、网络、报刊、微信公众平台等其他形式进行厂务公开。
公示公开要求
-/
def check_0137303619b7_39 : Rule := ⟨"企业实行企（厂）务公开的主要途径是职工代表大会，还", none, "通过公开栏、网络、报刊、微信公众平台等其他形式进行厂务", none, .publish, "公开", ""⟩
theorem rule_0137303619b7_39 (e : Evidence) :
    review check_0137303619b7_39 e = .missing ↔ gap check_0137303619b7_39 e :=
  gap_iff check_0137303619b7_39 e
example : tests check_0137303619b7_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第二十条（节选）　监督和审计结果应当向成员大会报告。
报告报送要求
-/
def check_93c79d4d222c_20 : Rule := ⟨"监督和审计结果", none, "向成员大会", none, .report, "报告", ""⟩
theorem rule_93c79d4d222c_20 (e : Evidence) :
    review check_93c79d4d222c_20 e = .missing ↔ gap check_93c79d4d222c_20 e :=
  gap_iff check_93c79d4d222c_20 e
example : tests check_93c79d4d222c_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第十九条（节选）　凭选民证领取选票的应当发给选民证。
文件送达要求
-/
def check_8cc259167bfe_19 : Rule := ⟨"凭选民证领取选票的", none, "", none, .deliver, "发给", "选民证"⟩
theorem rule_8cc259167bfe_19 (e : Evidence) :
    review check_8cc259167bfe_19 e = .missing ↔ gap check_8cc259167bfe_19 e :=
  gap_iff check_8cc259167bfe_19 e
example : tests check_8cc259167bfe_19 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第十条（节选）　有关国家机关和组织依照地方性法规的要求和授权制定的配套性规范性文件，应当报送法规制定机关备案。
登记备案要求
-/
def check_947ea75fd192_10 : Rule := ⟨"有关国家机关和组织依照地方性法规的要求和授权制定的配套性规范性文件，", none, "报送法规制定机关", none, .register, "备案", ""⟩
theorem rule_947ea75fd192_10 (e : Evidence) :
    review check_947ea75fd192_10 e = .missing ↔ gap check_947ea75fd192_10 e :=
  gap_iff check_947ea75fd192_10 e
example : tests check_947ea75fd192_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第二十一条（节选）　实行排污许可管理的产生工业固体废物的单位执行排污许可管理相关规定，排污许可证应当记载工业固体废物种类、贮存、利用、处置要求等信息。
登记备案要求
-/
def check_9283ed4b6456_21 : Rule := ⟨"实行排污许可管理的产生工业固体废物的单位执行排污许可管理相关规定，排污许可证", none, "", none, .register, "记载", "工业固体废物种类、贮存、利用、处置要求等信息"⟩
theorem rule_9283ed4b6456_21 (e : Evidence) :
    review check_9283ed4b6456_21 e = .missing ↔ gap check_9283ed4b6456_21 e :=
  gap_iff check_9283ed4b6456_21 e
example : tests check_9283ed4b6456_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第四十八条（节选）　经省人民代表大会常务委员会批准的计划调整方案，省人民政府应当向省人民代表大会下次年度会议报告。
报告报送要求
-/
def check_d0deee9a156b_48 : Rule := ⟨"经省人民代表大会常务委员会批准的计划调整方案，省人民政府", none, "向省人民代表大会下次年度会议", none, .report, "报告", ""⟩
theorem rule_d0deee9a156b_48 (e : Evidence) :
    review check_d0deee9a156b_48 e = .missing ↔ gap check_d0deee9a156b_48 e :=
  gap_iff check_d0deee9a156b_48 e
example : tests check_d0deee9a156b_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第二十三条（节选）　土壤污染防治工作方案应当在拆除活动十五个工作日前报所在地生态环境、工业和信息化主管部门备案。
登记备案要求
-/
def check_81c1a6dd6b79_23 : Rule := ⟨"土壤污染防治工作方案", none, "在拆除活动十五个工作日前报所在地生态环境、工业和信息化主管部门", none, .register, "备案", ""⟩
theorem rule_81c1a6dd6b79_23 (e : Evidence) :
    review check_81c1a6dd6b79_23 e = .missing ↔ gap check_81c1a6dd6b79_23 e :=
  gap_iff check_81c1a6dd6b79_23 e
example : tests check_81c1a6dd6b79_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_acb76ce5812d_46 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_acb76ce5812d_46 (e : Evidence) :
    review check_acb76ce5812d_46 e = .missing ↔ gap check_acb76ce5812d_46 e :=
  gap_iff check_acb76ce5812d_46 e
example : tests check_acb76ce5812d_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十七条（节选）　公布地方性法规、自治条例和单行条例的公告应当载明该法规的制定机关、通过和施行日期。
登记备案要求
-/
def check_acb76ce5812d_77 : Rule := ⟨"公布地方性法规、自治条例和单行条例的公告", none, "", none, .register, "载明", "该法规的制定机关、通过和施行日期"⟩
theorem rule_acb76ce5812d_77 (e : Evidence) :
    review check_acb76ce5812d_77 e = .missing ↔ gap check_acb76ce5812d_77 e :=
  gap_iff check_acb76ce5812d_77 e
example : tests check_acb76ce5812d_77 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第六十四条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_72943cdb3206_64 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_72943cdb3206_64 (e : Evidence) :
    review check_72943cdb3206_64 e = .missing ↔ gap check_72943cdb3206_64 e :=
  gap_iff check_72943cdb3206_64 e
example : tests check_72943cdb3206_64 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第三十九条（节选）　宗教团体、宗教院校、宗教活动场所应当按照有关规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_111af4b3a8ea_39 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照有关规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_111af4b3a8ea_39 (e : Evidence) :
    review check_111af4b3a8ea_39 e = .missing ↔ gap check_111af4b3a8ea_39 e :=
  gap_iff check_111af4b3a8ea_39 e
example : tests check_111af4b3a8ea_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十八条（节选）　调查委员会应当向本级人民代表大会提出调查报告。
报告报送要求
-/
def check_ba99343dfed8_18 : Rule := ⟨"调查委员会", none, "向本级人民代表大会提出调查", none, .report, "报告", ""⟩
theorem rule_ba99343dfed8_18 (e : Evidence) :
    review check_ba99343dfed8_18 e = .missing ↔ gap check_ba99343dfed8_18 e :=
  gap_iff check_ba99343dfed8_18 e
example : tests check_ba99343dfed8_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十二条（节选）　设区的市、县（市、区）人民代表大会及其常务委员会和乡（镇）人民代表大会通过的具有普遍约束力的决议、决定，应当在发布之日起三十日内报上一级人民代表大会常务委员会备案。
登记备案要求
-/
def check_8d5e0ad5b425_42 : Rule := ⟨"设区的市、县（市、区）人民代表大会及其常务委员会和乡（镇）人民代表大会通过的具有普遍约束力的决议、决定，", none, "在发布之日起三十日内报上一级人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_8d5e0ad5b425_42 (e : Evidence) :
    review check_8d5e0ad5b425_42 e = .missing ↔ gap check_8d5e0ad5b425_42 e :=
  gap_iff check_8d5e0ad5b425_42 e
example : tests check_8d5e0ad5b425_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第十八条（节选）　村民代表人员名单应当报乡、民族乡、镇的人民政府备案。
登记备案要求
-/
def check_63a381afcc3f_18 : Rule := ⟨"村民代表人员名单", none, "报乡、民族乡、镇的人民政府", none, .register, "备案", ""⟩
theorem rule_63a381afcc3f_18 (e : Evidence) :
    review check_63a381afcc3f_18 e = .missing ↔ gap check_63a381afcc3f_18 e :=
  gap_iff check_63a381afcc3f_18 e
example : tests check_63a381afcc3f_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第十七条（节选）　经批准的水功能区划，应当向社会公告。
公示公开要求
-/
def check_68cbbe0d7045_17 : Rule := ⟨"经批准的水功能区划，", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_68cbbe0d7045_17 (e : Evidence) :
    review check_68cbbe0d7045_17 e = .missing ↔ gap check_68cbbe0d7045_17 e :=
  gap_iff check_68cbbe0d7045_17 e
example : tests check_68cbbe0d7045_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第二十一条（节选）　旅游景区开放前应当将证明景区开放条件的相关材料报设区的市人民政府旅游主管部门备案；
登记备案要求
-/
def check_a2d6edecef1c_21 : Rule := ⟨"旅游景区开放前", none, "将证明景区开放条件的相关材料报设区的市人民政府旅游主管部门", none, .register, "备案", ""⟩
theorem rule_a2d6edecef1c_21 (e : Evidence) :
    review check_a2d6edecef1c_21 e = .missing ↔ gap check_a2d6edecef1c_21 e :=
  gap_iff check_a2d6edecef1c_21 e
example : tests check_a2d6edecef1c_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第十一条（节选）　有选举权和被选举权的村民，一般应当在户籍所在地的村进行选民登记。
登记备案要求
-/
def check_861609c9625e_11 : Rule := ⟨"有选举权和被选举权的村民，一般", none, "在户籍所在地的村进行选民", none, .register, "登记", ""⟩
theorem rule_861609c9625e_11 (e : Evidence) :
    review check_861609c9625e_11 e = .missing ↔ gap check_861609c9625e_11 e :=
  gap_iff check_861609c9625e_11 e
example : tests check_861609c9625e_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四十条（节选）　补选结果应当报乡级人民政府和县级人民政府民政部门备案。
登记备案要求
-/
def check_861609c9625e_40 : Rule := ⟨"补选结果", none, "报乡级人民政府和县级人民政府民政部门", none, .register, "备案", ""⟩
theorem rule_861609c9625e_40 (e : Evidence) :
    review check_861609c9625e_40 e = .missing ↔ gap check_861609c9625e_40 e :=
  gap_iff check_861609c9625e_40 e
example : tests check_861609c9625e_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第十二条（节选）　招标投标、政府采购等公共资源交易活动应当公开透明、公平公正，
公示公开要求
-/
def check_f6a8a87281b7_12 : Rule := ⟨"招标投标、政府采购等公共资源交易活动", none, "", none, .publish, "公开", "透明、公平公正"⟩
theorem rule_f6a8a87281b7_12 (e : Evidence) :
    review check_f6a8a87281b7_12 e = .missing ↔ gap check_f6a8a87281b7_12 e :=
  gap_iff check_f6a8a87281b7_12 e
example : tests check_f6a8a87281b7_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五十八条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_2fc163dd2369_58 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_2fc163dd2369_58 (e : Evidence) :
    review check_2fc163dd2369_58 e = .missing ↔ gap check_2fc163dd2369_58 e :=
  gap_iff check_2fc163dd2369_58 e
example : tests check_2fc163dd2369_58 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第十二条（节选）　本省环境质量标准和污染物排放标准应当报国务院生态环境主管部门备案。
登记备案要求
-/
def check_11bc839b1335_12 : Rule := ⟨"本省环境质量标准和污染物排放标准", none, "报国务院生态环境主管部门", none, .register, "备案", ""⟩
theorem rule_11bc839b1335_12 (e : Evidence) :
    review check_11bc839b1335_12 e = .missing ↔ gap check_11bc839b1335_12 e :=
  gap_iff check_11bc839b1335_12 e
example : tests check_11bc839b1335_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第二十条（节选）　挂牌督办情况应当向社会公开。
公示公开要求
-/
def check_11bc839b1335_20 : Rule := ⟨"挂牌督办情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_11bc839b1335_20 (e : Evidence) :
    review check_11bc839b1335_20 e = .missing ↔ gap check_11bc839b1335_20 e :=
  gap_iff check_11bc839b1335_20 e
example : tests check_11bc839b1335_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第五十八条（节选）　各级人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门，应当依法公开环境信息，
公示公开要求
-/
def check_11bc839b1335_58 : Rule := ⟨"各级人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门，", some "依法", "", none, .publish, "公开", "环境信息"⟩
theorem rule_11bc839b1335_58 (e : Evidence) :
    review check_11bc839b1335_58 e = .missing ↔ gap check_11bc839b1335_58 e :=
  gap_iff check_11bc839b1335_58 e
example : tests check_11bc839b1335_58 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第十五条（节选）　设区的市和县级人民政府制定的突发事件总体应急预案和专项应急预案应当报上一级人民政府备案，
登记备案要求
-/
def check_1479882e7e1d_15 : Rule := ⟨"设区的市和县级人民政府制定的突发事件总体应急预案和专项应急预案", none, "报上一级人民政府", none, .register, "备案", ""⟩
theorem rule_1479882e7e1d_15 (e : Evidence) :
    review check_1479882e7e1d_15 e = .missing ↔ gap check_1479882e7e1d_15 e :=
  gap_iff check_1479882e7e1d_15 e
example : tests check_1479882e7e1d_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第二十一条（节选）　批准后的城市绿地系统规划应当向社会公布，
公示公开要求
-/
def check_9227b2ae6c0c_21 : Rule := ⟨"批准后的城市绿地系统规划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_9227b2ae6c0c_21 (e : Evidence) :
    review check_9227b2ae6c0c_21 e = .missing ↔ gap check_9227b2ae6c0c_21 e :=
  gap_iff check_9227b2ae6c0c_21 e
example : tests check_9227b2ae6c0c_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第四十一条（节选）　机动车维修经营者应当公示承诺的维修质量保证期，
公示公开要求
-/
def check_58bf283e4050_41 : Rule := ⟨"机动车维修经营者", none, "", none, .publish, "公示", "承诺的维修质量保证期"⟩
theorem rule_58bf283e4050_41 (e : Evidence) :
    review check_58bf283e4050_41 e = .missing ↔ gap check_58bf283e4050_41 e :=
  gap_iff check_58bf283e4050_41 e
example : tests check_58bf283e4050_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第四十六条（节选）　邮政企业、快递企业和邮政用品用具生产企业应当依法向邮政管理部门报送统计资料和邮政普遍服务工作情况等信息。
报告报送要求
-/
def check_65ee4754b1f2_46 : Rule := ⟨"邮政企业、快递企业和邮政用品用具生产企业", some "依法", "向邮政管理部门", none, .report, "报送", "统计资料和邮政普遍服务工作情况等信息"⟩
theorem rule_65ee4754b1f2_46 (e : Evidence) :
    review check_65ee4754b1f2_46 e = .missing ↔ gap check_65ee4754b1f2_46 e :=
  gap_iff check_65ee4754b1f2_46 e
example : tests check_65ee4754b1f2_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第十五条（节选）　省人民政府文物主管部门应当将公布的保护范围和建设控制地带报国务院文物主管部门备案。
登记备案要求
-/
def check_ef59704e481b_15 : Rule := ⟨"省人民政府文物主管部门", none, "将公布的保护范围和建设控制地带报国务院文物主管部门", none, .register, "备案", ""⟩
theorem rule_ef59704e481b_15 (e : Evidence) :
    review check_ef59704e481b_15 e = .missing ↔ gap check_ef59704e481b_15 e :=
  gap_iff check_ef59704e481b_15 e
example : tests check_ef59704e481b_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第三十一条（节选）　保护单位认定后应当通过广播、电视、报刊和网络等媒体向社会公布。
公示公开要求
-/
def check_0930f9e5febf_31 : Rule := ⟨"保护单位认定后", none, "通过广播、电视、报刊和网络等媒体", some "向社会", .publish, "公布", ""⟩
theorem rule_0930f9e5febf_31 (e : Evidence) :
    review check_0930f9e5febf_31 e = .missing ↔ gap check_0930f9e5febf_31 e :=
  gap_iff check_0930f9e5febf_31 e
example : tests check_0930f9e5febf_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第十七条（节选）　小作坊、小餐饮、小摊点应当公示使用食品添加剂名称等相关信息，
公示公开要求
-/
def check_aa22771d1c87_17 : Rule := ⟨"小作坊、小餐饮、小摊点", none, "", none, .publish, "公示", "使用食品添加剂名称等相关信息"⟩
theorem rule_aa22771d1c87_17 (e : Evidence) :
    review check_aa22771d1c87_17 e = .missing ↔ gap check_aa22771d1c87_17 e :=
  gap_iff check_aa22771d1c87_17 e
example : tests check_aa22771d1c87_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
