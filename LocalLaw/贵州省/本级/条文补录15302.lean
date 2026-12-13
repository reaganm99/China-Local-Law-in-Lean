import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第二十条（节选）　从事水路危险货物运输的经营人应当符合相关经营资质条件，遵守危险货物运输相关规定，落实安全生产责任，建立健全船舶安全营运与防污染管理制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b4121f8d584_20 : Rule :=
  ⟨"从事水路危险货物运输的经营人", "从事水路危险货物运输的经营人", "", "符合相关经营资质条件，遵守危险货物运输相关规定，落实安全生产责任，建立健全船舶安全营运与防污染管理制度", .duty⟩
theorem rule_0b4121f8d584_20 (e : Evidence) :
    review check_0b4121f8d584_20 e = outcome check_0b4121f8d584_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b4121f8d584_20.context = .yes ∧ e.party check_0b4121f8d584_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b4121f8d584_20.action = .yes ∧ qualification check_0b4121f8d584_20 e = .yes :=
  review_iff check_0b4121f8d584_20 e
example : tests check_0b4121f8d584_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第三十一条（节选）　从事港口经营业务，应当有健全的经营管理制度和安全管理制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b4121f8d584_31 : Rule :=
  ⟨"从事港口经营业务，", "本分句依上下文确定的适用主体", "", "有健全的经营管理制度和安全管理制度", .duty⟩
theorem rule_0b4121f8d584_31 (e : Evidence) :
    review check_0b4121f8d584_31 e = outcome check_0b4121f8d584_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b4121f8d584_31.context = .yes ∧ e.party check_0b4121f8d584_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b4121f8d584_31.action = .yes ∧ qualification check_0b4121f8d584_31 e = .yes :=
  review_iff check_0b4121f8d584_31 e
example : tests check_0b4121f8d584_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二十三条（节选）　法人或者非法人组织需要利用属于国家秘密的基础测绘成果，应当提出明确的利用目的和范围，报管理相应基础测绘成果的自然资源主管部门审批；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67148e06e594_23 : Rule :=
  ⟨"法人或者非法人组织需要利用属于国家秘密的基础测绘成果，", "本分句依上下文确定的适用主体", "", "提出明确的利用目的和范围，报管理相应基础测绘成果的自然资源主管部门审批", .duty⟩
theorem rule_67148e06e594_23 (e : Evidence) :
    review check_67148e06e594_23 e = outcome check_67148e06e594_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_67148e06e594_23.context = .yes ∧ e.party check_67148e06e594_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67148e06e594_23.action = .yes ∧ qualification check_67148e06e594_23 e = .yes :=
  review_iff check_67148e06e594_23 e
example : tests check_67148e06e594_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十三条（节选）　消费者在经营场所遇到危险或者受到侵害时，经营者应当给予及时、必要的救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e89378e5bdcf_13 : Rule :=
  ⟨"消费者在经营场所遇到危险或者受到侵害时", "经营者", "", "给予及时、必要的救助", .duty⟩
theorem rule_e89378e5bdcf_13 (e : Evidence) :
    review check_e89378e5bdcf_13 e = outcome check_e89378e5bdcf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89378e5bdcf_13.context = .yes ∧ e.party check_e89378e5bdcf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89378e5bdcf_13.action = .yes ∧ qualification check_e89378e5bdcf_13 e = .yes :=
  review_iff check_e89378e5bdcf_13 e
example : tests check_e89378e5bdcf_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第四十七条（节选）　市场监管、发展改革、商务、文化和旅游、教育、公安、民政、人力资源社会保障、住房城乡建设、交通运输、卫生健康、农业农村、广电、新闻出版、体育、金融管理、电信、邮政、民航监管等部门应当畅通和规范消费者投诉、举报渠道，完善投诉、举报处理流程，依法及时受理和处理投诉、举报，加强对投诉、举报信息的分析应用，开展消费预警和风险提示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e89378e5bdcf_47 : Rule :=
  ⟨"市场监管、发展改革、商务、文化和旅游、教育、公安、民政、人力资源社会保障、住房城乡建设、交通运输、卫生健康、农业农村、广电、新闻出版、体育、金融管理、电信、邮政、民航监管等部门", "市场监管、发展改革、商务、文化和旅游、教育、公安、民政、人力资源社会保障、住房城乡建设、交通运输、卫生健康、农业农村、广电、新闻出版、体育、金融管理、电信、邮政、民航监管等部门", "", "畅通和规范消费者投诉、举报渠道，完善投诉、举报处理流程，依法及时受理和处理投诉、举报，加强对投诉、举报信息的分析应用，开展消费预警和风险提示", .duty⟩
theorem rule_e89378e5bdcf_47 (e : Evidence) :
    review check_e89378e5bdcf_47 e = outcome check_e89378e5bdcf_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89378e5bdcf_47.context = .yes ∧ e.party check_e89378e5bdcf_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89378e5bdcf_47.action = .yes ∧ qualification check_e89378e5bdcf_47 e = .yes :=
  review_iff check_e89378e5bdcf_47 e
example : tests check_e89378e5bdcf_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第六条（节选）　教育、民政、公安、住房和城乡建设、商务、文化和旅游、卫生健康、应急管理、林业、气象、消防救援机构和供水、供电、供气、通信等相关单位，应当共享与消防安全相关的监管和服务信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_662daf1c56b6_6 : Rule :=
  ⟨"教育、民政、公安、住房和城乡建设、商务、文化和旅游、卫生健康、应急管理、林业、气象、消防救援机构和供水、供电、供气、通信等相关单位，", "本分句依上下文确定的适用主体", "", "共享与消防安全相关的监管和服务信息", .duty⟩
theorem rule_662daf1c56b6_6 (e : Evidence) :
    review check_662daf1c56b6_6 e = outcome check_662daf1c56b6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_662daf1c56b6_6.context = .yes ∧ e.party check_662daf1c56b6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_662daf1c56b6_6.action = .yes ∧ qualification check_662daf1c56b6_6 e = .yes :=
  review_iff check_662daf1c56b6_6 e
example : tests check_662daf1c56b6_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三十八条（节选）　因施工等特殊情况需要使用明火作业的，应当按照规定事先办理审批手续，采取相应的消防安全措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_662daf1c56b6_38 : Rule :=
  ⟨"因施工等特殊情况需要使用明火作业的，", "本分句依上下文确定的适用主体", "", "按照规定事先办理审批手续，采取相应的消防安全措施", .duty⟩
theorem rule_662daf1c56b6_38 (e : Evidence) :
    review check_662daf1c56b6_38 e = outcome check_662daf1c56b6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_662daf1c56b6_38.context = .yes ∧ e.party check_662daf1c56b6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_662daf1c56b6_38.action = .yes ∧ qualification check_662daf1c56b6_38 e = .yes :=
  review_iff check_662daf1c56b6_38 e
example : tests check_662daf1c56b6_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五十二条（节选）　消防队接到火警，必须立即赶赴火灾现场，救助遇险人员，排除险情，扑灭火灾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_662daf1c56b6_52 : Rule :=
  ⟨"消防队接到火警，", "本分句依上下文确定的适用主体", "立即", "赶赴火灾现场，救助遇险人员，排除险情，扑灭火灾", .duty⟩
theorem rule_662daf1c56b6_52 (e : Evidence) :
    review check_662daf1c56b6_52 e = outcome check_662daf1c56b6_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_662daf1c56b6_52.context = .yes ∧ e.party check_662daf1c56b6_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_662daf1c56b6_52.action = .yes ∧ qualification check_662daf1c56b6_52 e = .yes :=
  review_iff check_662daf1c56b6_52 e
example : tests check_662daf1c56b6_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第十三条（节选）　杂交水产苗种的亲本应当是纯系群体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f26de35566_13 : Rule :=
  ⟨"杂交水产苗种的亲本", "本分句依上下文确定的适用主体", "", "是纯系群体", .duty⟩
theorem rule_b1f26de35566_13 (e : Evidence) :
    review check_b1f26de35566_13 e = outcome check_b1f26de35566_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f26de35566_13.context = .yes ∧ e.party check_b1f26de35566_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f26de35566_13.action = .yes ∧ qualification check_b1f26de35566_13 e = .yes :=
  review_iff check_b1f26de35566_13 e
example : tests check_b1f26de35566_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第十四条（节选）　物业管理区域内分户计量装置或者入户端口以外的供水、供电、供气、供热、通信、有线电视等相关管线和设施设备，应当符合国家技术标准和技术规范，与建设项目主体工程同步规划设计、同步建设施工、同步竣工验收、同步投入使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6294190bf7d2_14 : Rule :=
  ⟨"物业管理区域内分户计量装置或者入户端口以外的供水、供电、供气、供热、通信、有线电视等相关管线和设施设备，", "本分句依上下文确定的适用主体", "", "符合国家技术标准和技术规范，与建设项目主体工程同步规划设计、同步建设施工、同步竣工验收、同步投入使用", .duty⟩
theorem rule_6294190bf7d2_14 (e : Evidence) :
    review check_6294190bf7d2_14 e = outcome check_6294190bf7d2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6294190bf7d2_14.context = .yes ∧ e.party check_6294190bf7d2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6294190bf7d2_14.action = .yes ∧ qualification check_6294190bf7d2_14 e = .yes :=
  review_iff check_6294190bf7d2_14 e
example : tests check_6294190bf7d2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第十九条（节选）　生态环境主管部门执法人员在现场执法过程中依照行政执法规范采集的样品及其分析结果，可以作为监督执法的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99ecb89ee271_19 : Rule :=
  ⟨"生态环境主管部门执法人员在现场执法过程中依照行政执法规范采集的样品及其分析结果，", "本分句依上下文确定的适用主体", "", "作为监督执法的依据", .choice⟩
theorem rule_99ecb89ee271_19 (e : Evidence) :
    review check_99ecb89ee271_19 e = outcome check_99ecb89ee271_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_99ecb89ee271_19.context = .yes ∧ e.party check_99ecb89ee271_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99ecb89ee271_19.action = .yes ∧ qualification check_99ecb89ee271_19 e = .yes :=
  review_iff check_99ecb89ee271_19 e
example : tests check_99ecb89ee271_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第二十六条（节选）　生态环境主管部门或者其他负有生态环境保护监督管理职责的部门在查处生态环境违法行为时，发现涉嫌犯罪的，应当将案件线索及相关违法证据材料及时移送公安机关，同时抄送同级人民检察院。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99ecb89ee271_26 : Rule :=
  ⟨"生态环境主管部门或者其他负有生态环境保护监督管理职责的部门在查处生态环境违法行为时，发现涉嫌犯罪的，", "本分句依上下文确定的适用主体", "", "将案件线索及相关违法证据材料及时移送公安机关，同时抄送同级人民检察院", .duty⟩
theorem rule_99ecb89ee271_26 (e : Evidence) :
    review check_99ecb89ee271_26 e = outcome check_99ecb89ee271_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_99ecb89ee271_26.context = .yes ∧ e.party check_99ecb89ee271_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99ecb89ee271_26.action = .yes ∧ qualification check_99ecb89ee271_26 e = .yes :=
  review_iff check_99ecb89ee271_26 e
example : tests check_99ecb89ee271_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第二条（节选）　本省行政区域内从事集中式供水、二次供水、管道直饮水供水、瓶装桶装供水的单位（以下简称供水单位）和个人以及卫生监督管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_801b24a25628_2 : Rule :=
  ⟨"本省行政区域内从事集中式供水、二次供水、管道直饮水供水、瓶装桶装供水的单位（以下简称供水单位）和个人以及卫生监督管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_801b24a25628_2 (e : Evidence) :
    review check_801b24a25628_2 e = outcome check_801b24a25628_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_801b24a25628_2.context = .yes ∧ e.party check_801b24a25628_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_801b24a25628_2.action = .yes ∧ qualification check_801b24a25628_2 e = .yes :=
  review_iff check_801b24a25628_2 e
example : tests check_801b24a25628_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第二十一条（节选）　县级以上人民政府卫生行政部门会同有关部门责令集中式供水单位停止供水时，应当报同级人民政府批准，启动相应的应急预案，解决临时供水，并予以公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_801b24a25628_21 : Rule :=
  ⟨"县级以上人民政府卫生行政部门会同有关部门责令集中式供水单位停止供水时，", "本分句依上下文确定的适用主体", "", "报同级人民政府批准，启动相应的应急预案，解决临时供水，并予以公告", .duty⟩
theorem rule_801b24a25628_21 (e : Evidence) :
    review check_801b24a25628_21 e = outcome check_801b24a25628_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_801b24a25628_21.context = .yes ∧ e.party check_801b24a25628_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_801b24a25628_21.action = .yes ∧ qualification check_801b24a25628_21 e = .yes :=
  review_iff check_801b24a25628_21 e
example : tests check_801b24a25628_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第二十五条（节选）　销售种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等产品，销售者应当在销售场所或者网络销售平台显著位置以显著形式告知消费者。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a05095de9da9_25 : Rule :=
  ⟨"销售种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等产品，销售者", "本分句依上下文确定的适用主体", "", "在销售场所或者网络销售平台显著位置以显著形式告知消费者", .duty⟩
theorem rule_a05095de9da9_25 (e : Evidence) :
    review check_a05095de9da9_25 e = outcome check_a05095de9da9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a05095de9da9_25.context = .yes ∧ e.party check_a05095de9da9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a05095de9da9_25.action = .yes ∧ qualification check_a05095de9da9_25 e = .yes :=
  review_iff check_a05095de9da9_25 e
example : tests check_a05095de9da9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第九条（节选）　资源所在地县级人民政府应当制定保护实施方案，具体负责组织建立或者确定保种单位，实行集中保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41498039b0bb_9 : Rule :=
  ⟨"资源所在地县级人民政府", "资源所在地县级人民政府", "", "制定保护实施方案，具体负责组织建立或者确定保种单位，实行集中保护", .duty⟩
theorem rule_41498039b0bb_9 (e : Evidence) :
    review check_41498039b0bb_9 e = outcome check_41498039b0bb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_41498039b0bb_9.context = .yes ∧ e.party check_41498039b0bb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41498039b0bb_9.action = .yes ∧ qualification check_41498039b0bb_9 e = .yes :=
  review_iff check_41498039b0bb_9 e
example : tests check_41498039b0bb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十四条（节选）　防护方案应当经专家评审论证，报管道所在地县级以上人民政府管道保护主管部门批准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e85c9b5517a_14 : Rule :=
  ⟨"防护方案", "防护方案", "", "经专家评审论证，报管道所在地县级以上人民政府管道保护主管部门批准", .duty⟩
theorem rule_6e85c9b5517a_14 (e : Evidence) :
    review check_6e85c9b5517a_14 e = outcome check_6e85c9b5517a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e85c9b5517a_14.context = .yes ∧ e.party check_6e85c9b5517a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e85c9b5517a_14.action = .yes ∧ qualification check_6e85c9b5517a_14 e = .yes :=
  review_iff check_6e85c9b5517a_14 e
example : tests check_6e85c9b5517a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第二十一条（节选）　商场、医院、广场、公园、机场、车站、旅游景区等公共场所经营或者管理单位，应当利用相关设施宣传社会科学知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe6b11dfd193_21 : Rule :=
  ⟨"商场、医院、广场、公园、机场、车站、旅游景区等公共场所经营或者管理单位，", "本分句依上下文确定的适用主体", "", "利用相关设施宣传社会科学知识", .duty⟩
theorem rule_fe6b11dfd193_21 (e : Evidence) :
    review check_fe6b11dfd193_21 e = outcome check_fe6b11dfd193_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe6b11dfd193_21.context = .yes ∧ e.party check_fe6b11dfd193_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe6b11dfd193_21.action = .yes ∧ qualification check_fe6b11dfd193_21 e = .yes :=
  review_iff check_fe6b11dfd193_21 e
example : tests check_fe6b11dfd193_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第二十一条（节选）　科研院所、大专院校、医疗卫生单位和社会团体应当支持和组织科技人员、教师、学生和医疗卫生工作者开展科普活动，进行科普宣传；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6256590e2fc5_21 : Rule :=
  ⟨"科研院所、大专院校、医疗卫生单位和社会团体", "本分句依上下文确定的适用主体", "", "支持和组织科技人员、教师、学生和医疗卫生工作者开展科普活动，进行科普宣传", .duty⟩
theorem rule_6256590e2fc5_21 (e : Evidence) :
    review check_6256590e2fc5_21 e = outcome check_6256590e2fc5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6256590e2fc5_21.context = .yes ∧ e.party check_6256590e2fc5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6256590e2fc5_21.action = .yes ∧ qualification check_6256590e2fc5_21 e = .yes :=
  review_iff check_6256590e2fc5_21 e
example : tests check_6256590e2fc5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第二十二条（节选）　承储政府储备粮的企业，应当具备符合国家标准和技术规范要求的粮食仓储设施设备，具有必要的粮食保管检验、防治等管理技术人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4955515a8833_22 : Rule :=
  ⟨"承储政府储备粮的企业，", "本分句依上下文确定的适用主体", "", "具备符合国家标准和技术规范要求的粮食仓储设施设备，具有必要的粮食保管检验、防治等管理技术人员", .duty⟩
theorem rule_4955515a8833_22 (e : Evidence) :
    review check_4955515a8833_22 e = outcome check_4955515a8833_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4955515a8833_22.context = .yes ∧ e.party check_4955515a8833_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4955515a8833_22.action = .yes ∧ qualification check_4955515a8833_22 e = .yes :=
  review_iff check_4955515a8833_22 e
example : tests check_4955515a8833_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十三条（节选）　红十字会接受国外、境外组织或者个人捐赠的物资，应当按照国家有关规定办理通关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f23b75b7416_13 : Rule :=
  ⟨"红十字会接受国外、境外组织或者个人捐赠的物资，", "本分句依上下文确定的适用主体", "", "按照国家有关规定办理通关手续", .duty⟩
theorem rule_3f23b75b7416_13 (e : Evidence) :
    review check_3f23b75b7416_13 e = outcome check_3f23b75b7416_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f23b75b7416_13.context = .yes ∧ e.party check_3f23b75b7416_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f23b75b7416_13.action = .yes ∧ qualification check_3f23b75b7416_13 e = .yes :=
  review_iff check_3f23b75b7416_13 e
example : tests check_3f23b75b7416_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第十七条（节选）　属于不可移动红色资源的，县级人民政府应当根据红色资源名录，按照国家和省的有关规定，设置保护标识，建立记录档案，明确具体保护机构，并依法采取相应保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de3c6091d0b1_17 : Rule :=
  ⟨"属于不可移动红色资源的", "县级人民政府", "", "根据红色资源名录，按照国家和省的有关规定，设置保护标识，建立记录档案，明确具体保护机构，并依法采取相应保护措施", .duty⟩
theorem rule_de3c6091d0b1_17 (e : Evidence) :
    review check_de3c6091d0b1_17 e = outcome check_de3c6091d0b1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_de3c6091d0b1_17.context = .yes ∧ e.party check_de3c6091d0b1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de3c6091d0b1_17.action = .yes ∧ qualification check_de3c6091d0b1_17 e = .yes :=
  review_iff check_de3c6091d0b1_17 e
example : tests check_de3c6091d0b1_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三十九条（节选）　文化和旅游（文物）、新闻出版、电影、广播电视、档案、退役军人、住房城乡建设等部门和单位应当依法对红色资源保护传承利用开展监督管理、行政执法，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de3c6091d0b1_39 : Rule :=
  ⟨"文化和旅游（文物）、新闻出版、电影、广播电视、档案、退役军人、住房城乡建设等部门和单位", "文化和旅游（文物）、新闻出版、电影、广播电视、档案、退役军人、住房城乡建设等部门和单位", "依法", "对红色资源保护传承利用开展监督管理、行政执法，依法查处违法行为", .duty⟩
theorem rule_de3c6091d0b1_39 (e : Evidence) :
    review check_de3c6091d0b1_39 e = outcome check_de3c6091d0b1_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_de3c6091d0b1_39.context = .yes ∧ e.party check_de3c6091d0b1_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de3c6091d0b1_39.action = .yes ∧ qualification check_de3c6091d0b1_39 e = .yes :=
  review_iff check_de3c6091d0b1_39 e
example : tests check_de3c6091d0b1_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第四条（节选）　自然灾害防治工作应当坚持总体国家安全观，统筹发展与安全；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46c6e8b741f1_4 : Rule :=
  ⟨"自然灾害防治工作", "自然灾害防治工作", "", "坚持总体国家安全观，统筹发展与安全", .duty⟩
theorem rule_46c6e8b741f1_4 (e : Evidence) :
    review check_46c6e8b741f1_4 e = outcome check_46c6e8b741f1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_46c6e8b741f1_4.context = .yes ∧ e.party check_46c6e8b741f1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46c6e8b741f1_4.action = .yes ∧ qualification check_46c6e8b741f1_4 e = .yes :=
  review_iff check_46c6e8b741f1_4 e
example : tests check_46c6e8b741f1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第十五条（节选）　编制自然灾害防治规划，应当采取论证会、听证会或者公开征求意见等形式，广泛征询公众和专家意见，报本级人民政府批准，按照规定报上一级主管部门备案，并及时向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46c6e8b741f1_15 : Rule :=
  ⟨"编制自然灾害防治规划，", "本分句依上下文确定的适用主体", "", "采取论证会、听证会或者公开征求意见等形式，广泛征询公众和专家意见，报本级人民政府批准，按照规定报上一级主管部门备案，并及时向社会公布", .duty⟩
theorem rule_46c6e8b741f1_15 (e : Evidence) :
    review check_46c6e8b741f1_15 e = outcome check_46c6e8b741f1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_46c6e8b741f1_15.context = .yes ∧ e.party check_46c6e8b741f1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46c6e8b741f1_15.action = .yes ∧ qualification check_46c6e8b741f1_15 e = .yes :=
  review_iff check_46c6e8b741f1_15 e
example : tests check_46c6e8b741f1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第五十四条（节选）　受灾人员需要安置的，灾害发生地人民政府应当在确保安全的前提下，采取就地安置与异地安置、政府安置与自行安置、集中安置与分散安置相结合的方式进行安置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46c6e8b741f1_54 : Rule :=
  ⟨"受灾人员需要安置的", "灾害发生地人民政府", "", "在确保安全的前提下，采取就地安置与异地安置、政府安置与自行安置、集中安置与分散安置相结合的方式进行安置", .duty⟩
theorem rule_46c6e8b741f1_54 (e : Evidence) :
    review check_46c6e8b741f1_54 e = outcome check_46c6e8b741f1_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_46c6e8b741f1_54.context = .yes ∧ e.party check_46c6e8b741f1_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46c6e8b741f1_54.action = .yes ∧ qualification check_46c6e8b741f1_54 e = .yes :=
  review_iff check_46c6e8b741f1_54 e
example : tests check_46c6e8b741f1_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第四十四条（节选）　产茶地区县级以上人民政府农业农村行政主管部门应当支持社会组织建立肥料、农药、覆盖物等农业投入品配送服务体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d625032bfb3_44 : Rule :=
  ⟨"产茶地区县级以上人民政府农业农村行政主管部门", "产茶地区县级以上人民政府农业农村行政主管部门", "", "支持社会组织建立肥料、农药、覆盖物等农业投入品配送服务体系", .duty⟩
theorem rule_4d625032bfb3_44 (e : Evidence) :
    review check_4d625032bfb3_44 e = outcome check_4d625032bfb3_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d625032bfb3_44.context = .yes ∧ e.party check_4d625032bfb3_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d625032bfb3_44.action = .yes ∧ qualification check_4d625032bfb3_44 e = .yes :=
  review_iff check_4d625032bfb3_44 e
example : tests check_4d625032bfb3_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第十二条（节选）　见义勇为发生地公安机关、民政部门的证明材料，可以作为确认见义勇为的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd11b7e61055_12 : Rule :=
  ⟨"见义勇为发生地公安机关、民政部门的证明材料，", "本分句依上下文确定的适用主体", "", "作为确认见义勇为的依据", .choice⟩
theorem rule_fd11b7e61055_12 (e : Evidence) :
    review check_fd11b7e61055_12 e = outcome check_fd11b7e61055_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd11b7e61055_12.context = .yes ∧ e.party check_fd11b7e61055_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd11b7e61055_12.action = .yes ∧ qualification check_fd11b7e61055_12 e = .yes :=
  review_iff check_fd11b7e61055_12 e
example : tests check_fd11b7e61055_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十一条（节选）　公安机关对人身、财产安全需要保护的见义勇为人员及其近亲属，应当依法采取措施予以保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd11b7e61055_31 : Rule :=
  ⟨"公安机关对人身、财产安全需要保护的见义勇为人员及其近亲属，", "本分句依上下文确定的适用主体", "依法", "采取措施予以保护", .duty⟩
theorem rule_fd11b7e61055_31 (e : Evidence) :
    review check_fd11b7e61055_31 e = outcome check_fd11b7e61055_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd11b7e61055_31.context = .yes ∧ e.party check_fd11b7e61055_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd11b7e61055_31.action = .yes ∧ qualification check_fd11b7e61055_31 e = .yes :=
  review_iff check_fd11b7e61055_31 e
example : tests check_fd11b7e61055_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第十七条（节选）　为社会提供公证数据的产品质量检验机构，必须经省级以上人民政府计量行政部门对其计量检定、测试的能力和可靠性考核合格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ecb8dece76b6_17 : Rule :=
  ⟨"为社会提供公证数据的产品质量检验机构，", "本分句依上下文确定的适用主体", "", "经省级以上人民政府计量行政部门对其计量检定、测试的能力和可靠性考核合格", .duty⟩
theorem rule_ecb8dece76b6_17 (e : Evidence) :
    review check_ecb8dece76b6_17 e = outcome check_ecb8dece76b6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecb8dece76b6_17.context = .yes ∧ e.party check_ecb8dece76b6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecb8dece76b6_17.action = .yes ∧ qualification check_ecb8dece76b6_17 e = .yes :=
  review_iff check_ecb8dece76b6_17 e
example : tests check_ecb8dece76b6_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第十八条（节选）　增设、调换、变更限制性的道路交通信号灯、交通标志、交通标线，应当经交通运输、公安、住房城乡建设等部门共同论证，并在实施前7日向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38af5d638033_18 : Rule :=
  ⟨"增设、调换、变更限制性的道路交通信号灯、交通标志、交通标线，", "本分句依上下文确定的适用主体", "", "经交通运输、公安、住房城乡建设等部门共同论证，并在实施前7日向社会公告", .duty⟩
theorem rule_38af5d638033_18 (e : Evidence) :
    review check_38af5d638033_18 e = outcome check_38af5d638033_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_18.context = .yes ∧ e.party check_38af5d638033_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_18.action = .yes ∧ qualification check_38af5d638033_18 e = .yes :=
  review_iff check_38af5d638033_18 e
example : tests check_38af5d638033_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二十六条（节选）　道路管理部门对在道路上开设道口进行审批，影响交通安全的，应当事先征求公安机关交通管理部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38af5d638033_26 : Rule :=
  ⟨"道路管理部门对在道路上开设道口进行审批，影响交通安全的，", "本分句依上下文确定的适用主体", "事先", "征求公安机关交通管理部门的意见", .duty⟩
theorem rule_38af5d638033_26 (e : Evidence) :
    review check_38af5d638033_26 e = outcome check_38af5d638033_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_26.context = .yes ∧ e.party check_38af5d638033_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_26.action = .yes ∧ qualification check_38af5d638033_26 e = .yes :=
  review_iff check_38af5d638033_26 e
example : tests check_38af5d638033_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第三十一条（节选）　机动车在道路上临时停车，应当按照顺行方向紧靠道路右侧停放，同时开启危险报警闪光灯；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38af5d638033_31 : Rule :=
  ⟨"机动车在道路上临时停车，", "本分句依上下文确定的适用主体", "", "按照顺行方向紧靠道路右侧停放，同时开启危险报警闪光灯", .duty⟩
theorem rule_38af5d638033_31 (e : Evidence) :
    review check_38af5d638033_31 e = outcome check_38af5d638033_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_31.context = .yes ∧ e.party check_38af5d638033_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_31.action = .yes ∧ qualification check_38af5d638033_31 e = .yes :=
  review_iff check_38af5d638033_31 e
example : tests check_38af5d638033_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四十七条（节选）　县级人民政府应当按照规定及时向上级人民政府报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38af5d638033_47 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "按照规定及时向上级人民政府报告", .duty⟩
theorem rule_38af5d638033_47 (e : Evidence) :
    review check_38af5d638033_47 e = outcome check_38af5d638033_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_47.context = .yes ∧ e.party check_38af5d638033_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_47.action = .yes ∧ qualification check_38af5d638033_47 e = .yes :=
  review_iff check_38af5d638033_47 e
example : tests check_38af5d638033_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第五十八条（节选）　交通警察抄告执法，必须在清晰、醒目、完整、有效的交通标志、交通标线的路段进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38af5d638033_58 : Rule :=
  ⟨"交通警察抄告执法，", "本分句依上下文确定的适用主体", "", "在清晰、醒目、完整、有效的交通标志、交通标线的路段进行", .duty⟩
theorem rule_38af5d638033_58 (e : Evidence) :
    review check_38af5d638033_58 e = outcome check_38af5d638033_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_58.context = .yes ∧ e.party check_38af5d638033_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_58.action = .yes ∧ qualification check_38af5d638033_58 e = .yes :=
  review_iff check_38af5d638033_58 e
example : tests check_38af5d638033_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第七十五条（节选）　对存在交通安全隐患的机关、企业事业单位、社会团体以及其他组织，应当责令其限期整改；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38af5d638033_75 : Rule :=
  ⟨"对存在交通安全隐患的机关、企业事业单位、社会团体以及其他组织，", "本分句依上下文确定的适用主体", "", "责令其限期整改", .duty⟩
theorem rule_38af5d638033_75 (e : Evidence) :
    review check_38af5d638033_75 e = outcome check_38af5d638033_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_75.context = .yes ∧ e.party check_38af5d638033_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_75.action = .yes ∧ qualification check_38af5d638033_75 e = .yes :=
  review_iff check_38af5d638033_75 e
example : tests check_38af5d638033_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第三条（节选）　公安机关交通管理部门及其交通警察，对于情节轻微、未影响道路通行的交通安全违法行为，应当坚持教育为主的原则，给予口头警告后放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7470114e96e0_3 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察，对于情节轻微、未影响道路通行的交通安全违法行为，", "本分句依上下文确定的适用主体", "", "坚持教育为主的原则，给予口头警告后放行", .duty⟩
theorem rule_7470114e96e0_3 (e : Evidence) :
    review check_7470114e96e0_3 e = outcome check_7470114e96e0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7470114e96e0_3.context = .yes ∧ e.party check_7470114e96e0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7470114e96e0_3.action = .yes ∧ qualification check_7470114e96e0_3 e = .yes :=
  review_iff check_7470114e96e0_3 e
example : tests check_7470114e96e0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三十条（节选）　带有邮政专用标志的车辆运递邮件，确需通过公安机关交通管理部门划定的禁行路段，经公安机关交通管理部门同意，在确保安全畅通的前提下，可以通行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f258ebe6e1e_30 : Rule :=
  ⟨"带有邮政专用标志的车辆运递邮件，确需通过公安机关交通管理部门划定的禁行路段，经公安机关交通管理部门同意，在确保安全畅通的前提下，", "本分句依上下文确定的适用主体", "", "通行", .choice⟩
theorem rule_9f258ebe6e1e_30 (e : Evidence) :
    review check_9f258ebe6e1e_30 e = outcome check_9f258ebe6e1e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f258ebe6e1e_30.context = .yes ∧ e.party check_9f258ebe6e1e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f258ebe6e1e_30.action = .yes ∧ qualification check_9f258ebe6e1e_30 e = .yes :=
  review_iff check_9f258ebe6e1e_30 e
example : tests check_9f258ebe6e1e_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第四十八条（节选）　邮政管理部门及其执法人员应当遵守国家法律、法规，维护当事人的合法权益，恪守职责，持证上岗，公正执法；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f258ebe6e1e_48 : Rule :=
  ⟨"邮政管理部门及其执法人员", "邮政管理部门及其执法人员", "", "遵守国家法律、法规，维护当事人的合法权益，恪守职责，持证上岗，公正执法", .duty⟩
theorem rule_9f258ebe6e1e_48 (e : Evidence) :
    review check_9f258ebe6e1e_48 e = outcome check_9f258ebe6e1e_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f258ebe6e1e_48.context = .yes ∧ e.party check_9f258ebe6e1e_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f258ebe6e1e_48.action = .yes ∧ qualification check_9f258ebe6e1e_48 e = .yes :=
  review_iff check_9f258ebe6e1e_48 e
example : tests check_9f258ebe6e1e_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十三条（节选）　猎捕有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物的，应当依法取得县级以上人民政府野生动物保护主管部门核发的狩猎证，并服从猎捕量限额管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5c89c2fbe26_23 : Rule :=
  ⟨"猎捕有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物的，", "本分句依上下文确定的适用主体", "依法", "取得县级以上人民政府野生动物保护主管部门核发的狩猎证，并服从猎捕量限额管理", .duty⟩
theorem rule_e5c89c2fbe26_23 (e : Evidence) :
    review check_e5c89c2fbe26_23 e = outcome check_e5c89c2fbe26_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5c89c2fbe26_23.context = .yes ∧ e.party check_e5c89c2fbe26_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5c89c2fbe26_23.action = .yes ∧ qualification check_e5c89c2fbe26_23 e = .yes :=
  review_iff check_e5c89c2fbe26_23 e
example : tests check_e5c89c2fbe26_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十四条（节选）　县级以上人民政府应当建立由野生动物保护主管部门牵头，公安、交通运输、生态环境、市场监管、邮政管理等部门组成的野生动物联合执法工作联动机制，推动野生动物保护工作数字化、智能化，加强野生动物及其栖息地行政执法信息共享，加大对违法猎捕、交易、利用、运输、携带、寄递、食用野生动物及其制品，以及破坏野生动物栖息地等行为的查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5c89c2fbe26_34 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立由野生动物保护主管部门牵头，公安、交通运输、生态环境、市场监管、邮政管理等部门组成的野生动物联合执法工作联动机制，推动野生动物保护工作数字化、智能化，加强野生动物及其栖息地行政执法信息共享，加大对违法猎捕、交易、利用、运输、携带、寄递、食用野生动物及其制品，以及破坏野生动物栖息地等行为的查处", .duty⟩
theorem rule_e5c89c2fbe26_34 (e : Evidence) :
    review check_e5c89c2fbe26_34 e = outcome check_e5c89c2fbe26_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5c89c2fbe26_34.context = .yes ∧ e.party check_e5c89c2fbe26_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5c89c2fbe26_34.action = .yes ∧ qualification check_e5c89c2fbe26_34 e = .yes :=
  review_iff check_e5c89c2fbe26_34 e
example : tests check_e5c89c2fbe26_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第二十三条（节选）　传统利用区内应当合理保存传统文化生态，适度发展文化旅游、特色生态产业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19b0f537fac5_23 : Rule :=
  ⟨"传统利用区内", "本分句依上下文确定的适用主体", "", "合理保存传统文化生态，适度发展文化旅游、特色生态产业", .duty⟩
theorem rule_19b0f537fac5_23 (e : Evidence) :
    review check_19b0f537fac5_23 e = outcome check_19b0f537fac5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_19b0f537fac5_23.context = .yes ∧ e.party check_19b0f537fac5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19b0f537fac5_23.action = .yes ∧ qualification check_19b0f537fac5_23 e = .yes :=
  review_iff check_19b0f537fac5_23 e
example : tests check_19b0f537fac5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第三十二条（节选）　在遭受特大洪涝灾害情况下，当地人民政府应当增加防汛专项资金用于抗洪抢险、防洪工程和水文、气象测报、预警设施水毁修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a817a50ad380_32 : Rule :=
  ⟨"在遭受特大洪涝灾害情况下", "当地人民政府", "", "增加防汛专项资金用于抗洪抢险、防洪工程和水文、气象测报、预警设施水毁修复", .duty⟩
theorem rule_a817a50ad380_32 (e : Evidence) :
    review check_a817a50ad380_32 e = outcome check_a817a50ad380_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a817a50ad380_32.context = .yes ∧ e.party check_a817a50ad380_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a817a50ad380_32.action = .yes ∧ qualification check_a817a50ad380_32 e = .yes :=
  review_iff check_a817a50ad380_32 e
example : tests check_a817a50ad380_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第三条（节选）　预防未成年人犯罪工作，应当坚持党委领导、政府主导、部门联动、学校和家庭尽责、社会协同、公众参与、法治保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6cdc7d1cd61b_3 : Rule :=
  ⟨"预防未成年人犯罪工作，", "本分句依上下文确定的适用主体", "", "坚持党委领导、政府主导、部门联动、学校和家庭尽责、社会协同、公众参与、法治保障", .duty⟩
theorem rule_6cdc7d1cd61b_3 (e : Evidence) :
    review check_6cdc7d1cd61b_3 e = outcome check_6cdc7d1cd61b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cdc7d1cd61b_3.context = .yes ∧ e.party check_6cdc7d1cd61b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cdc7d1cd61b_3.action = .yes ∧ qualification check_6cdc7d1cd61b_3 e = .yes :=
  review_iff check_6cdc7d1cd61b_3 e
example : tests check_6cdc7d1cd61b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第十八条（节选）　教育、公安、司法行政、人力资源社会保障等部门应当共同建立健全适合专门学校特点的工作考核评价、教育培训和奖惩制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6cdc7d1cd61b_18 : Rule :=
  ⟨"教育、公安、司法行政、人力资源社会保障等部门", "教育、公安、司法行政、人力资源社会保障等部门", "共同", "建立健全适合专门学校特点的工作考核评价、教育培训和奖惩制度", .duty⟩
theorem rule_6cdc7d1cd61b_18 (e : Evidence) :
    review check_6cdc7d1cd61b_18 e = outcome check_6cdc7d1cd61b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cdc7d1cd61b_18.context = .yes ∧ e.party check_6cdc7d1cd61b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cdc7d1cd61b_18.action = .yes ∧ qualification check_6cdc7d1cd61b_18 e = .yes :=
  review_iff check_6cdc7d1cd61b_18 e
example : tests check_6cdc7d1cd61b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十三条（节选）　风景名胜区管理机构应当对风景名胜区有害外来物种进行预防、治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5398ec2875e1_23 : Rule :=
  ⟨"风景名胜区管理机构", "风景名胜区管理机构", "", "对风景名胜区有害外来物种进行预防、治理", .duty⟩
theorem rule_5398ec2875e1_23 (e : Evidence) :
    review check_5398ec2875e1_23 e = outcome check_5398ec2875e1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5398ec2875e1_23.context = .yes ∧ e.party check_5398ec2875e1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5398ec2875e1_23.action = .yes ∧ qualification check_5398ec2875e1_23 e = .yes :=
  review_iff check_5398ec2875e1_23 e
example : tests check_5398ec2875e1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第二十五条（节选）　批发市场出具的统一格式的销售单据可以作为进货者的进货查验记录凭证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe71c29d6ed8_25 : Rule :=
  ⟨"批发市场出具的统一格式的销售单据", "本分句依上下文确定的适用主体", "", "作为进货者的进货查验记录凭证", .choice⟩
theorem rule_fe71c29d6ed8_25 (e : Evidence) :
    review check_fe71c29d6ed8_25 e = outcome check_fe71c29d6ed8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe71c29d6ed8_25.context = .yes ∧ e.party check_fe71c29d6ed8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe71c29d6ed8_25.action = .yes ∧ qualification check_fe71c29d6ed8_25 e = .yes :=
  review_iff check_fe71c29d6ed8_25 e
example : tests check_fe71c29d6ed8_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第六十八条（节选）　经检验确认的抽检结论，可以作为判定同一批次食品、食品添加剂、食品相关产品质量安全的依据；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe71c29d6ed8_68 : Rule :=
  ⟨"经检验确认的抽检结论，", "本分句依上下文确定的适用主体", "", "作为判定同一批次食品、食品添加剂、食品相关产品质量安全的依据", .choice⟩
theorem rule_fe71c29d6ed8_68 (e : Evidence) :
    review check_fe71c29d6ed8_68 e = outcome check_fe71c29d6ed8_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe71c29d6ed8_68.context = .yes ∧ e.party check_fe71c29d6ed8_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe71c29d6ed8_68.action = .yes ∧ qualification check_fe71c29d6ed8_68 e = .yes :=
  review_iff check_fe71c29d6ed8_68 e
example : tests check_fe71c29d6ed8_68 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十二条（节选）　符合相关规定的，可以获得省相应专项资金的支持。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb0aaecca007_22 : Rule :=
  ⟨"符合相关规定的，", "本分句依上下文确定的适用主体", "", "获得省相应专项资金的支持", .choice⟩
theorem rule_bb0aaecca007_22 (e : Evidence) :
    review check_bb0aaecca007_22 e = outcome check_bb0aaecca007_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb0aaecca007_22.context = .yes ∧ e.party check_bb0aaecca007_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb0aaecca007_22.action = .yes ∧ qualification check_bb0aaecca007_22 e = .yes :=
  review_iff check_bb0aaecca007_22 e
example : tests check_bb0aaecca007_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第十二条（节选）　高速公路养护车辆、工程作业车应当安装示警灯，喷涂明显标志图案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_286b61528f3a_12 : Rule :=
  ⟨"高速公路养护车辆、工程作业车", "本分句依上下文确定的适用主体", "", "安装示警灯，喷涂明显标志图案", .duty⟩
theorem rule_286b61528f3a_12 (e : Evidence) :
    review check_286b61528f3a_12 e = outcome check_286b61528f3a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_286b61528f3a_12.context = .yes ∧ e.party check_286b61528f3a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_286b61528f3a_12.action = .yes ∧ qualification check_286b61528f3a_12 e = .yes :=
  review_iff check_286b61528f3a_12 e
example : tests check_286b61528f3a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第四十二条（节选）　因交通事故等原因造成相关设施损毁的，应当及时维修、恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_286b61528f3a_42 : Rule :=
  ⟨"因交通事故等原因造成相关设施损毁的，", "本分句依上下文确定的适用主体", "及时", "维修、恢复", .duty⟩
theorem rule_286b61528f3a_42 (e : Evidence) :
    review check_286b61528f3a_42 e = outcome check_286b61528f3a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_286b61528f3a_42.context = .yes ∧ e.party check_286b61528f3a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_286b61528f3a_42.action = .yes ∧ qualification check_286b61528f3a_42 e = .yes :=
  review_iff check_286b61528f3a_42 e
example : tests check_286b61528f3a_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
