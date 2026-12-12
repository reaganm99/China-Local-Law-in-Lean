import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当优先推广低成本、低能耗、易操作、易维护、高效率的污水治理技术，
行动优先性核对
-/
def check_83908b107ac3_23 : Rule := ⟨"市、县（市、区）人民政府", .priority, "优先", "推广低成本、低能耗、易操作、易维护、高效率的污水治理技术"⟩
theorem rule_83908b107ac3_23 (e : Evidence) :
    review check_83908b107ac3_23 e = .met ↔ fulfilled check_83908b107ac3_23 e :=
  met_iff check_83908b107ac3_23 e
example : tests check_83908b107ac3_23 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第四十一条（节选）　电力线、通信线、广播电视线等管线及其杆体、箱体，应当规范设置、标识产权、安全有序，
办理程度核对
-/
def check_83908b107ac3_41 : Rule := ⟨"电力线、通信线、广播电视线等管线及其杆体、箱体，", .quality, "规范", "设置、标识产权、安全有序"⟩
theorem rule_83908b107ac3_41 (e : Evidence) :
    review check_83908b107ac3_41 e = .met ↔ fulfilled check_83908b107ac3_41 e :=
  met_iff check_83908b107ac3_41 e
example : tests check_83908b107ac3_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第五十条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_0d01e7fd8e81_50 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_0d01e7fd8e81_50 (e : Evidence) :
    review check_0d01e7fd8e81_50 e = .met ↔ fulfilled check_0d01e7fd8e81_50 e :=
  met_iff check_0d01e7fd8e81_50 e
example : tests check_0d01e7fd8e81_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第五十一条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_0d01e7fd8e81_51 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_0d01e7fd8e81_51 (e : Evidence) :
    review check_0d01e7fd8e81_51 e = .met ↔ fulfilled check_0d01e7fd8e81_51 e :=
  met_iff check_0d01e7fd8e81_51 e
example : tests check_0d01e7fd8e81_51 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第二十条（节选）　城市项目设计应当优先考虑地域、气候特征，
行动优先性核对
-/
def check_4142b0dcd456_20 : Rule := ⟨"城市项目设计", .priority, "优先", "考虑地域、气候特征"⟩
theorem rule_4142b0dcd456_20 (e : Evidence) :
    review check_4142b0dcd456_20 e = .met ↔ fulfilled check_4142b0dcd456_20 e :=
  met_iff check_4142b0dcd456_20 e
example : tests check_4142b0dcd456_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十五条（节选）　国家机关、企业事业单位、人民团体、基层群众性自治组织和社会组织应当充分利用革命文物，
办理程度核对
-/
def check_7ab21dc29727_25 : Rule := ⟨"国家机关、企业事业单位、人民团体、基层群众性自治组织和社会组织", .quality, "充分", "利用革命文物"⟩
theorem rule_7ab21dc29727_25 (e : Evidence) :
    review check_7ab21dc29727_25 e = .met ↔ fulfilled check_7ab21dc29727_25 e :=
  met_iff check_7ab21dc29727_25 e
example : tests check_7ab21dc29727_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十八条（节选）　对老旧城区、老旧商住小区的信息基础设施应当逐步改造和提升。
办理程度核对
-/
def check_9749cb09df81_18 : Rule := ⟨"对老旧城区、老旧商住小区的信息基础设施", .quality, "逐步", "改造和提升"⟩
theorem rule_9749cb09df81_18 (e : Evidence) :
    review check_9749cb09df81_18 e = .met ↔ fulfilled check_9749cb09df81_18 e :=
  met_iff check_9749cb09df81_18 e
example : tests check_9749cb09df81_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十九条（节选）　公共建筑、公共设施、公共用地等，在符合安全、环保、景观要求且不影响正常使用的情况下，应当优先满足信息基础设施建设需要。
行动优先性核对
-/
def check_9749cb09df81_19 : Rule := ⟨"公共建筑、公共设施、公共用地等，在符合安全、环保、景观要求且不影响正常使用的情况下，", .priority, "优先", "满足信息基础设施建设需要"⟩
theorem rule_9749cb09df81_19 (e : Evidence) :
    review check_9749cb09df81_19 e = .met ↔ fulfilled check_9749cb09df81_19 e :=
  met_iff check_9749cb09df81_19 e
example : tests check_9749cb09df81_19 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第六十七条（节选）　广播、电视、报纸、网站等媒体应当积极开展智慧城市宣传活动。
办理程度核对
-/
def check_9749cb09df81_67 : Rule := ⟨"广播、电视、报纸、网站等媒体", .quality, "积极", "开展智慧城市宣传活动"⟩
theorem rule_9749cb09df81_67 (e : Evidence) :
    review check_9749cb09df81_67 e = .met ↔ fulfilled check_9749cb09df81_67 e :=
  met_iff check_9749cb09df81_67 e
example : tests check_9749cb09df81_67 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十八条（节选）　煤炭矿区的补充用水、周边地区生产和生态用水应当优先使用矿井水，
行动优先性核对
-/
def check_037a28b8c8f0_38 : Rule := ⟨"煤炭矿区的补充用水、周边地区生产和生态用水", .priority, "优先", "使用矿井水"⟩
theorem rule_037a28b8c8f0_38 (e : Evidence) :
    review check_037a28b8c8f0_38 e = .met ↔ fulfilled check_037a28b8c8f0_38 e :=
  met_iff check_037a28b8c8f0_38 e
example : tests check_037a28b8c8f0_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十条（节选）　再生水输配管网覆盖区域内的火电、造纸等高耗水企业应当优先使用符合标准要求的再生水。
行动优先性核对
-/
def check_037a28b8c8f0_40 : Rule := ⟨"再生水输配管网覆盖区域内的火电、造纸等高耗水企业", .priority, "优先", "使用符合标准要求的再生水"⟩
theorem rule_037a28b8c8f0_40 (e : Evidence) :
    review check_037a28b8c8f0_40 e = .met ↔ fulfilled check_037a28b8c8f0_40 e :=
  met_iff check_037a28b8c8f0_40 e
example : tests check_037a28b8c8f0_40 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第十条（节选）　机关、团体、企业事业单位、民办非企业单位等（以下统称单位）应当依法履行单位消防安全职责，
行动合法性核对
-/
def check_63a70e1be7d2_10 : Rule := ⟨"机关、团体、企业事业单位、民办非企业单位等（以下统称单位）", .lawful, "依法", "履行单位消防安全职责"⟩
theorem rule_63a70e1be7d2_10 (e : Evidence) :
    review check_63a70e1be7d2_10 e = .met ↔ fulfilled check_63a70e1be7d2_10 e :=
  met_iff check_63a70e1be7d2_10 e
example : tests check_63a70e1be7d2_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第十三条（节选）　单位应当按照规定对从业人员、被派遣劳动者、实习学生进行消防安全教育和培训，
行动与明示依据核对
-/
def check_63a70e1be7d2_13 : Rule := ⟨"单位", .reference, "按照规定", "对从业人员、被派遣劳动者、实习学生进行消防安全教育和培训"⟩
theorem rule_63a70e1be7d2_13 (e : Evidence) :
    review check_63a70e1be7d2_13 e = .met ↔ fulfilled check_63a70e1be7d2_13 e :=
  met_iff check_63a70e1be7d2_13 e
example : tests check_63a70e1be7d2_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
