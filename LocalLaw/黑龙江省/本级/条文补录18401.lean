import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第十五条（节选）　对各片区的考核评估应当按照国家制定的考核评估办法统一执行，
首项明确行为的履行义务
-/
def check_113d7b3ae463_15 : Rule :=
  ⟨"本条适用范围与共同条件", "对各片区的考核评估", "", "按照国家制定的考核评估办法统一执行", .duty⟩
theorem rule_113d7b3ae463_15 (e : Evidence) :
    review check_113d7b3ae463_15 e = outcome check_113d7b3ae463_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_113d7b3ae463_15.context = .yes ∧ e.party check_113d7b3ae463_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_113d7b3ae463_15.action = .yes ∧ qualification check_113d7b3ae463_15 e = .yes :=
  review_iff check_113d7b3ae463_15 e
example : tests check_113d7b3ae463_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第十条（节选）　凡由政府有关部门资助从事自然科学研究、科技攻关、科技成果产业化项目的单位和个人，应当在计划任务书（合同书）中对符合申请专利条件的项目，
首项明确行为的履行义务
-/
def check_5798946539f6_10 : Rule :=
  ⟨"凡由政府有关部门资助从事自然科学研究、科技攻关、科技成果产业化项目的单位和个人，", "本分句依上下文确定的适用主体", "", "在计划任务书（合同书）中对符合申请专利条件的项目", .duty⟩
theorem rule_5798946539f6_10 (e : Evidence) :
    review check_5798946539f6_10 e = outcome check_5798946539f6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5798946539f6_10.context = .yes ∧ e.party check_5798946539f6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5798946539f6_10.action = .yes ∧ qualification check_5798946539f6_10 e = .yes :=
  review_iff check_5798946539f6_10 e
example : tests check_5798946539f6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十九条（节选）　设区的市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，
首项明确行为的选择办理
-/
def check_56ec4f7d4708_19 : Rule :=
  ⟨"设区的市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省的地方性法规相抵触的前提下，", "本分句依上下文确定的适用主体", "", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .choice⟩
theorem rule_56ec4f7d4708_19 (e : Evidence) :
    review check_56ec4f7d4708_19 e = outcome check_56ec4f7d4708_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_56ec4f7d4708_19.context = .yes ∧ e.party check_56ec4f7d4708_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56ec4f7d4708_19.action = .yes ∧ qualification check_56ec4f7d4708_19 e = .yes :=
  review_iff check_56ec4f7d4708_19 e
example : tests check_56ec4f7d4708_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第十三条（节选）　县级以上人民政府应当制定并组织实施促进旅游业发展的产业政策，
首项明确行为的履行义务
-/
def check_1d49744e4d96_13 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "制定并组织实施促进旅游业发展的产业政策", .duty⟩
theorem rule_1d49744e4d96_13 (e : Evidence) :
    review check_1d49744e4d96_13 e = outcome check_1d49744e4d96_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d49744e4d96_13.context = .yes ∧ e.party check_1d49744e4d96_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d49744e4d96_13.action = .yes ∧ qualification check_1d49744e4d96_13 e = .yes :=
  review_iff check_1d49744e4d96_13 e
example : tests check_1d49744e4d96_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第四十二条（节选）　辅警应当严格执行请示报告制度，
首项明确行为的履行义务
-/
def check_1c05df9149d2_42 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "严格", "执行请示报告制度", .duty⟩
theorem rule_1c05df9149d2_42 (e : Evidence) :
    review check_1c05df9149d2_42 e = outcome check_1c05df9149d2_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_42.context = .yes ∧ e.party check_1c05df9149d2_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_42.action = .yes ∧ qualification check_1c05df9149d2_42 e = .yes :=
  review_iff check_1c05df9149d2_42 e
example : tests check_1c05df9149d2_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第二十三条（节选）　评价机构应当对通过评价的农产品在每年标识发放前进行一次抽查复评，
首项明确行为的履行义务
-/
def check_d1fd2b37119a_23 : Rule :=
  ⟨"本条适用范围与共同条件", "评价机构", "", "对通过评价的农产品在每年标识发放前进行一次抽查复评", .duty⟩
theorem rule_d1fd2b37119a_23 (e : Evidence) :
    review check_d1fd2b37119a_23 e = outcome check_d1fd2b37119a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1fd2b37119a_23.context = .yes ∧ e.party check_d1fd2b37119a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1fd2b37119a_23.action = .yes ∧ qualification check_d1fd2b37119a_23 e = .yes :=
  review_iff check_d1fd2b37119a_23 e
example : tests check_d1fd2b37119a_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第九条（节选）　订立承包合同必须采用书面形式，
首项明确行为的履行义务
-/
def check_0df572eb6a0a_9 : Rule :=
  ⟨"本条适用范围与共同条件", "订立承包合同", "", "采用书面形式", .duty⟩
theorem rule_0df572eb6a0a_9 (e : Evidence) :
    review check_0df572eb6a0a_9 e = outcome check_0df572eb6a0a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df572eb6a0a_9.context = .yes ∧ e.party check_0df572eb6a0a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df572eb6a0a_9.action = .yes ∧ qualification check_0df572eb6a0a_9 e = .yes :=
  review_iff check_0df572eb6a0a_9 e
example : tests check_0df572eb6a0a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第三十二条（节选）　县级以上人民政府农业农村主管部门应当向社会公布举报方式，
首项明确行为的履行义务
-/
def check_d327951cded6_32 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村主管部门", "", "向社会公布举报方式", .duty⟩
theorem rule_d327951cded6_32 (e : Evidence) :
    review check_d327951cded6_32 e = outcome check_d327951cded6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d327951cded6_32.context = .yes ∧ e.party check_d327951cded6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d327951cded6_32.action = .yes ∧ qualification check_d327951cded6_32 e = .yes :=
  review_iff check_d327951cded6_32 e
example : tests check_d327951cded6_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第三十八条（节选）　定点医疗机构应当建立院内药品配备与医保药品目录调整联动机制，
首项明确行为的履行义务
-/
def check_afcbd31cdcbd_38 : Rule :=
  ⟨"本条适用范围与共同条件", "定点医疗机构", "", "建立院内药品配备与医保药品目录调整联动机制", .duty⟩
theorem rule_afcbd31cdcbd_38 (e : Evidence) :
    review check_afcbd31cdcbd_38 e = outcome check_afcbd31cdcbd_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcbd31cdcbd_38.context = .yes ∧ e.party check_afcbd31cdcbd_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcbd31cdcbd_38.action = .yes ∧ qualification check_afcbd31cdcbd_38 e = .yes :=
  review_iff check_afcbd31cdcbd_38 e
example : tests check_afcbd31cdcbd_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十二条（节选）　县级以上文物和城乡规划主管部门应当依法严格监督历史文化建筑保护规划的实施，
首项明确行为的履行义务
-/
def check_6a7768162515_22 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上文物和城乡规划主管部门", "依法", "严格监督历史文化建筑保护规划的实施", .duty⟩
theorem rule_6a7768162515_22 (e : Evidence) :
    review check_6a7768162515_22 e = outcome check_6a7768162515_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a7768162515_22.context = .yes ∧ e.party check_6a7768162515_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a7768162515_22.action = .yes ∧ qualification check_6a7768162515_22 e = .yes :=
  review_iff check_6a7768162515_22 e
example : tests check_6a7768162515_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十四条（节选）　新区管委会应当编制基础设施建设规划和年度实施计划，
首项明确行为的履行义务
-/
def check_f25e31399f35_34 : Rule :=
  ⟨"新区管委会", "本分句依上下文确定的适用主体", "", "编制基础设施建设规划和年度实施计划", .duty⟩
theorem rule_f25e31399f35_34 (e : Evidence) :
    review check_f25e31399f35_34 e = outcome check_f25e31399f35_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f25e31399f35_34.context = .yes ∧ e.party check_f25e31399f35_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f25e31399f35_34.action = .yes ∧ qualification check_f25e31399f35_34 e = .yes :=
  review_iff check_f25e31399f35_34 e
example : tests check_f25e31399f35_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十六条（节选）　在保护范围和建设控制地带内进行的建设项目，应当依法事先进行文物调查、勘探，
首项明确行为的履行义务
-/
def check_65200513a5f1_26 : Rule :=
  ⟨"在保护范围和建设控制地带内进行的建设项目，", "本分句依上下文确定的适用主体", "依法", "事先进行文物调查、勘探", .duty⟩
theorem rule_65200513a5f1_26 (e : Evidence) :
    review check_65200513a5f1_26 e = outcome check_65200513a5f1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_26.context = .yes ∧ e.party check_65200513a5f1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_26.action = .yes ∧ qualification check_65200513a5f1_26 e = .yes :=
  review_iff check_65200513a5f1_26 e
example : tests check_65200513a5f1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第八条（节选）　经依法批准的城乡规划应当严格执行，
首项明确行为的履行义务
-/
def check_2f5df1a2147b_8 : Rule :=
  ⟨"本条适用范围与共同条件", "经依法批准的城乡规划", "", "严格执行", .duty⟩
theorem rule_2f5df1a2147b_8 (e : Evidence) :
    review check_2f5df1a2147b_8 e = outcome check_2f5df1a2147b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f5df1a2147b_8.context = .yes ∧ e.party check_2f5df1a2147b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f5df1a2147b_8.action = .yes ∧ qualification check_2f5df1a2147b_8 e = .yes :=
  review_iff check_2f5df1a2147b_8 e
example : tests check_2f5df1a2147b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第十七条（节选）　瓶装燃气分销站点应当由燃气经营企业设置，
首项明确行为的履行义务
-/
def check_0a5e361c8c30_17 : Rule :=
  ⟨"瓶装燃气分销站点", "本分句依上下文确定的适用主体", "", "由燃气经营企业设置", .duty⟩
theorem rule_0a5e361c8c30_17 (e : Evidence) :
    review check_0a5e361c8c30_17 e = outcome check_0a5e361c8c30_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a5e361c8c30_17.context = .yes ∧ e.party check_0a5e361c8c30_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a5e361c8c30_17.action = .yes ∧ qualification check_0a5e361c8c30_17 e = .yes :=
  review_iff check_0a5e361c8c30_17 e
example : tests check_0a5e361c8c30_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第十三条（节选）　奶牛交易应当到指定市场进行，
首项明确行为的履行义务
-/
def check_0256bb63654b_13 : Rule :=
  ⟨"奶牛交易", "本分句依上下文确定的适用主体", "", "到指定市场进行", .duty⟩
theorem rule_0256bb63654b_13 (e : Evidence) :
    review check_0256bb63654b_13 e = outcome check_0256bb63654b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_13.context = .yes ∧ e.party check_0256bb63654b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_13.action = .yes ∧ qualification check_0256bb63654b_13 e = .yes :=
  review_iff check_0256bb63654b_13 e
example : tests check_0256bb63654b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十二条（节选）　县级以上人民政府有关行政管理部门应当依法加强对生牛奶销售、收购、加工等环节的监督管理，
首项明确行为的履行义务
-/
def check_0256bb63654b_42 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府有关行政管理部门", "依法", "加强对生牛奶销售、收购、加工等环节的监督管理", .duty⟩
theorem rule_0256bb63654b_42 (e : Evidence) :
    review check_0256bb63654b_42 e = outcome check_0256bb63654b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_42.context = .yes ∧ e.party check_0256bb63654b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_42.action = .yes ∧ qualification check_0256bb63654b_42 e = .yes :=
  review_iff check_0256bb63654b_42 e
example : tests check_0256bb63654b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第十七条（节选）　当地有关部门和经营方应当提供变卖场所，
首项明确行为的履行义务
-/
def check_7cfc5bd2fa3b_17 : Rule :=
  ⟨"当地有关部门和经营方", "本分句依上下文确定的适用主体", "", "提供变卖场所", .duty⟩
theorem rule_7cfc5bd2fa3b_17 (e : Evidence) :
    review check_7cfc5bd2fa3b_17 e = outcome check_7cfc5bd2fa3b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfc5bd2fa3b_17.context = .yes ∧ e.party check_7cfc5bd2fa3b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfc5bd2fa3b_17.action = .yes ∧ qualification check_7cfc5bd2fa3b_17 e = .yes :=
  review_iff check_7cfc5bd2fa3b_17 e
example : tests check_7cfc5bd2fa3b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三十二条（节选）　自撤销之日起五年内不得重新申请认定教师资格，
首项明确行为的禁止行为
-/
def check_34ed1c097421_32 : Rule :=
  ⟨"自撤销之日起五年内", "本分句依上下文确定的适用主体", "", "重新申请认定教师资格", .ban⟩
theorem rule_34ed1c097421_32 (e : Evidence) :
    review check_34ed1c097421_32 e = outcome check_34ed1c097421_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_34ed1c097421_32.context = .yes ∧ e.party check_34ed1c097421_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34ed1c097421_32.action = .yes ∧ qualification check_34ed1c097421_32 e = .yes :=
  review_iff check_34ed1c097421_32 e
example : tests check_34ed1c097421_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十八条（节选）　红十字会开展救助工作，可以进行募捐活动，
首项明确行为的选择办理
-/
def check_bc1c7fcb64f3_18 : Rule :=
  ⟨"红十字会开展救助工作，", "本分句依上下文确定的适用主体", "", "进行募捐活动", .choice⟩
theorem rule_bc1c7fcb64f3_18 (e : Evidence) :
    review check_bc1c7fcb64f3_18 e = outcome check_bc1c7fcb64f3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc1c7fcb64f3_18.context = .yes ∧ e.party check_bc1c7fcb64f3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc1c7fcb64f3_18.action = .yes ∧ qualification check_bc1c7fcb64f3_18 e = .yes :=
  review_iff check_bc1c7fcb64f3_18 e
example : tests check_bc1c7fcb64f3_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第二十一条（节选）　招标人或者招标代理机构应当根据招标项目的特点和需要编制招标文件，
首项明确行为的履行义务
-/
def check_ad3088d52116_21 : Rule :=
  ⟨"本条适用范围与共同条件", "招标人或者招标代理机构", "", "根据招标项目的特点和需要编制招标文件", .duty⟩
theorem rule_ad3088d52116_21 (e : Evidence) :
    review check_ad3088d52116_21 e = outcome check_ad3088d52116_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad3088d52116_21.context = .yes ∧ e.party check_ad3088d52116_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad3088d52116_21.action = .yes ∧ qualification check_ad3088d52116_21 e = .yes :=
  review_iff check_ad3088d52116_21 e
example : tests check_ad3088d52116_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十二条（节选）　父母或者其他监护人对未成年子女或者被监护的未成年人应当进行交通、火灾、水灾、地震和用电用气等安全常识教育，
首项明确行为的履行义务
-/
def check_8e306630cda0_12 : Rule :=
  ⟨"父母或者其他监护人对未成年子女或者被监护的未成年人", "本分句依上下文确定的适用主体", "", "进行交通、火灾、水灾、地震和用电用气等安全常识教育", .duty⟩
theorem rule_8e306630cda0_12 (e : Evidence) :
    review check_8e306630cda0_12 e = outcome check_8e306630cda0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e306630cda0_12.context = .yes ∧ e.party check_8e306630cda0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e306630cda0_12.action = .yes ∧ qualification check_8e306630cda0_12 e = .yes :=
  review_iff check_8e306630cda0_12 e
example : tests check_8e306630cda0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三十一条（节选）　托儿所、幼儿园工作人员每年应当到妇幼保健机构按规定项目进行健康体检，
首项明确行为的履行义务
-/
def check_2faecfb8e650_31 : Rule :=
  ⟨"托儿所、幼儿园工作人员每年", "本分句依上下文确定的适用主体", "", "到妇幼保健机构按规定项目进行健康体检", .duty⟩
theorem rule_2faecfb8e650_31 (e : Evidence) :
    review check_2faecfb8e650_31 e = outcome check_2faecfb8e650_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2faecfb8e650_31.context = .yes ∧ e.party check_2faecfb8e650_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2faecfb8e650_31.action = .yes ∧ qualification check_2faecfb8e650_31 e = .yes :=
  review_iff check_2faecfb8e650_31 e
example : tests check_2faecfb8e650_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第三十九条（节选）　单一水源供水城市的人民政府、以地表水为单一水源供水的县人民政府，应当建设应急水源或者备用水源，
首项明确行为的履行义务
-/
def check_2c25f6946a96_39 : Rule :=
  ⟨"单一水源供水城市的人民政府、以地表水为单一水源供水的县人民政府，", "本分句依上下文确定的适用主体", "", "建设应急水源或者备用水源", .duty⟩
theorem rule_2c25f6946a96_39 (e : Evidence) :
    review check_2c25f6946a96_39 e = outcome check_2c25f6946a96_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c25f6946a96_39.context = .yes ∧ e.party check_2c25f6946a96_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c25f6946a96_39.action = .yes ∧ qualification check_2c25f6946a96_39 e = .yes :=
  review_iff check_2c25f6946a96_39 e
example : tests check_2c25f6946a96_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第四十六条（节选）　在龙江森工集团所属林场（经营所）、伊春森工集团所属林场（经营所）和北大荒农垦集团所属农（牧）场所在区域内，建设日处理量低于五百吨的集中污水处理设施，可以参照执行农村污水处理设施建设、排放标准，
首项明确行为的选择办理
-/
def check_2c25f6946a96_46 : Rule :=
  ⟨"在龙江森工集团所属林场（经营所）、伊春森工集团所属林场（经营所）和北大荒农垦集团所属农（牧）场所在区域内，建设日处理量低于五百吨的集中污水处理设施，", "本分句依上下文确定的适用主体", "", "参照执行农村污水处理设施建设、排放标准", .choice⟩
theorem rule_2c25f6946a96_46 (e : Evidence) :
    review check_2c25f6946a96_46 e = outcome check_2c25f6946a96_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c25f6946a96_46.context = .yes ∧ e.party check_2c25f6946a96_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c25f6946a96_46.action = .yes ∧ qualification check_2c25f6946a96_46 e = .yes :=
  review_iff check_2c25f6946a96_46 e
example : tests check_2c25f6946a96_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十四条（节选）　当事人对价格鉴证或者补充鉴证结论有异议的，应当依法向办案机构提出，
首项明确行为的履行义务
-/
def check_70c73e77f330_24 : Rule :=
  ⟨"当事人对价格鉴证或者补充鉴证结论有异议的，", "本分句依上下文确定的适用主体", "依法", "向办案机构提出", .duty⟩
theorem rule_70c73e77f330_24 (e : Evidence) :
    review check_70c73e77f330_24 e = outcome check_70c73e77f330_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c73e77f330_24.context = .yes ∧ e.party check_70c73e77f330_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c73e77f330_24.action = .yes ∧ qualification check_70c73e77f330_24 e = .yes :=
  review_iff check_70c73e77f330_24 e
example : tests check_70c73e77f330_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第十条（节选）　医疗机构应当根据有关规定设置输血科（血库），
首项明确行为的履行义务
-/
def check_0bad8bc0616e_10 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗机构", "", "根据有关规定设置输血科（血库）", .duty⟩
theorem rule_0bad8bc0616e_10 (e : Evidence) :
    review check_0bad8bc0616e_10 e = outcome check_0bad8bc0616e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bad8bc0616e_10.context = .yes ∧ e.party check_0bad8bc0616e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bad8bc0616e_10.action = .yes ∧ qualification check_0bad8bc0616e_10 e = .yes :=
  review_iff check_0bad8bc0616e_10 e
example : tests check_0bad8bc0616e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三十九条（节选）　电力设施突发事件发生后，当地人民政府应当立即向上一级人民政府报告，
首项明确行为的履行义务
-/
def check_6609f2a8cf6b_39 : Rule :=
  ⟨"电力设施突发事件发生后", "当地人民政府", "立即", "向上一级人民政府报告", .duty⟩
theorem rule_6609f2a8cf6b_39 (e : Evidence) :
    review check_6609f2a8cf6b_39 e = outcome check_6609f2a8cf6b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6609f2a8cf6b_39.context = .yes ∧ e.party check_6609f2a8cf6b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6609f2a8cf6b_39.action = .yes ∧ qualification check_6609f2a8cf6b_39 e = .yes :=
  review_iff check_6609f2a8cf6b_39 e
example : tests check_6609f2a8cf6b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第二十九条（节选）　工业和信息化、通信管理部门应当加强互联网、移动通信信息的监督管理，
首项明确行为的履行义务
-/
def check_ee201675896d_29 : Rule :=
  ⟨"本条适用范围与共同条件", "工业和信息化、通信管理部门", "", "加强互联网、移动通信信息的监督管理", .duty⟩
theorem rule_ee201675896d_29 (e : Evidence) :
    review check_ee201675896d_29 e = outcome check_ee201675896d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_29.context = .yes ∧ e.party check_ee201675896d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_29.action = .yes ∧ qualification check_ee201675896d_29 e = .yes :=
  review_iff check_ee201675896d_29 e
example : tests check_ee201675896d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第四十六条（节选）　鼓励公民参与社会治安综合治理活动，公民应当遵守国家法律和社会公德，
首项明确行为的履行义务
-/
def check_ee201675896d_46 : Rule :=
  ⟨"鼓励公民参与社会治安综合治理活动", "公民", "", "遵守国家法律和社会公德", .duty⟩
theorem rule_ee201675896d_46 (e : Evidence) :
    review check_ee201675896d_46 e = outcome check_ee201675896d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee201675896d_46.context = .yes ∧ e.party check_ee201675896d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee201675896d_46.action = .yes ∧ qualification check_ee201675896d_46 e = .yes :=
  review_iff check_ee201675896d_46 e
example : tests check_ee201675896d_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第三十七条（节选）　公安机关、司法行政部门应当严格执行所外就医标准和制度，
首项明确行为的履行义务
-/
def check_f2c9fc2b78f2_37 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门", "严格", "执行所外就医标准和制度", .duty⟩
theorem rule_f2c9fc2b78f2_37 (e : Evidence) :
    review check_f2c9fc2b78f2_37 e = outcome check_f2c9fc2b78f2_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_37.context = .yes ∧ e.party check_f2c9fc2b78f2_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_37.action = .yes ∧ qualification check_f2c9fc2b78f2_37 e = .yes :=
  review_iff check_f2c9fc2b78f2_37 e
example : tests check_f2c9fc2b78f2_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二十三条（节选）　承接有绿色食品标志包装物的印刷企业或个体工商户，应当要求印制委托人提供营业执照和绿色食品标志使用证书，
首项明确行为的履行义务
-/
def check_b37d833d52df_23 : Rule :=
  ⟨"承接有绿色食品标志包装物的印刷企业或个体工商户，", "本分句依上下文确定的适用主体", "", "要求印制委托人提供营业执照和绿色食品标志使用证书", .duty⟩
theorem rule_b37d833d52df_23 (e : Evidence) :
    review check_b37d833d52df_23 e = outcome check_b37d833d52df_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b37d833d52df_23.context = .yes ∧ e.party check_b37d833d52df_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b37d833d52df_23.action = .yes ∧ qualification check_b37d833d52df_23 e = .yes :=
  review_iff check_b37d833d52df_23 e
example : tests check_b37d833d52df_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第八条（节选）　村民委员会、农村集体经济组织和村民小组作为耕地发包方，有权监督承包方、耕地使用者依照承包合同约定的用途合理利用和保护耕地，
首项明确行为的行使权利
-/
def check_cb770fcd9e39_8 : Rule :=
  ⟨"村民委员会、农村集体经济组织和村民小组作为耕地发包方，", "本分句依上下文确定的适用主体", "", "监督承包方、耕地使用者依照承包合同约定的用途合理利用和保护耕地", .right⟩
theorem rule_cb770fcd9e39_8 (e : Evidence) :
    review check_cb770fcd9e39_8 e = outcome check_cb770fcd9e39_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb770fcd9e39_8.context = .yes ∧ e.party check_cb770fcd9e39_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb770fcd9e39_8.action = .yes ∧ qualification check_cb770fcd9e39_8 e = .yes :=
  review_iff check_cb770fcd9e39_8 e
example : tests check_cb770fcd9e39_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第十八条（节选）　货运站场经营者和建设工程施工单位应当使用符合国家标准的机动车，
首项明确行为的履行义务
-/
def check_d3f68cd1e21b_18 : Rule :=
  ⟨"本条适用范围与共同条件", "货运站场经营者和建设工程施工单位", "", "使用符合国家标准的机动车", .duty⟩
theorem rule_d3f68cd1e21b_18 (e : Evidence) :
    review check_d3f68cd1e21b_18 e = outcome check_d3f68cd1e21b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_18.context = .yes ∧ e.party check_d3f68cd1e21b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_18.action = .yes ∧ qualification check_d3f68cd1e21b_18 e = .yes :=
  review_iff check_d3f68cd1e21b_18 e
example : tests check_d3f68cd1e21b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百二十四条（节选）　公安机关交通管理部门依法实施的行政处罚、行政许可、行政确认、行政收费、行政强制措施和作出的交通事故认定，当事人提出异议，应当为其查阅、复制有关材料提供方便，
首项明确行为的履行义务
-/
def check_d3f68cd1e21b_124 : Rule :=
  ⟨"公安机关交通管理部门依法实施的行政处罚、行政许可、行政确认、行政收费、行政强制措施和作出的交通事故认定，当事人提出异议，", "本分句依上下文确定的适用主体", "", "为其查阅、复制有关材料提供方便", .duty⟩
theorem rule_d3f68cd1e21b_124 (e : Evidence) :
    review check_d3f68cd1e21b_124 e = outcome check_d3f68cd1e21b_124.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_124.context = .yes ∧ e.party check_d3f68cd1e21b_124.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_124.action = .yes ∧ qualification check_d3f68cd1e21b_124 e = .yes :=
  review_iff check_d3f68cd1e21b_124 e
example : tests check_d3f68cd1e21b_124 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三十三条（节选）　危险货物运输车辆驾驶人员应当遵守危险货物运输相关规定，
首项明确行为的履行义务
-/
def check_12453068b92d_33 : Rule :=
  ⟨"本条适用范围与共同条件", "危险货物运输车辆驾驶人员", "", "遵守危险货物运输相关规定", .duty⟩
theorem rule_12453068b92d_33 (e : Evidence) :
    review check_12453068b92d_33 e = outcome check_12453068b92d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_12453068b92d_33.context = .yes ∧ e.party check_12453068b92d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12453068b92d_33.action = .yes ∧ qualification check_12453068b92d_33 e = .yes :=
  review_iff check_12453068b92d_33 e
example : tests check_12453068b92d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第三条（节选）　开展预算审查监督工作应当坚持中国共产党的领导，
首项明确行为的履行义务
-/
def check_8cc466d56f62_3 : Rule :=
  ⟨"本条适用范围与共同条件", "开展预算审查监督工作", "", "坚持中国共产党的领导", .duty⟩
theorem rule_8cc466d56f62_3 (e : Evidence) :
    review check_8cc466d56f62_3 e = outcome check_8cc466d56f62_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc466d56f62_3.context = .yes ∧ e.party check_8cc466d56f62_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc466d56f62_3.action = .yes ∧ qualification check_8cc466d56f62_3 e = .yes :=
  review_iff check_8cc466d56f62_3 e
example : tests check_8cc466d56f62_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
