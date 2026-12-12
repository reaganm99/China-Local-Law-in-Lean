import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第七十六条（节选）　乡村振兴规划及其执行情况应当依法向社会公开，
公示公开要求
-/
def check_445e192f3103_76 : Rule := ⟨"乡村振兴规划及其执行情况", some "依法", "向社会", none, .publish, "公开", ""⟩
theorem rule_445e192f3103_76 (e : Evidence) :
    review check_445e192f3103_76 e = .missing ↔ gap check_445e192f3103_76 e :=
  gap_iff check_445e192f3103_76 e
example : tests check_445e192f3103_76 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二十五条（节选）　对以代表团名义提出的建议、批评和意见，应当答复相关选举单位。
通知告知要求
-/
def check_94d34cf9a1e6_25 : Rule := ⟨"对以代表团名义提出的建议、批评和意见，", none, "", none, .notify, "答复", "相关选举单位"⟩
theorem rule_94d34cf9a1e6_25 (e : Evidence) :
    review check_94d34cf9a1e6_25 e = .missing ↔ gap check_94d34cf9a1e6_25 e :=
  gap_iff check_94d34cf9a1e6_25 e
example : tests check_94d34cf9a1e6_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二十六条（节选）　省人民政府各部门的答复，还应当抄送省人民政府办公厅。
报告报送要求
-/
def check_94d34cf9a1e6_26 : Rule := ⟨"省人民政府各部门的答复，还", none, "", none, .report, "抄送", "省人民政府办公厅"⟩
theorem rule_94d34cf9a1e6_26 (e : Evidence) :
    review check_94d34cf9a1e6_26 e = .missing ↔ gap check_94d34cf9a1e6_26 e :=
  gap_iff check_94d34cf9a1e6_26 e
example : tests check_94d34cf9a1e6_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十七条（节选）　调查委员会应当向常务委员会提出调查报告。
报告报送要求
-/
def check_f38deb8c9401_27 : Rule := ⟨"调查委员会", none, "向常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_f38deb8c9401_27 (e : Evidence) :
    review check_f38deb8c9401_27 e = .missing ↔ gap check_f38deb8c9401_27 e :=
  gap_iff check_f38deb8c9401_27 e
example : tests check_f38deb8c9401_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十一条（节选）　有关机关应当自交办之日起三个月内将研究处理情况向常务委员会提出书面报告。
报告报送要求
-/
def check_f38deb8c9401_31 : Rule := ⟨"有关机关", none, "自交办之日起三个月内将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_f38deb8c9401_31 (e : Evidence) :
    review check_f38deb8c9401_31 e = .missing ↔ gap check_f38deb8c9401_31 e :=
  gap_iff check_f38deb8c9401_31 e
example : tests check_f38deb8c9401_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十三条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当自交办之日起三个月内向常务委员会提交研究处理情况报告。
报告报送要求
-/
def check_f38deb8c9401_33 : Rule := ⟨"专题询问中提出的意见交由有关机关研究处理，有关机关", none, "自交办之日起三个月内向常务委员会提交研究处理情况", none, .report, "报告", ""⟩
theorem rule_f38deb8c9401_33 (e : Evidence) :
    review check_f38deb8c9401_33 e = .missing ↔ gap check_f38deb8c9401_33 e :=
  gap_iff check_f38deb8c9401_33 e
example : tests check_f38deb8c9401_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十五条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_d63fdf5fb53d_15 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_d63fdf5fb53d_15 (e : Evidence) :
    review check_d63fdf5fb53d_15 e = .missing ↔ gap check_d63fdf5fb53d_15 e :=
  gap_iff check_d63fdf5fb53d_15 e
example : tests check_d63fdf5fb53d_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三十六条（节选）　省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院应当向会议提出工作报告。
报告报送要求
-/
def check_d63fdf5fb53d_36 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院", none, "向会议提出工作", none, .report, "报告", ""⟩
theorem rule_d63fdf5fb53d_36 (e : Evidence) :
    review check_d63fdf5fb53d_36 e = .missing ↔ gap check_d63fdf5fb53d_36 e :=
  gap_iff check_d63fdf5fb53d_36 e
example : tests check_d63fdf5fb53d_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第十三条（节选）　本省设立的研究开发机构、高等院校应当向其主管部门提交科技成果转化情况年度报告，
报告报送要求
-/
def check_4624ad00a18e_13 : Rule := ⟨"本省设立的研究开发机构、高等院校", none, "向其主管部门", none, .report, "提交", "科技成果转化情况年度报告"⟩
theorem rule_4624ad00a18e_13 (e : Evidence) :
    review check_4624ad00a18e_13 e = .missing ↔ gap check_4624ad00a18e_13 e :=
  gap_iff check_4624ad00a18e_13 e
example : tests check_4624ad00a18e_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第三十二条（节选）　各政党、各人民团体和选民推荐的代表候选人都应列入初步代表候选人名单，初步代表候选人的名单及代表候选人的基本情况应当在选举日的十五日以前公布，
公示公开要求
-/
def check_b609e7393bec_32 : Rule := ⟨"各政党、各人民团体和选民推荐的代表候选人都应列入初步代表候选人名单，初步代表候选人的名单及代表候选人的基本情况", none, "在选举日的十五日以前", none, .publish, "公布", ""⟩
theorem rule_b609e7393bec_32 (e : Evidence) :
    review check_b609e7393bec_32 e = .missing ↔ gap check_b609e7393bec_32 e :=
  gap_iff check_b609e7393bec_32 e
example : tests check_b609e7393bec_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第十二条（节选）　有关国家机关和组织依照地方性法规、自治条例、单行条例（以下统称法规）的明确要求对专门事项作出的配套规范性文件，应当报送法规制定机关备案；
登记备案要求
-/
def check_cb0b626188a9_12 : Rule := ⟨"有关国家机关和组织依照地方性法规、自治条例、单行条例（以下统称法规）的明确要求对专门事项作出的配套规范性文件，", none, "报送法规制定机关", none, .register, "备案", ""⟩
theorem rule_cb0b626188a9_12 (e : Evidence) :
    review check_cb0b626188a9_12 e = .missing ↔ gap check_cb0b626188a9_12 e :=
  gap_iff check_cb0b626188a9_12 e
example : tests check_cb0b626188a9_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第十条（节选）　对社会关注度高的重大事项，应当公开相关信息，
公示公开要求
-/
def check_f34db8474072_10 : Rule := ⟨"对社会关注度高的重大事项，", none, "", none, .publish, "公开", "相关信息"⟩
theorem rule_f34db8474072_10 (e : Evidence) :
    review check_f34db8474072_10 e = .missing ↔ gap check_f34db8474072_10 e :=
  gap_iff check_f34db8474072_10 e
example : tests check_f34db8474072_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第三十四条（节选）　征地补偿安置协议签订期限内，个别确实难以达成协议的，县级以上人民政府应当记录在案，
登记备案要求
-/
def check_818527fe48c0_34 : Rule := ⟨"征地补偿安置协议签订期限内，个别确实难以达成协议的，县级以上人民政府", none, "", none, .register, "记录", "在案"⟩
theorem rule_818527fe48c0_34 (e : Evidence) :
    review check_818527fe48c0_34 e = .missing ↔ gap check_818527fe48c0_34 e :=
  gap_iff check_818527fe48c0_34 e
example : tests check_818527fe48c0_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第十二条（节选）　地方志书、综合年鉴出版后三个月内，应当报送上级人民政府负责地方志工作的机构备案。
登记备案要求
-/
def check_c89f8631037f_12 : Rule := ⟨"地方志书、综合年鉴出版后三个月内，", none, "报送上级人民政府负责地方志工作的机构", none, .register, "备案", ""⟩
theorem rule_c89f8631037f_12 (e : Evidence) :
    review check_c89f8631037f_12 e = .missing ↔ gap check_c89f8631037f_12 e :=
  gap_iff check_c89f8631037f_12 e
example : tests check_c89f8631037f_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_cd18224d19e5_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_cd18224d19e5_38 (e : Evidence) :
    review check_cd18224d19e5_38 e = .missing ↔ gap check_cd18224d19e5_38 e :=
  gap_iff check_cd18224d19e5_38 e
example : tests check_cd18224d19e5_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十一条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_cd18224d19e5_71 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_cd18224d19e5_71 (e : Evidence) :
    review check_cd18224d19e5_71 e = .missing ↔ gap check_cd18224d19e5_71 e :=
  gap_iff check_cd18224d19e5_71 e
example : tests check_cd18224d19e5_71 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第二十三条（节选）　因道路交通管制、工程建设、举办重大活动等特殊情况影响城市公共汽电车运行的，有关部门应当提前告知城市交通运输主管部门，
通知告知要求
-/
def check_4f7b9d5e80c3_23 : Rule := ⟨"因道路交通管制、工程建设、举办重大活动等特殊情况影响城市公共汽电车运行的，有关部门", some "提前", "", none, .notify, "告知", "城市交通运输主管部门"⟩
theorem rule_4f7b9d5e80c3_23 (e : Evidence) :
    review check_4f7b9d5e80c3_23 e = .missing ↔ gap check_4f7b9d5e80c3_23 e :=
  gap_iff check_4f7b9d5e80c3_23 e
example : tests check_4f7b9d5e80c3_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第三十八条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_0ca52f429a69_38 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_0ca52f429a69_38 (e : Evidence) :
    review check_0ca52f429a69_38 e = .missing ↔ gap check_0ca52f429a69_38 e :=
  gap_iff check_0ca52f429a69_38 e
example : tests check_0ca52f429a69_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十四条（节选）　国民经济和社会发展五年规划实施的中期阶段，人民政府应当将规划实施情况的中期评估报告，
报告报送要求
-/
def check_8c311be551e7_24 : Rule := ⟨"国民经济和社会发展五年规划实施的中期阶段，人民政府", none, "将规划实施情况的中期评估", none, .report, "报告", ""⟩
theorem rule_8c311be551e7_24 (e : Evidence) :
    review check_8c311be551e7_24 e = .missing ↔ gap check_8c311be551e7_24 e :=
  gap_iff check_8c311be551e7_24 e
example : tests check_8c311be551e7_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十二条（节选）　常务委员会负责备案审查的工作机构应当向主任会议报告年度规范性文件备案审查工作的情况。
报告报送要求
-/
def check_8c311be551e7_52 : Rule := ⟨"常务委员会负责备案审查的工作机构", none, "向主任会议", none, .report, "报告", "年度规范性文件备案审查工作的情况"⟩
theorem rule_8c311be551e7_52 (e : Evidence) :
    review check_8c311be551e7_52 e = .missing ↔ gap check_8c311be551e7_52 e :=
  gap_iff check_8c311be551e7_52 e
example : tests check_8c311be551e7_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十三条（节选）　外省勘察设计单位在本省承包勘察设计业务，应当向省人民政府住房和城乡建设主管部门报送企业基本信息。
报告报送要求
-/
def check_35b941641280_13 : Rule := ⟨"外省勘察设计单位在本省承包勘察设计业务，", none, "向省人民政府住房和城乡建设主管部门", none, .report, "报送", "企业基本信息"⟩
theorem rule_35b941641280_13 (e : Evidence) :
    review check_35b941641280_13 e = .missing ↔ gap check_35b941641280_13 e :=
  gap_iff check_35b941641280_13 e
example : tests check_35b941641280_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十一条（节选）　设计文件中选用的材料、构配件、设备，应当注明其规格、型号、性能等技术指标，
登记备案要求
-/
def check_35b941641280_21 : Rule := ⟨"设计文件中选用的材料、构配件、设备，", none, "", none, .register, "注明", "其规格、型号、性能等技术指标"⟩
theorem rule_35b941641280_21 (e : Evidence) :
    review check_35b941641280_21 e = .missing ↔ gap check_35b941641280_21 e :=
  gap_iff check_35b941641280_21 e
example : tests check_35b941641280_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第九条（节选）　省级以下文物保护单位记录档案应当报该级文物保护单位的上级人民政府文物行政部门备案，
登记备案要求
-/
def check_79b0a8d5c013_9 : Rule := ⟨"省级以下文物保护单位记录档案", none, "报该级文物保护单位的上级人民政府文物行政部门", none, .register, "备案", ""⟩
theorem rule_79b0a8d5c013_9 (e : Evidence) :
    review check_79b0a8d5c013_9 e = .missing ↔ gap check_79b0a8d5c013_9 e :=
  gap_iff check_79b0a8d5c013_9 e
example : tests check_79b0a8d5c013_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第五十六条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_d30df981da4e_56 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_d30df981da4e_56 (e : Evidence) :
    review check_d30df981da4e_56 e = .missing ↔ gap check_d30df981da4e_56 e :=
  gap_iff check_d30df981da4e_56 e
example : tests check_d30df981da4e_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第三十二条（节选）　企业执行自行制定的企业标准的，还应当公开其产品、服务的功能指标和产品性能指标。
公示公开要求
-/
def check_ba6f621dd53e_32 : Rule := ⟨"企业执行自行制定的企业标准的，还", none, "", none, .publish, "公开", "其产品、服务的功能指标和产品性能指标"⟩
theorem rule_ba6f621dd53e_32 (e : Evidence) :
    review check_ba6f621dd53e_32 e = .missing ↔ gap check_ba6f621dd53e_32 e :=
  gap_iff check_ba6f621dd53e_32 e
example : tests check_ba6f621dd53e_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十六条（节选）　在本省注册并从事气象信息服务活动的单位应当向省气象主管机构备案，
登记备案要求
-/
def check_948b9a0cbd3d_16 : Rule := ⟨"在本省注册并从事气象信息服务活动的单位", none, "向省气象主管机构", none, .register, "备案", ""⟩
theorem rule_948b9a0cbd3d_16 (e : Evidence) :
    review check_948b9a0cbd3d_16 e = .missing ↔ gap check_948b9a0cbd3d_16 e :=
  gap_iff check_948b9a0cbd3d_16 e
example : tests check_948b9a0cbd3d_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第四十四条（节选）　从事机动车销售和售后服务的经营者，应当公开商品和服务的真实完整信息，
公示公开要求
-/
def check_e9cd50e8c94a_44 : Rule := ⟨"从事机动车销售和售后服务的经营者，", none, "", none, .publish, "公开", "商品和服务的真实完整信息"⟩
theorem rule_e9cd50e8c94a_44 (e : Evidence) :
    review check_e9cd50e8c94a_44 e = .missing ↔ gap check_e9cd50e8c94a_44 e :=
  gap_iff check_e9cd50e8c94a_44 e
example : tests check_e9cd50e8c94a_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第六十六条（节选）　县级以上人民政府及其有关部门，应当依法公开生态环境保护相关信息，
公示公开要求
-/
def check_e8d0998cc9fc_66 : Rule := ⟨"县级以上人民政府及其有关部门，", some "依法", "", none, .publish, "公开", "生态环境保护相关信息"⟩
theorem rule_e8d0998cc9fc_66 (e : Evidence) :
    review check_e8d0998cc9fc_66 e = .missing ↔ gap check_e8d0998cc9fc_66 e :=
  gap_iff check_e8d0998cc9fc_66 e
example : tests check_e8d0998cc9fc_66 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第二十七条（节选）　市（州）、县（市、区）人民政府粮食应急预案应当报上一级人民政府粮食和储备主管部门备案。
登记备案要求
-/
def check_48e77c1b2f4f_27 : Rule := ⟨"市（州）、县（市、区）人民政府粮食应急预案", none, "报上一级人民政府粮食和储备主管部门", none, .register, "备案", ""⟩
theorem rule_48e77c1b2f4f_27 (e : Evidence) :
    review check_48e77c1b2f4f_27 e = .missing ↔ gap check_48e77c1b2f4f_27 e :=
  gap_iff check_48e77c1b2f4f_27 e
example : tests check_48e77c1b2f4f_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第十二条（节选）　红色资源名录应当载明红色资源的名称、类型、历史时期、产权归属、保护责任人等内容。
登记备案要求
-/
def check_72d025b3457e_12 : Rule := ⟨"红色资源名录", none, "", none, .register, "载明", "红色资源的名称、类型、历史时期、产权归属、保护责任人等内容"⟩
theorem rule_72d025b3457e_12 (e : Evidence) :
    review check_72d025b3457e_12 e = .missing ↔ gap check_72d025b3457e_12 e :=
  gap_iff check_72d025b3457e_12 e
example : tests check_72d025b3457e_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第二十七条（节选）　县级以上人民政府每年应当发布草原防火期通告，
公示公开要求
-/
def check_85509be71e2d_27 : Rule := ⟨"县级以上人民政府每年", none, "", none, .publish, "发布", "草原防火期通告"⟩
theorem rule_85509be71e2d_27 (e : Evidence) :
    review check_85509be71e2d_27 e = .missing ↔ gap check_85509be71e2d_27 e :=
  gap_iff check_85509be71e2d_27 e
example : tests check_85509be71e2d_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第二十七条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_219ff7648ca9_27 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_219ff7648ca9_27 (e : Evidence) :
    review check_219ff7648ca9_27 e = .missing ↔ gap check_219ff7648ca9_27 e :=
  gap_iff check_219ff7648ca9_27 e
example : tests check_219ff7648ca9_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第二十九条（节选）　巡查和处理情况应当记录留存。
登记备案要求
-/
def check_72b5d14dd88c_29 : Rule := ⟨"巡查和处理情况", none, "", none, .register, "记录", "留存"⟩
theorem rule_72b5d14dd88c_29 (e : Evidence) :
    review check_72b5d14dd88c_29 e = .missing ↔ gap check_72b5d14dd88c_29 e :=
  gap_iff check_72b5d14dd88c_29 e
example : tests check_72b5d14dd88c_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第二十一条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_47e0ed5558c2_21 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_47e0ed5558c2_21 (e : Evidence) :
    review check_47e0ed5558c2_21 e = .missing ↔ gap check_47e0ed5558c2_21 e :=
  gap_iff check_47e0ed5558c2_21 e
example : tests check_47e0ed5558c2_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第二十八条（节选）　食品小作坊、小餐饮店、小食杂店登记证应当载明名称、生产经营者姓名和身份证号、生产加工食品品种明细、生产经营项目、生产经营场所地址、登记证编号、有效期、发证机关以及发证日期等信息。
登记备案要求
-/
def check_3ca79ad0afe8_28 : Rule := ⟨"食品小作坊、小餐饮店、小食杂店登记证", none, "", none, .register, "载明", "名称、生产经营者姓名和身份证号、生产加工食品品种明细、生产经营项目、生产经营场所地址、登记证编号、有效期、发证机关以及发证日期等信息"⟩
theorem rule_3ca79ad0afe8_28 (e : Evidence) :
    review check_3ca79ad0afe8_28 e = .missing ↔ gap check_3ca79ad0afe8_28 e :=
  gap_iff check_3ca79ad0afe8_28 e
example : tests check_3ca79ad0afe8_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三十五条（节选）　高速公路监督检查人员进行监督检查时，应当将监督检查的情况和处理结果予以记录，
登记备案要求
-/
def check_b7611b55c640_35 : Rule := ⟨"高速公路监督检查人员进行监督检查时，", none, "将监督检查的情况和处理结果", some "予以", .register, "记录", ""⟩
theorem rule_b7611b55c640_35 (e : Evidence) :
    review check_b7611b55c640_35 e = .missing ↔ gap check_b7611b55c640_35 e :=
  gap_iff check_b7611b55c640_35 e
example : tests check_b7611b55c640_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第五十二条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_39b7b0810824_52 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_39b7b0810824_52 (e : Evidence) :
    review check_39b7b0810824_52 e = .missing ↔ gap check_39b7b0810824_52 e :=
  gap_iff check_39b7b0810824_52 e
example : tests check_39b7b0810824_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
