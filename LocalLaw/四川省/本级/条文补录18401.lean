import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第五十七条（节选）　本省选出的全国人民代表大会代表，省、自治州、设区的市的人民代表大会代表，可以向原选举单位的常务委员会书面提出辞职，
首项明确行为的选择办理
-/
def check_2b47bed82cb9_57 : Rule :=
  ⟨"本省选出的全国人民代表大会代表，省、自治州、设区的市的人民代表大会代表，", "本分句依上下文确定的适用主体", "", "向原选举单位的常务委员会书面提出辞职", .choice⟩
theorem rule_2b47bed82cb9_57 (e : Evidence) :
    review check_2b47bed82cb9_57 e = outcome check_2b47bed82cb9_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b47bed82cb9_57.context = .yes ∧ e.party check_2b47bed82cb9_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b47bed82cb9_57.action = .yes ∧ qualification check_2b47bed82cb9_57 e = .yes :=
  review_iff check_2b47bed82cb9_57 e
example : tests check_2b47bed82cb9_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第三十八条（节选）　管理专利工作的部门处理专利纠纷时，有权进行现场检查，
首项明确行为的行使权利
-/
def check_f1f6318e690d_38 : Rule :=
  ⟨"管理专利工作的部门处理专利纠纷时，", "本分句依上下文确定的适用主体", "", "进行现场检查", .right⟩
theorem rule_f1f6318e690d_38 (e : Evidence) :
    review check_f1f6318e690d_38 e = outcome check_f1f6318e690d_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1f6318e690d_38.context = .yes ∧ e.party check_f1f6318e690d_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1f6318e690d_38.action = .yes ∧ qualification check_f1f6318e690d_38 e = .yes :=
  review_iff check_f1f6318e690d_38 e
example : tests check_f1f6318e690d_38 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第二十七条（节选）　医疗机构应当规范进药渠道，
首项明确行为的履行义务
-/
def check_269e820c5cf3_27 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗机构", "", "规范进药渠道", .duty⟩
theorem rule_269e820c5cf3_27 (e : Evidence) :
    review check_269e820c5cf3_27 e = outcome check_269e820c5cf3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_269e820c5cf3_27.context = .yes ∧ e.party check_269e820c5cf3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_269e820c5cf3_27.action = .yes ∧ qualification check_269e820c5cf3_27 e = .yes :=
  review_iff check_269e820c5cf3_27 e
example : tests check_269e820c5cf3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第十八条（节选）　开展行政监督检查应当依法进行，
首项明确行为的履行义务
-/
def check_858059421c4d_18 : Rule :=
  ⟨"开展行政监督检查", "本分句依上下文确定的适用主体", "", "依法进行", .duty⟩
theorem rule_858059421c4d_18 (e : Evidence) :
    review check_858059421c4d_18 e = outcome check_858059421c4d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_858059421c4d_18.context = .yes ∧ e.party check_858059421c4d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858059421c4d_18.action = .yes ∧ qualification check_858059421c4d_18 e = .yes :=
  review_iff check_858059421c4d_18 e
example : tests check_858059421c4d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第六十九条（节选）　未经法定程序，任何组织和个人不得擅自改变政府投资、资助或者配套、配置的养老服务设施使用性质，
首项明确行为的禁止行为
-/
def check_45cf83735c66_69 : Rule :=
  ⟨"未经法定程序", "任何组织和个人", "擅自", "改变政府投资、资助或者配套、配置的养老服务设施使用性质", .ban⟩
theorem rule_45cf83735c66_69 (e : Evidence) :
    review check_45cf83735c66_69 e = outcome check_45cf83735c66_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cf83735c66_69.context = .yes ∧ e.party check_45cf83735c66_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cf83735c66_69.action = .yes ∧ qualification check_45cf83735c66_69 e = .yes :=
  review_iff check_45cf83735c66_69 e
example : tests check_45cf83735c66_69 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第十一条（节选）　劳动和社会保障行政部门依法开展劳动和社会保障监察工作时，有关单位和人员应当给予协助，
首项明确行为的履行义务
-/
def check_30f10677ce82_11 : Rule :=
  ⟨"劳动和社会保障行政部门依法开展劳动和社会保障监察工作时", "有关单位和人员", "", "给予协助", .duty⟩
theorem rule_30f10677ce82_11 (e : Evidence) :
    review check_30f10677ce82_11 e = outcome check_30f10677ce82_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_30f10677ce82_11.context = .yes ∧ e.party check_30f10677ce82_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30f10677ce82_11.action = .yes ∧ qualification check_30f10677ce82_11 e = .yes :=
  review_iff check_30f10677ce82_11 e
example : tests check_30f10677ce82_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第三十三条（节选）　医疗机构不得使用非卫生技术人员从事医疗卫生技术工作，
首项明确行为的禁止行为
-/
def check_c250768a7f1e_33 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗机构", "", "使用非卫生技术人员从事医疗卫生技术工作", .ban⟩
theorem rule_c250768a7f1e_33 (e : Evidence) :
    review check_c250768a7f1e_33 e = outcome check_c250768a7f1e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_33.context = .yes ∧ e.party check_c250768a7f1e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_33.action = .yes ∧ qualification check_c250768a7f1e_33 e = .yes :=
  review_iff check_c250768a7f1e_33 e
example : tests check_c250768a7f1e_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第四十八条（节选）　单一水源供水的嘉陵江流域县级以上地方人民政府应当建设应急水源或者备用水源，
首项明确行为的履行义务
-/
def check_2776517efd7d_48 : Rule :=
  ⟨"本条适用范围与共同条件", "单一水源供水的嘉陵江流域县级以上地方人民政府", "", "建设应急水源或者备用水源", .duty⟩
theorem rule_2776517efd7d_48 (e : Evidence) :
    review check_2776517efd7d_48 e = outcome check_2776517efd7d_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_2776517efd7d_48.context = .yes ∧ e.party check_2776517efd7d_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2776517efd7d_48.action = .yes ∧ qualification check_2776517efd7d_48 e = .yes :=
  review_iff check_2776517efd7d_48 e
example : tests check_2776517efd7d_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四十三条（节选）　从事收集、贮存、利用、处置危险废物经营活动的单位，应当按照规定建立管理台账，
首项明确行为的履行义务
-/
def check_4c3f3d7c25e8_43 : Rule :=
  ⟨"从事收集、贮存、利用、处置危险废物经营活动的单位，", "本分句依上下文确定的适用主体", "", "按照规定建立管理台账", .duty⟩
theorem rule_4c3f3d7c25e8_43 (e : Evidence) :
    review check_4c3f3d7c25e8_43 e = outcome check_4c3f3d7c25e8_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c3f3d7c25e8_43.context = .yes ∧ e.party check_4c3f3d7c25e8_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c3f3d7c25e8_43.action = .yes ∧ qualification check_4c3f3d7c25e8_43 e = .yes :=
  review_iff check_4c3f3d7c25e8_43 e
example : tests check_4c3f3d7c25e8_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第五十三条（节选）　在乡、村规划区内使用现有集体建设用地进行乡镇企业、乡村公共建筑、公共设施和公益事业建设的，建设单位或者个人应当持建设工程设计方案、村民委员会书面意见等相关材料向镇、乡人民政府提出申请，
首项明确行为的履行义务
-/
def check_8797dac80494_53 : Rule :=
  ⟨"在乡、村规划区内使用现有集体建设用地进行乡镇企业、乡村公共建筑、公共设施和公益事业建设的", "建设单位或者个人", "", "持建设工程设计方案、村民委员会书面意见等相关材料向镇、乡人民政府提出申请", .duty⟩
theorem rule_8797dac80494_53 (e : Evidence) :
    review check_8797dac80494_53 e = outcome check_8797dac80494_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_8797dac80494_53.context = .yes ∧ e.party check_8797dac80494_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8797dac80494_53.action = .yes ∧ qualification check_8797dac80494_53 e = .yes :=
  review_iff check_8797dac80494_53 e
example : tests check_8797dac80494_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第二十二条（节选）　一般控制区内禁止开发性、生产性建设活动，
首项明确行为的禁止行为
-/
def check_a918762fe453_22 : Rule :=
  ⟨"一般控制区内", "本分句依上下文确定的适用主体", "", "开发性、生产性建设活动", .ban⟩
theorem rule_a918762fe453_22 (e : Evidence) :
    review check_a918762fe453_22 e = outcome check_a918762fe453_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a918762fe453_22.context = .yes ∧ e.party check_a918762fe453_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a918762fe453_22.action = .yes ∧ qualification check_a918762fe453_22 e = .yes :=
  review_iff check_a918762fe453_22 e
example : tests check_a918762fe453_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第三十四条（节选）　管理机构应当加强对大熊猫的保护，
首项明确行为的履行义务
-/
def check_a918762fe453_34 : Rule :=
  ⟨"本条适用范围与共同条件", "管理机构", "", "加强对大熊猫的保护", .duty⟩
theorem rule_a918762fe453_34 (e : Evidence) :
    review check_a918762fe453_34 e = outcome check_a918762fe453_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a918762fe453_34.context = .yes ∧ e.party check_a918762fe453_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a918762fe453_34.action = .yes ∧ qualification check_a918762fe453_34 e = .yes :=
  review_iff check_a918762fe453_34 e
example : tests check_a918762fe453_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第二十一条（节选）　危险性较大的生产经营单位主要负责人和安全生产管理人员，应当依照国家和省的规定进行培训考核，
首项明确行为的履行义务
-/
def check_57de30009e03_21 : Rule :=
  ⟨"危险性较大的生产经营单位主要负责人和安全生产管理人员，", "本分句依上下文确定的适用主体", "", "依照国家和省的规定进行培训考核", .duty⟩
theorem rule_57de30009e03_21 (e : Evidence) :
    review check_57de30009e03_21 e = outcome check_57de30009e03_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_57de30009e03_21.context = .yes ∧ e.party check_57de30009e03_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57de30009e03_21.action = .yes ∧ qualification check_57de30009e03_21 e = .yes :=
  review_iff check_57de30009e03_21 e
example : tests check_57de30009e03_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十二条（节选）　不符合规定的费用不得从工伤保险基金中支付，
首项明确行为的禁止行为
-/
def check_0b3ea3538ae3_32 : Rule :=
  ⟨"本条适用范围与共同条件", "不符合规定的费用", "", "从工伤保险基金中支付", .ban⟩
theorem rule_0b3ea3538ae3_32 (e : Evidence) :
    review check_0b3ea3538ae3_32 e = outcome check_0b3ea3538ae3_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b3ea3538ae3_32.context = .yes ∧ e.party check_0b3ea3538ae3_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b3ea3538ae3_32.action = .yes ∧ qualification check_0b3ea3538ae3_32 e = .yes :=
  review_iff check_0b3ea3538ae3_32 e
example : tests check_0b3ea3538ae3_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十四条（节选）　数据处理者开展数据处理活动应当符合法律、法规的规定，
首项明确行为的履行义务
-/
def check_183c35c39f87_54 : Rule :=
  ⟨"本条适用范围与共同条件", "数据处理者开展数据处理活动", "", "符合法律、法规的规定", .duty⟩
theorem rule_183c35c39f87_54 (e : Evidence) :
    review check_183c35c39f87_54 e = outcome check_183c35c39f87_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_183c35c39f87_54.context = .yes ∧ e.party check_183c35c39f87_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_183c35c39f87_54.action = .yes ∧ qualification check_183c35c39f87_54 e = .yes :=
  review_iff check_183c35c39f87_54 e
example : tests check_183c35c39f87_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第三十六条（节选）　学校、幼儿园应当提供必要的卫生保健条件，
首项明确行为的履行义务
-/
def check_fc14fff78fca_36 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "提供必要的卫生保健条件", .duty⟩
theorem rule_fc14fff78fca_36 (e : Evidence) :
    review check_fc14fff78fca_36 e = outcome check_fc14fff78fca_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_36.context = .yes ∧ e.party check_fc14fff78fca_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_36.action = .yes ∧ qualification check_fc14fff78fca_36 e = .yes :=
  review_iff check_fc14fff78fca_36 e
example : tests check_fc14fff78fca_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十八条（节选）　从事林木种子经营和主要林木种子生产的单位和个人应当取得林草种子生产经营许可证，
首项明确行为的履行义务
-/
def check_87c33af3c91a_18 : Rule :=
  ⟨"本条适用范围与共同条件", "从事林木种子经营和主要林木种子生产的单位和个人", "", "取得林草种子生产经营许可证", .duty⟩
theorem rule_87c33af3c91a_18 (e : Evidence) :
    review check_87c33af3c91a_18 e = outcome check_87c33af3c91a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_87c33af3c91a_18.context = .yes ∧ e.party check_87c33af3c91a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87c33af3c91a_18.action = .yes ∧ qualification check_87c33af3c91a_18 e = .yes :=
  review_iff check_87c33af3c91a_18 e
example : tests check_87c33af3c91a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第四条（节选）　地方各级人民政府应当建立森林防火责任制度，
首项明确行为的履行义务
-/
def check_b96fa3783d71_4 : Rule :=
  ⟨"本条适用范围与共同条件", "地方各级人民政府", "", "建立森林防火责任制度", .duty⟩
theorem rule_b96fa3783d71_4 (e : Evidence) :
    review check_b96fa3783d71_4 e = outcome check_b96fa3783d71_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96fa3783d71_4.context = .yes ∧ e.party check_b96fa3783d71_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96fa3783d71_4.action = .yes ∧ qualification check_b96fa3783d71_4 e = .yes :=
  review_iff check_b96fa3783d71_4 e
example : tests check_b96fa3783d71_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第五条（节选）　县级以上地方人民政府森林防火指挥机构应当建立专职指挥制度，
首项明确行为的履行义务
-/
def check_b96fa3783d71_5 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府森林防火指挥机构", "", "建立专职指挥制度", .duty⟩
theorem rule_b96fa3783d71_5 (e : Evidence) :
    review check_b96fa3783d71_5 e = outcome check_b96fa3783d71_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96fa3783d71_5.context = .yes ∧ e.party check_b96fa3783d71_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96fa3783d71_5.action = .yes ∧ qualification check_b96fa3783d71_5 e = .yes :=
  review_iff check_b96fa3783d71_5 e
example : tests check_b96fa3783d71_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第六条（节选）　铁路、航空、邮政、交通运输、市场监管、港口、海关等有关部门，应当积极配合，
首项明确行为的履行义务
-/
def check_e3255757ff90_6 : Rule :=
  ⟨"铁路、航空、邮政、交通运输、市场监管、港口、海关等有关部门，", "本分句依上下文确定的适用主体", "", "积极配合", .duty⟩
theorem rule_e3255757ff90_6 (e : Evidence) :
    review check_e3255757ff90_6 e = outcome check_e3255757ff90_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3255757ff90_6.context = .yes ∧ e.party check_e3255757ff90_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3255757ff90_6.action = .yes ∧ qualification check_e3255757ff90_6 e = .yes :=
  review_iff check_e3255757ff90_6 e
example : tests check_e3255757ff90_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十五条（节选）　农林院校和试验研究单位因教学、科研确需在非疫区进行时，应当遵守国务院农业农村主管部门、林业草原主管部门的规定，
首项明确行为的履行义务
-/
def check_e3255757ff90_15 : Rule :=
  ⟨"农林院校和试验研究单位因教学、科研确需在非疫区进行时，", "本分句依上下文确定的适用主体", "", "遵守国务院农业农村主管部门、林业草原主管部门的规定", .duty⟩
theorem rule_e3255757ff90_15 (e : Evidence) :
    review check_e3255757ff90_15 e = outcome check_e3255757ff90_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3255757ff90_15.context = .yes ∧ e.party check_e3255757ff90_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3255757ff90_15.action = .yes ∧ qualification check_e3255757ff90_15 e = .yes :=
  review_iff check_e3255757ff90_15 e
example : tests check_e3255757ff90_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第三条（节选）　自治州、自治县的人民代表大会常务委员会应当于每年第三季度将下一年度的立法项目报送省人民代表大会民族宗教委员会，
首项明确行为的履行义务
-/
def check_b079fe003397_3 : Rule :=
  ⟨"本条适用范围与共同条件", "自治州、自治县的人民代表大会常务委员会", "", "于每年第三季度将下一年度的立法项目报送省人民代表大会民族宗教委员会", .duty⟩
theorem rule_b079fe003397_3 (e : Evidence) :
    review check_b079fe003397_3 e = outcome check_b079fe003397_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b079fe003397_3.context = .yes ∧ e.party check_b079fe003397_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b079fe003397_3.action = .yes ∧ qualification check_b079fe003397_3 e = .yes :=
  review_iff check_b079fe003397_3 e
example : tests check_b079fe003397_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第二十条（节选）　省水文机构应当对汇交资料进行复审、汇编和入库管理，
首项明确行为的履行义务
-/
def check_4a58e0a5b1a2_20 : Rule :=
  ⟨"本条适用范围与共同条件", "省水文机构", "", "对汇交资料进行复审、汇编和入库管理", .duty⟩
theorem rule_4a58e0a5b1a2_20 (e : Evidence) :
    review check_4a58e0a5b1a2_20 e = outcome check_4a58e0a5b1a2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a58e0a5b1a2_20.context = .yes ∧ e.party check_4a58e0a5b1a2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a58e0a5b1a2_20.action = .yes ∧ qualification check_4a58e0a5b1a2_20 e = .yes :=
  review_iff check_4a58e0a5b1a2_20 e
example : tests check_4a58e0a5b1a2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二十四条（节选）　县级以上地方各级人民政府应当加快海绵城市建设，
首项明确行为的履行义务
-/
def check_f870708159c4_24 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方各级人民政府", "", "加快海绵城市建设", .duty⟩
theorem rule_f870708159c4_24 (e : Evidence) :
    review check_f870708159c4_24 e = outcome check_f870708159c4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f870708159c4_24.context = .yes ∧ e.party check_f870708159c4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f870708159c4_24.action = .yes ∧ qualification check_f870708159c4_24 e = .yes :=
  review_iff check_f870708159c4_24 e
example : tests check_f870708159c4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二十五条（节选）　县级以上地方各级人民政府应当组织建设城市饮用水应急或者备用水源，
首项明确行为的履行义务
-/
def check_f870708159c4_25 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方各级人民政府", "", "组织建设城市饮用水应急或者备用水源", .duty⟩
theorem rule_f870708159c4_25 (e : Evidence) :
    review check_f870708159c4_25 e = outcome check_f870708159c4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f870708159c4_25.context = .yes ∧ e.party check_f870708159c4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f870708159c4_25.action = .yes ∧ qualification check_f870708159c4_25 e = .yes :=
  review_iff check_f870708159c4_25 e
example : tests check_f870708159c4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第十三条（节选）　经营者提供商品或者服务应当尽到必要的告知义务，
首项明确行为的履行义务
-/
def check_4ba3cd5029e6_13 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者提供商品或者服务", "", "尽到必要的告知义务", .duty⟩
theorem rule_4ba3cd5029e6_13 (e : Evidence) :
    review check_4ba3cd5029e6_13 e = outcome check_4ba3cd5029e6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba3cd5029e6_13.context = .yes ∧ e.party check_4ba3cd5029e6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba3cd5029e6_13.action = .yes ∧ qualification check_4ba3cd5029e6_13 e = .yes :=
  review_iff check_4ba3cd5029e6_13 e
example : tests check_4ba3cd5029e6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二十七条（节选）　从事餐饮、住宿、洗浴的经营者，应当向消费者明示所提供的商品和服务项目的价格，
首项明确行为的履行义务
-/
def check_4ba3cd5029e6_27 : Rule :=
  ⟨"从事餐饮、住宿、洗浴的经营者，", "本分句依上下文确定的适用主体", "", "向消费者明示所提供的商品和服务项目的价格", .duty⟩
theorem rule_4ba3cd5029e6_27 (e : Evidence) :
    review check_4ba3cd5029e6_27 e = outcome check_4ba3cd5029e6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba3cd5029e6_27.context = .yes ∧ e.party check_4ba3cd5029e6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba3cd5029e6_27.action = .yes ∧ qualification check_4ba3cd5029e6_27 e = .yes :=
  review_iff check_4ba3cd5029e6_27 e
example : tests check_4ba3cd5029e6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第二十九条（节选）　幼儿园、学校、老年公寓、养老院、福利院应当建立消防安全制度，
首项明确行为的履行义务
-/
def check_f0d06874fe7c_29 : Rule :=
  ⟨"幼儿园、学校、老年公寓、养老院、福利院", "本分句依上下文确定的适用主体", "", "建立消防安全制度", .duty⟩
theorem rule_f0d06874fe7c_29 (e : Evidence) :
    review check_f0d06874fe7c_29 e = outcome check_f0d06874fe7c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_29.context = .yes ∧ e.party check_f0d06874fe7c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_29.action = .yes ∧ qualification check_f0d06874fe7c_29 e = .yes :=
  review_iff check_f0d06874fe7c_29 e
example : tests check_f0d06874fe7c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第四十四条（节选）　换届期间业主委员会不得就选聘、续聘、解聘物业服务人、使用建筑物及其附属设施的维修资金等共同管理事项组织召开业主大会会议，
首项明确行为的禁止行为
-/
def check_c3961b007c34_44 : Rule :=
  ⟨"本条适用范围与共同条件", "换届期间业主委员会", "", "就选聘、续聘、解聘物业服务人、使用建筑物及其附属设施的维修资金等共同管理事项组织召开业主大会会议", .ban⟩
theorem rule_c3961b007c34_44 (e : Evidence) :
    review check_c3961b007c34_44 e = outcome check_c3961b007c34_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3961b007c34_44.context = .yes ∧ e.party check_c3961b007c34_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3961b007c34_44.action = .yes ∧ qualification check_c3961b007c34_44 e = .yes :=
  review_iff check_c3961b007c34_44 e
example : tests check_c3961b007c34_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第二十二条（节选）　邮政、快递、物流等经营单位应当建立寄递实名登记、收寄验视、信息保存以及收寄人员禁毒培训等管理制度，
首项明确行为的履行义务
-/
def check_7458e3c7f8a3_22 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政、快递、物流等经营单位", "", "建立寄递实名登记、收寄验视、信息保存以及收寄人员禁毒培训等管理制度", .duty⟩
theorem rule_7458e3c7f8a3_22 (e : Evidence) :
    review check_7458e3c7f8a3_22 e = outcome check_7458e3c7f8a3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7458e3c7f8a3_22.context = .yes ∧ e.party check_7458e3c7f8a3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7458e3c7f8a3_22.action = .yes ∧ qualification check_7458e3c7f8a3_22 e = .yes :=
  review_iff check_7458e3c7f8a3_22 e
example : tests check_7458e3c7f8a3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第二十三条（节选）　公路、铁路、水路、航空等交通运输经营单位应当加强对驾驶人员的日常管理，
首项明确行为的履行义务
-/
def check_7458e3c7f8a3_23 : Rule :=
  ⟨"本条适用范围与共同条件", "公路、铁路、水路、航空等交通运输经营单位", "", "加强对驾驶人员的日常管理", .duty⟩
theorem rule_7458e3c7f8a3_23 (e : Evidence) :
    review check_7458e3c7f8a3_23 e = outcome check_7458e3c7f8a3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7458e3c7f8a3_23.context = .yes ∧ e.party check_7458e3c7f8a3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7458e3c7f8a3_23.action = .yes ∧ qualification check_7458e3c7f8a3_23 e = .yes :=
  review_iff check_7458e3c7f8a3_23 e
example : tests check_7458e3c7f8a3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第三十二条（节选）　县级以上卫生健康部门应当会同公安机关、药品监督管理部门，
首项明确行为的履行义务
-/
def check_7458e3c7f8a3_32 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上卫生健康部门", "", "会同公安机关、药品监督管理部门", .duty⟩
theorem rule_7458e3c7f8a3_32 (e : Evidence) :
    review check_7458e3c7f8a3_32 e = outcome check_7458e3c7f8a3_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7458e3c7f8a3_32.context = .yes ∧ e.party check_7458e3c7f8a3_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7458e3c7f8a3_32.action = .yes ∧ qualification check_7458e3c7f8a3_32 e = .yes :=
  review_iff check_7458e3c7f8a3_32 e
example : tests check_7458e3c7f8a3_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第三十四条（节选）　公安机关对执法活动中发现的吸毒人员应当进行吸毒成瘾认定，
首项明确行为的履行义务
-/
def check_7458e3c7f8a3_34 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关对执法活动中发现的吸毒人员", "", "进行吸毒成瘾认定", .duty⟩
theorem rule_7458e3c7f8a3_34 (e : Evidence) :
    review check_7458e3c7f8a3_34 e = outcome check_7458e3c7f8a3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_7458e3c7f8a3_34.context = .yes ∧ e.party check_7458e3c7f8a3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7458e3c7f8a3_34.action = .yes ∧ qualification check_7458e3c7f8a3_34 e = .yes :=
  review_iff check_7458e3c7f8a3_34 e
example : tests check_7458e3c7f8a3_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第三十七条（节选）　禁毒委员会应当协调相关成员单位利用当地医疗卫生资源，
首项明确行为的履行义务
-/
def check_7458e3c7f8a3_37 : Rule :=
  ⟨"本条适用范围与共同条件", "禁毒委员会", "", "协调相关成员单位利用当地医疗卫生资源", .duty⟩
theorem rule_7458e3c7f8a3_37 (e : Evidence) :
    review check_7458e3c7f8a3_37 e = outcome check_7458e3c7f8a3_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_7458e3c7f8a3_37.context = .yes ∧ e.party check_7458e3c7f8a3_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7458e3c7f8a3_37.action = .yes ∧ qualification check_7458e3c7f8a3_37 e = .yes :=
  review_iff check_7458e3c7f8a3_37 e
example : tests check_7458e3c7f8a3_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十二条（节选）　以营利为目的，移栽胸高直径10厘米以上活立木的，必须制定移栽方案，
首项明确行为的履行义务
-/
def check_1da57659e7a6_32 : Rule :=
  ⟨"以营利为目的，移栽胸高直径10厘米以上活立木的，", "本分句依上下文确定的适用主体", "", "制定移栽方案", .duty⟩
theorem rule_1da57659e7a6_32 (e : Evidence) :
    review check_1da57659e7a6_32 e = outcome check_1da57659e7a6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1da57659e7a6_32.context = .yes ∧ e.party check_1da57659e7a6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1da57659e7a6_32.action = .yes ∧ qualification check_1da57659e7a6_32 e = .yes :=
  review_iff check_1da57659e7a6_32 e
example : tests check_1da57659e7a6_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五十七条（节选）　县级以上地方人民政府应当推进校企协同创新和成果转化，
首项明确行为的履行义务
-/
def check_3198c03cb11b_57 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府", "", "推进校企协同创新和成果转化", .duty⟩
theorem rule_3198c03cb11b_57 (e : Evidence) :
    review check_3198c03cb11b_57 e = outcome check_3198c03cb11b_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_3198c03cb11b_57.context = .yes ∧ e.party check_3198c03cb11b_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3198c03cb11b_57.action = .yes ∧ qualification check_3198c03cb11b_57 e = .yes :=
  review_iff check_3198c03cb11b_57 e
example : tests check_3198c03cb11b_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三十一条（节选）　低空协同管理空域内的通用航空飞行活动，应当按照低空协同管理空域管理与使用规则报备，
首项明确行为的履行义务
-/
def check_1cce285f864f_31 : Rule :=
  ⟨"低空协同管理空域内的通用航空飞行活动，", "本分句依上下文确定的适用主体", "", "按照低空协同管理空域管理与使用规则报备", .duty⟩
theorem rule_1cce285f864f_31 (e : Evidence) :
    review check_1cce285f864f_31 e = outcome check_1cce285f864f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cce285f864f_31.context = .yes ∧ e.party check_1cce285f864f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cce285f864f_31.action = .yes ∧ qualification check_1cce285f864f_31 e = .yes :=
  review_iff check_1cce285f864f_31 e
example : tests check_1cce285f864f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第四条（节选）　四川省境内的城乡机关、团体、部队、学校、企事业单位和全体公民，都必须遵守本条例，
首项明确行为的履行义务
-/
def check_875c5f4972a4_4 : Rule :=
  ⟨"四川省境内的城乡机关、团体、部队、学校、企事业单位和全体公民，都", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_875c5f4972a4_4 (e : Evidence) :
    review check_875c5f4972a4_4 e = outcome check_875c5f4972a4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_875c5f4972a4_4.context = .yes ∧ e.party check_875c5f4972a4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875c5f4972a4_4.action = .yes ∧ qualification check_875c5f4972a4_4 e = .yes :=
  review_iff check_875c5f4972a4_4 e
example : tests check_875c5f4972a4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第五十条（节选）　食品小作坊、小经营店及摊贩生产经营食品应当符合食品安全标准，
首项明确行为的履行义务
-/
def check_d040942681ff_50 : Rule :=
  ⟨"食品小作坊、小经营店及摊贩生产经营食品", "本分句依上下文确定的适用主体", "", "符合食品安全标准", .duty⟩
theorem rule_d040942681ff_50 (e : Evidence) :
    review check_d040942681ff_50 e = outcome check_d040942681ff_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_d040942681ff_50.context = .yes ∧ e.party check_d040942681ff_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d040942681ff_50.action = .yes ∧ qualification check_d040942681ff_50 e = .yes :=
  review_iff check_d040942681ff_50 e
example : tests check_d040942681ff_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三十六条（节选）　社会投资高速公路项目收费期届满，高速公路经营者应当将高速公路及其附属设施、与高速公路项目有关的其他权益按照合同约定移交省人民政府指定的项目接收单位，
首项明确行为的履行义务
-/
def check_e5669cdbddaf_36 : Rule :=
  ⟨"社会投资高速公路项目收费期届满", "高速公路经营者", "", "将高速公路及其附属设施、与高速公路项目有关的其他权益按照合同约定移交省人民政府指定的项目接收单位", .duty⟩
theorem rule_e5669cdbddaf_36 (e : Evidence) :
    review check_e5669cdbddaf_36 e = outcome check_e5669cdbddaf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5669cdbddaf_36.context = .yes ∧ e.party check_e5669cdbddaf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5669cdbddaf_36.action = .yes ∧ qualification check_e5669cdbddaf_36 e = .yes :=
  review_iff check_e5669cdbddaf_36 e
example : tests check_e5669cdbddaf_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
