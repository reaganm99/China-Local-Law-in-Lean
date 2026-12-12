import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第二十六条（节选）　申请书格式文本、承诺事项、办理程序等应当在行政许可受理窗口和政务服务平台进行公示告知。
通知告知要求
-/
def check_c2c209d22cd7_26 : Rule := ⟨"申请书格式文本、承诺事项、办理程序等", none, "在行政许可受理窗口和政务服务平台进行公示", none, .notify, "告知", ""⟩
theorem rule_c2c209d22cd7_26 (e : Evidence) :
    review check_c2c209d22cd7_26 e = .missing ↔ gap check_c2c209d22cd7_26 e :=
  gap_iff check_c2c209d22cd7_26 e
example : tests check_c2c209d22cd7_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十三条（节选）　在省人民代表大会闭会期间，如果省人民代表大会常务委员会认为省高级人民法院院长需要撤换的，应当报请全国人民代表大会常务委员会批准。
报告报送要求
-/
def check_ee171fc82013_13 : Rule := ⟨"在省人民代表大会闭会期间，如果省人民代表大会常务委员会认为省高级人民法院院长需要撤换的，", none, "", none, .report, "报请", "全国人民代表大会常务委员会批准"⟩
theorem rule_ee171fc82013_13 (e : Evidence) :
    review check_ee171fc82013_13 e = .missing ↔ gap check_ee171fc82013_13 e :=
  gap_iff check_ee171fc82013_13 e
example : tests check_ee171fc82013_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第十五条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_c00bf9c04d49_15 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_c00bf9c04d49_15 (e : Evidence) :
    review check_c00bf9c04d49_15 e = .missing ↔ gap check_c00bf9c04d49_15 e :=
  gap_iff check_c00bf9c04d49_15 e
example : tests check_c00bf9c04d49_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十二条（节选）　主席团通过的关于议案处理意见的报告应当印发会议。
文件送达要求
-/
def check_c00bf9c04d49_22 : Rule := ⟨"主席团通过的关于议案处理意见的报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_c00bf9c04d49_22 (e : Evidence) :
    review check_c00bf9c04d49_22 e = .missing ↔ gap check_c00bf9c04d49_22 e :=
  gap_iff check_c00bf9c04d49_22 e
example : tests check_c00bf9c04d49_22 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十四条（节选）　省人民代表大会每年举行会议的时候，省人民政府应当向会议提出关于全省国民经济和社会发展计划草案及计划执行情况的报告、关于省本级总预算草案和上年度省本级总预算执行情况的报告，
报告报送要求
-/
def check_c00bf9c04d49_34 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民政府", none, "向会议提出关于全省国民经济和社会发展计划草案及计划执行情况的报告、关于省本级总预算草案和上年度省本级总预算执行情况的", none, .report, "报告", ""⟩
theorem rule_c00bf9c04d49_34 (e : Evidence) :
    review check_c00bf9c04d49_34 e = .missing ↔ gap check_c00bf9c04d49_34 e :=
  gap_iff check_c00bf9c04d49_34 e
example : tests check_c00bf9c04d49_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第四十六条（节选）　候选人的得票数，应当向大会公布。
公示公开要求
-/
def check_c00bf9c04d49_46 : Rule := ⟨"候选人的得票数，", none, "向大会", none, .publish, "公布", ""⟩
theorem rule_c00bf9c04d49_46 (e : Evidence) :
    review check_c00bf9c04d49_46 e = .missing ↔ gap check_c00bf9c04d49_46 e :=
  gap_iff check_c00bf9c04d49_46 e
example : tests check_c00bf9c04d49_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第十八条（节选）　省人民政府林业主管部门应当依法公布分级保护的候鸟名录。
公示公开要求
-/
def check_8654a3aeaf9c_18 : Rule := ⟨"省人民政府林业主管部门", some "依法", "", none, .publish, "公布", "分级保护的候鸟名录"⟩
theorem rule_8654a3aeaf9c_18 (e : Evidence) :
    review check_8654a3aeaf9c_18 e = .missing ↔ gap check_8654a3aeaf9c_18 e :=
  gap_iff check_8654a3aeaf9c_18 e
example : tests check_8654a3aeaf9c_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第四十三条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_8654a3aeaf9c_43 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_8654a3aeaf9c_43 (e : Evidence) :
    review check_8654a3aeaf9c_43 e = .missing ↔ gap check_8654a3aeaf9c_43 e :=
  gap_iff check_8654a3aeaf9c_43 e
example : tests check_8654a3aeaf9c_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第八条（节选）　县级以上人民政府农业主管部门、环境保护主管部门应当公布举报和投诉电话、电子邮箱等；
公示公开要求
-/
def check_9daca2d18a89_8 : Rule := ⟨"县级以上人民政府农业主管部门、环境保护主管部门", none, "", none, .publish, "公布", "举报和投诉电话、电子邮箱等"⟩
theorem rule_9daca2d18a89_8 (e : Evidence) :
    review check_9daca2d18a89_8 e = .missing ↔ gap check_9daca2d18a89_8 e :=
  gap_iff check_9daca2d18a89_8 e
example : tests check_9daca2d18a89_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第五十条（节选）　挂牌督办情况应当向社会公开。
公示公开要求
-/
def check_9daca2d18a89_50 : Rule := ⟨"挂牌督办情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_9daca2d18a89_50 (e : Evidence) :
    review check_9daca2d18a89_50 e = .missing ↔ gap check_9daca2d18a89_50 e :=
  gap_iff check_9daca2d18a89_50 e
example : tests check_9daca2d18a89_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第十六条（节选）　农民专业合作社成员的出资方式、出资额及成员出资总额，应当在出资清单上载明，
登记备案要求
-/
def check_b3e0c991adfe_16 : Rule := ⟨"农民专业合作社成员的出资方式、出资额及成员出资总额，", none, "在出资清单上", none, .register, "载明", ""⟩
theorem rule_b3e0c991adfe_16 (e : Evidence) :
    review check_b3e0c991adfe_16 e = .missing ↔ gap check_b3e0c991adfe_16 e :=
  gap_iff check_b3e0c991adfe_16 e
example : tests check_b3e0c991adfe_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十四条（节选）　农民专业合作社应当向成员实行社务公开，
公示公开要求
-/
def check_b3e0c991adfe_24 : Rule := ⟨"农民专业合作社", none, "向成员实行社务", none, .publish, "公开", ""⟩
theorem rule_b3e0c991adfe_24 (e : Evidence) :
    review check_b3e0c991adfe_24 e = .missing ↔ gap check_b3e0c991adfe_24 e :=
  gap_iff check_b3e0c991adfe_24 e
example : tests check_b3e0c991adfe_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第四十三条（节选）　执业兽医和乡村兽医从事动物诊疗等经营活动的，应当向所在地县级人民政府农业农村主管部门备案，
登记备案要求
-/
def check_e318118f0e45_43 : Rule := ⟨"执业兽医和乡村兽医从事动物诊疗等经营活动的，", none, "向所在地县级人民政府农业农村主管部门", none, .register, "备案", ""⟩
theorem rule_e318118f0e45_43 (e : Evidence) :
    review check_e318118f0e45_43 e = .missing ↔ gap check_e318118f0e45_43 e :=
  gap_iff check_e318118f0e45_43 e
example : tests check_e318118f0e45_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二十六条（节选）　代表联名提出的建议、批评和意见，应当答复领衔代表和联名代表。
通知告知要求
-/
def check_69e05ddb7c53_26 : Rule := ⟨"代表联名提出的建议、批评和意见，", none, "", none, .notify, "答复", "领衔代表和联名代表"⟩
theorem rule_69e05ddb7c53_26 (e : Evidence) :
    review check_69e05ddb7c53_26 e = .missing ↔ gap check_69e05ddb7c53_26 e :=
  gap_iff check_69e05ddb7c53_26 e
example : tests check_69e05ddb7c53_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二十八条（节选）　承办单位对代表建议、批评和意见的答复，应当抄送交办的人民代表大会常务委员会代表工作机构；
报告报送要求
-/
def check_69e05ddb7c53_28 : Rule := ⟨"承办单位对代表建议、批评和意见的答复，", none, "", none, .report, "抄送", "交办的人民代表大会常务委员会代表工作机构"⟩
theorem rule_69e05ddb7c53_28 (e : Evidence) :
    review check_69e05ddb7c53_28 e = .missing ↔ gap check_69e05ddb7c53_28 e :=
  gap_iff check_69e05ddb7c53_28 e
example : tests check_69e05ddb7c53_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第三十六条（节选）　县级以上地方各级人民代表大会常务委员会代表工作机构应当向常务委员会主任会议报告代表建议重点督办情况。
报告报送要求
-/
def check_69e05ddb7c53_36 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会代表工作机构", none, "向常务委员会主任会议", none, .report, "报告", "代表建议重点督办情况"⟩
theorem rule_69e05ddb7c53_36 (e : Evidence) :
    review check_69e05ddb7c53_36 e = .missing ↔ gap check_69e05ddb7c53_36 e :=
  gap_iff check_69e05ddb7c53_36 e
example : tests check_69e05ddb7c53_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第三十五条（节选）　多人参加的鉴定，对鉴定意见有不同意见的，应当在鉴定档案中注明。
登记备案要求
-/
def check_f31bf9506cb9_35 : Rule := ⟨"多人参加的鉴定，对鉴定意见有不同意见的，", none, "在鉴定档案中", none, .register, "注明", ""⟩
theorem rule_f31bf9506cb9_35 (e : Evidence) :
    review check_f31bf9506cb9_35 e = .missing ↔ gap check_f31bf9506cb9_35 e :=
  gap_iff check_f31bf9506cb9_35 e
example : tests check_f31bf9506cb9_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第十六条（节选）　备案审查工作机构应当将审查情况向提出审查要求、审查建议的机关、团体、企业事业组织、公民书面反馈，
通知告知要求
-/
def check_19dd859fe38f_16 : Rule := ⟨"备案审查工作机构", none, "将审查情况向提出审查要求、审查建议的机关、团体、企业事业组织、公民", some "书面", .notify, "反馈", ""⟩
theorem rule_19dd859fe38f_16 (e : Evidence) :
    review check_19dd859fe38f_16 e = .missing ↔ gap check_19dd859fe38f_16 e :=
  gap_iff check_19dd859fe38f_16 e
example : tests check_19dd859fe38f_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第二十三条（节选）　组织编制机关应当将评估报告和征求意见的情况报本级人民代表大会常务委员会、镇人民代表大会和原审批机关备案。
登记备案要求
-/
def check_e1b3cf9d3cad_23 : Rule := ⟨"组织编制机关", none, "将评估报告和征求意见的情况报本级人民代表大会常务委员会、镇人民代表大会和原审批机关", none, .register, "备案", ""⟩
theorem rule_e1b3cf9d3cad_23 (e : Evidence) :
    review check_e1b3cf9d3cad_23 e = .missing ↔ gap check_e1b3cf9d3cad_23 e :=
  gap_iff check_e1b3cf9d3cad_23 e
example : tests check_e1b3cf9d3cad_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第九条（节选）　旧城区改造详细规划中的房地产开发用地情况图应当公开提供给房地产开发企业。
公示公开要求
-/
def check_8f8537c30b88_9 : Rule := ⟨"旧城区改造详细规划中的房地产开发用地情况图", none, "", none, .publish, "公开", "提供给房地产开发企业"⟩
theorem rule_8f8537c30b88_9 (e : Evidence) :
    review check_8f8537c30b88_9 e = .missing ↔ gap check_8f8537c30b88_9 e :=
  gap_iff check_8f8537c30b88_9 e
example : tests check_8f8537c30b88_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第二十五条（节选）　商品房预售广告必须载明商品房预售许可证编号。
登记备案要求
-/
def check_8f8537c30b88_25 : Rule := ⟨"商品房预售广告", none, "", none, .register, "载明", "商品房预售许可证编号"⟩
theorem rule_8f8537c30b88_25 (e : Evidence) :
    review check_8f8537c30b88_25 e = .missing ↔ gap check_8f8537c30b88_25 e :=
  gap_iff check_8f8537c30b88_25 e
example : tests check_8f8537c30b88_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第六十三条（节选）　约谈针对的主要问题、整改措施及要求等情况应当在省人民政府门户网站和省级主要媒体公布。
公示公开要求
-/
def check_22c0a992b1de_63 : Rule := ⟨"约谈针对的主要问题、整改措施及要求等情况", none, "在省人民政府门户网站和省级主要媒体", none, .publish, "公布", ""⟩
theorem rule_22c0a992b1de_63 (e : Evidence) :
    review check_22c0a992b1de_63 e = .missing ↔ gap check_22c0a992b1de_63 e :=
  gap_iff check_22c0a992b1de_63 e
example : tests check_22c0a992b1de_63 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第六十四条（节选）　挂牌督办情况应当向社会公开。
公示公开要求
-/
def check_22c0a992b1de_64 : Rule := ⟨"挂牌督办情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_22c0a992b1de_64 (e : Evidence) :
    review check_22c0a992b1de_64 e = .missing ↔ gap check_22c0a992b1de_64 e :=
  gap_iff check_22c0a992b1de_64 e
example : tests check_22c0a992b1de_64 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第三十条（节选）　开标时，有标底的应当公开标底。
公示公开要求
-/
def check_db8c38cd5f79_30 : Rule := ⟨"开标时，有标底的", none, "", none, .publish, "公开", "标底"⟩
theorem rule_db8c38cd5f79_30 (e : Evidence) :
    review check_db8c38cd5f79_30 e = .missing ↔ gap check_db8c38cd5f79_30 e :=
  gap_iff check_db8c38cd5f79_30 e
example : tests check_db8c38cd5f79_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第三十一条（节选）　约谈针对的主要问题、整改措施和整改要求等情况应当向社会公开。
公示公开要求
-/
def check_87b30ca91a15_31 : Rule := ⟨"约谈针对的主要问题、整改措施和整改要求等情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_87b30ca91a15_31 (e : Evidence) :
    review check_87b30ca91a15_31 e = .missing ↔ gap check_87b30ca91a15_31 e :=
  gap_iff check_87b30ca91a15_31 e
example : tests check_87b30ca91a15_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第四十五条（节选）　审计机关应当依法向本级人民政府提出本级预算执行和其他财政收支的审计结果报告、绩效审计结果报告和专项审计调查结果报告。
报告报送要求
-/
def check_b27ad4300a79_45 : Rule := ⟨"审计机关", some "依法", "向本级人民政府提出本级预算执行和其他财政收支的审计结果报告、绩效审计结果报告和专项审计调查结果", none, .report, "报告", ""⟩
theorem rule_b27ad4300a79_45 (e : Evidence) :
    review check_b27ad4300a79_45 e = .missing ↔ gap check_b27ad4300a79_45 e :=
  gap_iff check_b27ad4300a79_45 e
example : tests check_b27ad4300a79_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十七条（节选）　在机关、团体、企业事业单位工作的青年入伍，原单位应当发给离职当月的全部工资、奖金及各种补贴。
文件送达要求
-/
def check_b1f4b07838ae_27 : Rule := ⟨"在机关、团体、企业事业单位工作的青年入伍，原单位", none, "", none, .deliver, "发给", "离职当月的全部工资、奖金及各种补贴"⟩
theorem rule_b1f4b07838ae_27 (e : Evidence) :
    review check_b1f4b07838ae_27 e = .missing ↔ gap check_b1f4b07838ae_27 e :=
  gap_iff check_b1f4b07838ae_27 e
example : tests check_b1f4b07838ae_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十一条（节选）　志愿服务活动的经费的筹集、使用和管理情况应当向社会公开，
公示公开要求
-/
def check_d543a621503f_31 : Rule := ⟨"志愿服务活动的经费的筹集、使用和管理情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_d543a621503f_31 (e : Evidence) :
    review check_d543a621503f_31 e = .missing ↔ gap check_d543a621503f_31 e :=
  gap_iff check_d543a621503f_31 e
example : tests check_d543a621503f_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第十九条（节选）　村民委员会成员正式候选人名单，应当在选举日的五日前分不同职务按照姓氏笔画顺序张榜公布。
公示公开要求
-/
def check_996a48c15d98_19 : Rule := ⟨"村民委员会成员正式候选人名单，", none, "在选举日的五日前分不同职务按照姓氏笔画顺序张榜", none, .publish, "公布", ""⟩
theorem rule_996a48c15d98_19 (e : Evidence) :
    review check_996a48c15d98_19 e = .missing ↔ gap check_996a48c15d98_19 e :=
  gap_iff check_996a48c15d98_19 e
example : tests check_996a48c15d98_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第三十四条（节选）　乡、民族乡、镇人民政府应当将新当选的村民委员会成员名单予以公告。
公示公开要求
-/
def check_996a48c15d98_34 : Rule := ⟨"乡、民族乡、镇人民政府", none, "将新当选的村民委员会成员名单", some "予以", .publish, "公告", ""⟩
theorem rule_996a48c15d98_34 (e : Evidence) :
    review check_996a48c15d98_34 e = .missing ↔ gap check_996a48c15d98_34 e :=
  gap_iff check_996a48c15d98_34 e
example : tests check_996a48c15d98_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十六条（节选）　从本省以外属于同一适宜生态区的地域引种林木良种的，引种者应当将引种的品种和区域报省人民政府林业主管部门备案。
登记备案要求
-/
def check_061885a49bbc_16 : Rule := ⟨"从本省以外属于同一适宜生态区的地域引种林木良种的，引种者", none, "将引种的品种和区域报省人民政府林业主管部门", none, .register, "备案", ""⟩
theorem rule_061885a49bbc_16 (e : Evidence) :
    review check_061885a49bbc_16 e = .missing ↔ gap check_061885a49bbc_16 e :=
  gap_iff check_061885a49bbc_16 e
example : tests check_061885a49bbc_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第十六条（节选）　具有学位授予资格的民办高等学校，对符合学位授予条件的受教育者，还应当发给学位证书。
文件送达要求
-/
def check_f367c1328ca0_16 : Rule := ⟨"具有学位授予资格的民办高等学校，对符合学位授予条件的受教育者，还", none, "", none, .deliver, "发给", "学位证书"⟩
theorem rule_f367c1328ca0_16 (e : Evidence) :
    review check_f367c1328ca0_16 e = .missing ↔ gap check_f367c1328ca0_16 e :=
  gap_iff check_f367c1328ca0_16 e
example : tests check_f367c1328ca0_16 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第八条（节选）　为教学和科学研究等开展临时气候资源探测的，探测开展后三个月内应当报省气象主管机构备案。
登记备案要求
-/
def check_0e237a72c83b_8 : Rule := ⟨"为教学和科学研究等开展临时气候资源探测的，探测开展后三个月内", none, "报省气象主管机构", none, .register, "备案", ""⟩
theorem rule_0e237a72c83b_8 (e : Evidence) :
    review check_0e237a72c83b_8 e = .missing ↔ gap check_0e237a72c83b_8 e :=
  gap_iff check_0e237a72c83b_8 e
example : tests check_0e237a72c83b_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第十四条（节选）　县级以上人民政府水行政主管部门应当将河道采砂规划确定的禁采区和禁采期予以公告，
公示公开要求
-/
def check_7414f8ad09ff_14 : Rule := ⟨"县级以上人民政府水行政主管部门", none, "将河道采砂规划确定的禁采区和禁采期", some "予以", .publish, "公告", ""⟩
theorem rule_7414f8ad09ff_14 (e : Evidence) :
    review check_7414f8ad09ff_14 e = .missing ↔ gap check_7414f8ad09ff_14 e :=
  gap_iff check_7414f8ad09ff_14 e
example : tests check_7414f8ad09ff_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第十二条（节选）　经批准的湿地保护规划，应当向社会公布。
公示公开要求
-/
def check_017f367cf7cb_12 : Rule := ⟨"经批准的湿地保护规划，", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_017f367cf7cb_12 (e : Evidence) :
    review check_017f367cf7cb_12 e = .missing ↔ gap check_017f367cf7cb_12 e :=
  gap_iff check_017f367cf7cb_12 e
example : tests check_017f367cf7cb_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第三十一条（节选）　设区的市、县（市、区）人民政府生活垃圾管理部门应当公布大件垃圾收集、运输单位名单和联系方式。
公示公开要求
-/
def check_65e1f07e5d9b_31 : Rule := ⟨"设区的市、县（市、区）人民政府生活垃圾管理部门", none, "", none, .publish, "公布", "大件垃圾收集、运输单位名单和联系方式"⟩
theorem rule_65e1f07e5d9b_31 (e : Evidence) :
    review check_65e1f07e5d9b_31 e = .missing ↔ gap check_65e1f07e5d9b_31 e :=
  gap_iff check_65e1f07e5d9b_31 e
example : tests check_65e1f07e5d9b_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_797d3d25c0f4_47 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_797d3d25c0f4_47 (e : Evidence) :
    review check_797d3d25c0f4_47 e = .missing ↔ gap check_797d3d25c0f4_47 e :=
  gap_iff check_797d3d25c0f4_47 e
example : tests check_797d3d25c0f4_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第二十六条（节选）　职工代表大会决议和职工代表提案的落实情况应当向下次职工代表大会报告。
报告报送要求
-/
def check_e4717c4274ad_26 : Rule := ⟨"职工代表大会决议和职工代表提案的落实情况", none, "向下次职工代表大会", none, .report, "报告", ""⟩
theorem rule_e4717c4274ad_26 (e : Evidence) :
    review check_e4717c4274ad_26 e = .missing ↔ gap check_e4717c4274ad_26 e :=
  gap_iff check_e4717c4274ad_26 e
example : tests check_e4717c4274ad_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三十一条（节选）　企业、事业单位以及其他组织工会委员会应当于职工代表大会闭会七日内将会议的有关情况报上一级工会备案。
登记备案要求
-/
def check_e4717c4274ad_31 : Rule := ⟨"企业、事业单位以及其他组织工会委员会", none, "于职工代表大会闭会七日内将会议的有关情况报上一级工会", none, .register, "备案", ""⟩
theorem rule_e4717c4274ad_31 (e : Evidence) :
    review check_e4717c4274ad_31 e = .missing ↔ gap check_e4717c4274ad_31 e :=
  gap_iff check_e4717c4274ad_31 e
example : tests check_e4717c4274ad_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第十条（节选）　县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查，应当对非物质文化遗产予以认定、记录，
登记备案要求
-/
def check_116bace29055_10 : Rule := ⟨"县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查，", none, "对非物质文化遗产予以认定、", none, .register, "记录", ""⟩
theorem rule_116bace29055_10 (e : Evidence) :
    review check_116bace29055_10 e = .missing ↔ gap check_116bace29055_10 e :=
  gap_iff check_116bace29055_10 e
example : tests check_116bace29055_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二十三条（节选）　县级以上人民代表大会批准预算的决议和大会主席团通过的审查结果报告应当向社会公布。
公示公开要求
-/
def check_3bed69c150c6_23 : Rule := ⟨"县级以上人民代表大会批准预算的决议和大会主席团通过的审查结果报告", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_3bed69c150c6_23 (e : Evidence) :
    review check_3bed69c150c6_23 e = .missing ↔ gap check_3bed69c150c6_23 e :=
  gap_iff check_3bed69c150c6_23 e
example : tests check_3bed69c150c6_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二十八条（节选）　人民政府应当依法将研究处理情况向本级人民代表大会常务委员会提出书面报告。
报告报送要求
-/
def check_3bed69c150c6_28 : Rule := ⟨"人民政府", some "依法", "将研究处理情况向本级人民代表大会常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_3bed69c150c6_28 (e : Evidence) :
    review check_3bed69c150c6_28 e = .missing ↔ gap check_3bed69c150c6_28 e :=
  gap_iff check_3bed69c150c6_28 e
example : tests check_3bed69c150c6_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第十四条（节选）　食品小作坊、小餐饮还应当公示食品添加剂使用情况，
公示公开要求
-/
def check_b335a1bc4d0c_14 : Rule := ⟨"食品小作坊、小餐饮还", none, "", none, .publish, "公示", "食品添加剂使用情况"⟩
theorem rule_b335a1bc4d0c_14 (e : Evidence) :
    review check_b335a1bc4d0c_14 e = .missing ↔ gap check_b335a1bc4d0c_14 e :=
  gap_iff check_b335a1bc4d0c_14 e
example : tests check_b335a1bc4d0c_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第三十五条（节选）　乡镇、街道便民服务中心应当公示申请人需要提交的全部材料目录和示范文本，
公示公开要求
-/
def check_b335a1bc4d0c_35 : Rule := ⟨"乡镇、街道便民服务中心", none, "", none, .publish, "公示", "申请人需要提交的全部材料目录和示范文本"⟩
theorem rule_b335a1bc4d0c_35 (e : Evidence) :
    review check_b335a1bc4d0c_35 e = .missing ↔ gap check_b335a1bc4d0c_35 e :=
  gap_iff check_b335a1bc4d0c_35 e
example : tests check_b335a1bc4d0c_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
