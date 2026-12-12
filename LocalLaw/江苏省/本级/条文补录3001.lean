import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十二条（节选）　两个以上从业单位组成联合体共同勘察、设计、施工、监理的，联合体各方应当签订协议，
签署事项核对
-/
def check_9b3bd28c1598_22 : Rule := ⟨"两个以上从业单位组成联合体共同勘察、设计、施工、监理的，联合体各方", .sign, none, "签订", "协议", []⟩
theorem rule_9b3bd28c1598_22 (e : Evidence) :
    review check_9b3bd28c1598_22 e = .unmet ↔ deficient check_9b3bd28c1598_22 e :=
  gap_iff check_9b3bd28c1598_22 e
example : tests check_9b3bd28c1598_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第十五条（节选）　机关、团体、事业单位应当明确一名负责人，
明确事项核对
-/
def check_eb2e8e50a99c_15 : Rule := ⟨"机关、团体、事业单位", .specify, none, "明确", "一名负责人", []⟩
theorem rule_eb2e8e50a99c_15 (e : Evidence) :
    review check_eb2e8e50a99c_15 e = .unmet ↔ deficient check_eb2e8e50a99c_15 e :=
  gap_iff check_eb2e8e50a99c_15 e
example : tests check_eb2e8e50a99c_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十三条（节选）　对于列入常务委员会会议议程的议案，提议案机关、有关专门委员会和常务委员会工作机构应当提供相关资料。
文书及材料核对
-/
def check_4ed353778875_23 : Rule := ⟨"对于列入常务委员会会议议程的议案，提议案机关、有关专门委员会和常务委员会工作机构", .submit, none, "提供", "相关资料", []⟩
theorem rule_4ed353778875_23 (e : Evidence) :
    review check_4ed353778875_23 e = .unmet ↔ deficient check_4ed353778875_23 e :=
  gap_iff check_4ed353778875_23 e
example : tests check_4ed353778875_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十八条（节选）　利用本省财政性资金设立的应用类科技计划项目，项目立项单位与项目承担单位在签订项目合同时，应当明确成果转化义务，
明确事项核对
-/
def check_dffa907e08c8_18 : Rule := ⟨"利用本省财政性资金设立的应用类科技计划项目，项目立项单位与项目承担单位在签订项目合同时，", .specify, none, "明确", "成果转化义务", []⟩
theorem rule_dffa907e08c8_18 (e : Evidence) :
    review check_dffa907e08c8_18 e = .unmet ↔ deficient check_dffa907e08c8_18 e :=
  gap_iff check_dffa907e08c8_18 e
example : tests check_dffa907e08c8_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第四条（节选）　清单应当明确事项名称、服务方式、责任部门等内容。
明确事项核对
-/
def check_1339a8b75b42_4 : Rule := ⟨"清单", .specify, none, "明确", "事项名称、服务方式、责任部门等内容", []⟩
theorem rule_1339a8b75b42_4 (e : Evidence) :
    review check_1339a8b75b42_4 e = .unmet ↔ deficient check_1339a8b75b42_4 e :=
  gap_iff check_1339a8b75b42_4 e
example : tests check_1339a8b75b42_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第三条（节选）　用人单位与劳动者建立劳动关系，应当订立书面劳动合同。
签署事项核对
-/
def check_8878110c6bcf_3 : Rule := ⟨"用人单位与劳动者建立劳动关系，", .sign, none, "订立", "书面劳动合同", []⟩
theorem rule_8878110c6bcf_3 (e : Evidence) :
    review check_8878110c6bcf_3 e = .unmet ↔ deficient check_8878110c6bcf_3 e :=
  gap_iff check_8878110c6bcf_3 e
example : tests check_8878110c6bcf_3 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第二十四条（节选）　高新技术在产业化过程中，应当明确高新技术产权归属，
明确事项核对
-/
def check_84326c0042c0_24 : Rule := ⟨"高新技术在产业化过程中，", .specify, none, "明确", "高新技术产权归属", []⟩
theorem rule_84326c0042c0_24 (e : Evidence) :
    review check_84326c0042c0_24 e = .unmet ↔ deficient check_84326c0042c0_24 e :=
  gap_iff check_84326c0042c0_24 e
example : tests check_84326c0042c0_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第十二条（节选）　国土空间总体规划应当包括规划目标、范围期限、空间格局、空间分区和用途管制、近期规划和实施措施等内容。
明确事项核对
-/
def check_9ab3ca9b6267_12 : Rule := ⟨"国土空间总体规划", .specify, none, "包括", "规划目标、范围期限、空间格局、空间分区和用途管制、近期规划和实施措施等内容", []⟩
theorem rule_9ab3ca9b6267_12 (e : Evidence) :
    review check_9ab3ca9b6267_12 e = .unmet ↔ deficient check_9ab3ca9b6267_12 e :=
  gap_iff check_9ab3ca9b6267_12 e
example : tests check_9ab3ca9b6267_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十条（节选）　县级以上的地方各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当明确负责与代表联络的机构和人员，
明确事项核对
-/
def check_082aca1a2496_40 : Rule := ⟨"县级以上的地方各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", .specify, none, "明确", "负责与代表联络的机构和人员", []⟩
theorem rule_082aca1a2496_40 (e : Evidence) :
    review check_082aca1a2496_40 e = .unmet ↔ deficient check_082aca1a2496_40 e :=
  gap_iff check_082aca1a2496_40 e
example : tests check_082aca1a2496_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第二十四条（节选）　进行农业技术转让、技术服务、技术承包、技术咨询和技术入股，当事人各方应当订立合同，
签署事项核对
-/
def check_ca67efd60384_24 : Rule := ⟨"进行农业技术转让、技术服务、技术承包、技术咨询和技术入股，当事人各方", .sign, none, "订立", "合同", []⟩
theorem rule_ca67efd60384_24 (e : Evidence) :
    review check_ca67efd60384_24 e = .unmet ↔ deficient check_ca67efd60384_24 e :=
  gap_iff check_ca67efd60384_24 e
example : tests check_ca67efd60384_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二十一条（节选）　广告主、广告经营者、广告发布者之间在广告活动中应当依法订立书面合同。
签署事项核对
-/
def check_48cf6f57df5d_21 : Rule := ⟨"广告主、广告经营者、广告发布者之间在广告活动中", .sign, some "依法", "订立", "书面合同", []⟩
theorem rule_48cf6f57df5d_21 (e : Evidence) :
    review check_48cf6f57df5d_21 e = .unmet ↔ deficient check_48cf6f57df5d_21 e :=
  gap_iff check_48cf6f57df5d_21 e
example : tests check_48cf6f57df5d_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十六条（节选）　省人民政府制定基本公共文化服务实施标准，设区的市、县（市、区）人民政府制定公共文化服务目录，应当明确广播电视公共服务的内容和要求，
明确事项核对
-/
def check_5d84512d94fc_36 : Rule := ⟨"省人民政府制定基本公共文化服务实施标准，设区的市、县（市、区）人民政府制定公共文化服务目录，", .specify, none, "明确", "广播电视公共服务的内容和要求", []⟩
theorem rule_5d84512d94fc_36 (e : Evidence) :
    review check_5d84512d94fc_36 e = .unmet ↔ deficient check_5d84512d94fc_36 e :=
  gap_iff check_5d84512d94fc_36 e
example : tests check_5d84512d94fc_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第二十五条（节选）　遗体接受单位应当告知捐献执行人火化时间。
说明与告知内容核对
-/
def check_13b1277af2ef_25 : Rule := ⟨"遗体接受单位", .explain, none, "告知", "捐献执行人火化时间", []⟩
theorem rule_13b1277af2ef_25 (e : Evidence) :
    review check_13b1277af2ef_25 e = .unmet ↔ deficient check_13b1277af2ef_25 e :=
  gap_iff check_13b1277af2ef_25 e
example : tests check_13b1277af2ef_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第十一条（节选）　县级以上地方人民政府消防安全委员会办公室设在消防救援机构，乡镇人民政府、街道办事处应当明确人员承担消防安全委员会的日常工作。
明确事项核对
-/
def check_01a9c73ee46d_11 : Rule := ⟨"县级以上地方人民政府消防安全委员会办公室设在消防救援机构，乡镇人民政府、街道办事处", .specify, none, "明确", "人员承担消防安全委员会的日常工作", []⟩
theorem rule_01a9c73ee46d_11 (e : Evidence) :
    review check_01a9c73ee46d_11 e = .unmet ↔ deficient check_01a9c73ee46d_11 e :=
  gap_iff check_01a9c73ee46d_11 e
example : tests check_01a9c73ee46d_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第四十四条（节选）　林业等有关部门应当公开办事制度、办事程序，
公示材料内容核对
-/
def check_76bd6ac33b75_44 : Rule := ⟨"林业等有关部门", .publish, none, "公开", "办事制度、办事程序", []⟩
theorem rule_76bd6ac33b75_44 (e : Evidence) :
    review check_76bd6ac33b75_44 e = .unmet ↔ deficient check_76bd6ac33b75_44 e :=
  gap_iff check_76bd6ac33b75_44 e
example : tests check_76bd6ac33b75_44 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十三条（节选）　红十字会应当明确承担监事会工作的机构，
明确事项核对
-/
def check_b65dfe32da79_13 : Rule := ⟨"红十字会", .specify, none, "明确", "承担监事会工作的机构", []⟩
theorem rule_b65dfe32da79_13 (e : Evidence) :
    review check_b65dfe32da79_13 e = .unmet ↔ deficient check_b65dfe32da79_13 e :=
  gap_iff check_b65dfe32da79_13 e
example : tests check_b65dfe32da79_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第十八条（节选）　行政机关应当通知利害关系人参与行政程序。
说明与告知内容核对
-/
def check_9058c6e11002_18 : Rule := ⟨"行政机关", .explain, none, "通知", "利害关系人参与行政程序", []⟩
theorem rule_9058c6e11002_18 (e : Evidence) :
    review check_9058c6e11002_18 e = .unmet ↔ deficient check_9058c6e11002_18 e :=
  gap_iff check_9058c6e11002_18 e
example : tests check_9058c6e11002_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第三十三条（节选）　行政机关启动行政程序，应当告知参与人享有的权利和承担的义务。
说明与告知内容核对
-/
def check_9058c6e11002_33 : Rule := ⟨"行政机关启动行政程序，", .explain, none, "告知", "参与人享有的权利和承担的义务", []⟩
theorem rule_9058c6e11002_33 (e : Evidence) :
    review check_9058c6e11002_33 e = .unmet ↔ deficient check_9058c6e11002_33 e :=
  gap_iff check_9058c6e11002_33 e
example : tests check_9058c6e11002_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第三十六条（节选）　财政部门、有关部门应当依法公开行政处罚结果，
公示材料内容核对
-/
def check_4f7a9ca15ba2_36 : Rule := ⟨"财政部门、有关部门", .publish, some "依法", "公开", "行政处罚结果", []⟩
theorem rule_4f7a9ca15ba2_36 (e : Evidence) :
    review check_4f7a9ca15ba2_36 e = .unmet ↔ deficient check_4f7a9ca15ba2_36 e :=
  gap_iff check_4f7a9ca15ba2_36 e
example : tests check_4f7a9ca15ba2_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第十七条（节选）　普通程序协商达成一致意见的，用人单位与职工方应当签订集体合同。
签署事项核对
-/
def check_7456336c1af2_17 : Rule := ⟨"普通程序协商达成一致意见的，用人单位与职工方", .sign, none, "签订", "集体合同", []⟩
theorem rule_7456336c1af2_17 (e : Evidence) :
    review check_7456336c1af2_17 e = .unmet ↔ deficient check_7456336c1af2_17 e :=
  gap_iff check_7456336c1af2_17 e
example : tests check_7456336c1af2_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十四条（节选）　行车道应当标明允许通行的车型及最高、最低行驶速度。
明示记载内容核对
-/
def check_c88e4faede7c_34 : Rule := ⟨"行车道", .record, none, "标明", "允许通行的车型及最高", ["最低行驶速度"]⟩
theorem rule_c88e4faede7c_34 (e : Evidence) :
    review check_c88e4faede7c_34 e = .unmet ↔ deficient check_c88e4faede7c_34 e :=
  gap_iff check_c88e4faede7c_34 e
example : tests check_c88e4faede7c_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
