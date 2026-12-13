import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十条（节选）　各级人民政府及人力资源社会保障、农业农村等部门应当加强有文化、懂技术、善经营、会管理的高素质农民、农村实用人才和创业创新带头人培养，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c19e42ea53c4_30 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及人力资源社会保障、农业农村等部门", "", "加强有文化、懂技术、善经营、会管理的高素质农民、农村实用人才和创业创新带头人培养", .duty⟩
theorem rule_c19e42ea53c4_30 (e : Evidence) :
    review check_c19e42ea53c4_30 e = outcome check_c19e42ea53c4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_30.context = .yes ∧ e.party check_c19e42ea53c4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_30.action = .yes ∧ qualification check_c19e42ea53c4_30 e = .yes :=
  review_iff check_c19e42ea53c4_30 e
example : tests check_c19e42ea53c4_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十四条（节选）　县级以上人民政府应当建立财政支持的农业保险大灾风险分散机制，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c19e42ea53c4_64 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立财政支持的农业保险大灾风险分散机制", .duty⟩
theorem rule_c19e42ea53c4_64 (e : Evidence) :
    review check_c19e42ea53c4_64 e = outcome check_c19e42ea53c4_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_64.context = .yes ∧ e.party check_c19e42ea53c4_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_64.action = .yes ∧ qualification check_c19e42ea53c4_64 e = .yes :=
  review_iff check_c19e42ea53c4_64 e
example : tests check_c19e42ea53c4_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十二条（节选）　产品质量检验机构应当出具真实、准确和公正的检验数据和结论，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b117e7da3da_22 : Rule :=
  ⟨"本条适用范围与共同条件", "产品质量检验机构", "", "出具真实、准确和公正的检验数据和结论", .duty⟩
theorem rule_1b117e7da3da_22 (e : Evidence) :
    review check_1b117e7da3da_22 e = outcome check_1b117e7da3da_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_22.context = .yes ∧ e.party check_1b117e7da3da_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_22.action = .yes ∧ qualification check_1b117e7da3da_22 e = .yes :=
  review_iff check_1b117e7da3da_22 e
example : tests check_1b117e7da3da_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十一条（节选）　印刷者承接印刷产品质量检验合格证、产品标识、名优标志、认证标志、条码等质量标志时，应当查验相关的证明，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b117e7da3da_31 : Rule :=
  ⟨"印刷者承接印刷产品质量检验合格证、产品标识、名优标志、认证标志、条码等质量标志时，", "本分句依上下文确定的适用主体", "", "查验相关的证明", .duty⟩
theorem rule_1b117e7da3da_31 (e : Evidence) :
    review check_1b117e7da3da_31 e = outcome check_1b117e7da3da_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_31.context = .yes ∧ e.party check_1b117e7da3da_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_31.action = .yes ∧ qualification check_1b117e7da3da_31 e = .yes :=
  review_iff check_1b117e7da3da_31 e
example : tests check_1b117e7da3da_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十九条（节选）　卫生健康主管部门、乡（镇）人民政府和街道办事处实施监督检查，应当符合依法行政的基本要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d5e54530b5b8_49 : Rule :=
  ⟨"卫生健康主管部门、乡（镇）人民政府和街道办事处实施监督检查，", "本分句依上下文确定的适用主体", "", "符合依法行政的基本要求", .duty⟩
theorem rule_d5e54530b5b8_49 (e : Evidence) :
    review check_d5e54530b5b8_49 e = outcome check_d5e54530b5b8_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_49.context = .yes ∧ e.party check_d5e54530b5b8_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_49.action = .yes ∧ qualification check_d5e54530b5b8_49 e = .yes :=
  review_iff check_d5e54530b5b8_49 e
example : tests check_d5e54530b5b8_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十七条（节选）　未经授权或者委托，任何人才中介服务机构不得开展人事代理。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16809ba9a83b_17 : Rule :=
  ⟨"未经授权或者委托", "任何人才中介服务机构", "", "开展人事代理", .ban⟩
theorem rule_16809ba9a83b_17 (e : Evidence) :
    review check_16809ba9a83b_17 e = outcome check_16809ba9a83b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_17.context = .yes ∧ e.party check_16809ba9a83b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_17.action = .yes ∧ qualification check_16809ba9a83b_17 e = .yes :=
  review_iff check_16809ba9a83b_17 e
example : tests check_16809ba9a83b_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第四十二条（节选）　当事人对人力资源社会保障行政部门作出的行政处罚决定、延期作出或者不作出行政许可决定等具体行政行为不服的,可以依法申请行政复议或者提起行政诉讼。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16809ba9a83b_42 : Rule :=
  ⟨"当事人对人力资源社会保障行政部门作出的行政处罚决定、延期作出或者不作出行政许可决定等具体行政行为不服的,", "本分句依上下文确定的适用主体", "", "依法申请行政复议或者提起行政诉讼", .choice⟩
theorem rule_16809ba9a83b_42 (e : Evidence) :
    review check_16809ba9a83b_42 e = outcome check_16809ba9a83b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_42.context = .yes ∧ e.party check_16809ba9a83b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_42.action = .yes ∧ qualification check_16809ba9a83b_42 e = .yes :=
  review_iff check_16809ba9a83b_42 e
example : tests check_16809ba9a83b_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十二条（节选）　代表提出建议、批评和意见，应当使用统一的专用纸，逐项填写并签名，字迹清晰。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8ced354526ef_12 : Rule :=
  ⟨"代表提出建议、批评和意见，", "本分句依上下文确定的适用主体", "", "使用统一的专用纸，逐项填写并签名，字迹清晰", .duty⟩
theorem rule_8ced354526ef_12 (e : Evidence) :
    review check_8ced354526ef_12 e = outcome check_8ced354526ef_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_12.context = .yes ∧ e.party check_8ced354526ef_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_12.action = .yes ∧ qualification check_8ced354526ef_12 e = .yes :=
  review_iff check_8ced354526ef_12 e
example : tests check_8ced354526ef_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十九条（节选）　常务委员会会议表决任免议案前，常务委员会组成人员认为被提名人情况不清或有疑问的，经主任会议决定，可以暂不交付表决，并向常务委员会会议说明。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68a99bfa92ab_29 : Rule :=
  ⟨"常务委员会会议表决任免议案前，常务委员会组成人员认为被提名人情况不清或有疑问的，经主任会议决定，", "本分句依上下文确定的适用主体", "", "暂不交付表决，并向常务委员会会议说明", .choice⟩
theorem rule_68a99bfa92ab_29 (e : Evidence) :
    review check_68a99bfa92ab_29 e = outcome check_68a99bfa92ab_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a99bfa92ab_29.context = .yes ∧ e.party check_68a99bfa92ab_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a99bfa92ab_29.action = .yes ∧ qualification check_68a99bfa92ab_29 e = .yes :=
  review_iff check_68a99bfa92ab_29 e
example : tests check_68a99bfa92ab_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十条（节选）　临时召集的会议，可以临时通知。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aff1184042ef_10 : Rule :=
  ⟨"临时召集的会议，", "本分句依上下文确定的适用主体", "", "临时通知", .choice⟩
theorem rule_aff1184042ef_10 (e : Evidence) :
    review check_aff1184042ef_10 e = outcome check_aff1184042ef_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_10.context = .yes ∧ e.party check_aff1184042ef_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_10.action = .yes ∧ qualification check_aff1184042ef_10 e = .yes :=
  review_iff check_aff1184042ef_10 e
example : tests check_aff1184042ef_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十六条（节选）　高危和重要用户以及对供电可靠性有特殊要求的用户，应当与供电企业协商确定配备多路电源、应急保安电源和采取非电性质的应急保安措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_83a6481c4672_26 : Rule :=
  ⟨"高危和重要用户以及对供电可靠性有特殊要求的用户，", "本分句依上下文确定的适用主体", "", "与供电企业协商确定配备多路电源、应急保安电源和采取非电性质的应急保安措施", .duty⟩
theorem rule_83a6481c4672_26 (e : Evidence) :
    review check_83a6481c4672_26 e = outcome check_83a6481c4672_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_26.context = .yes ∧ e.party check_83a6481c4672_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_26.action = .yes ∧ qualification check_83a6481c4672_26 e = .yes :=
  review_iff check_83a6481c4672_26 e
example : tests check_83a6481c4672_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十三条（节选）　未经检验或者检验不合格的拖拉机、联合收割机，不得继续驾驶操作。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d56eaefacec4_13 : Rule :=
  ⟨"未经检验或者检验不合格的拖拉机、联合收割机，", "本分句依上下文确定的适用主体", "", "继续驾驶操作", .ban⟩
theorem rule_d56eaefacec4_13 (e : Evidence) :
    review check_d56eaefacec4_13 e = outcome check_d56eaefacec4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d56eaefacec4_13.context = .yes ∧ e.party check_d56eaefacec4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d56eaefacec4_13.action = .yes ∧ qualification check_d56eaefacec4_13 e = .yes :=
  review_iff check_d56eaefacec4_13 e
example : tests check_d56eaefacec4_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第五条（节选）　符合本条例第三条第一款救助条件的刑事被害人或者其近亲属，可以向办案机关提出困难救助申请。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a9de5683408_5 : Rule :=
  ⟨"符合本条例第三条第一款救助条件的刑事被害人或者其近亲属，", "本分句依上下文确定的适用主体", "", "向办案机关提出困难救助申请", .choice⟩
theorem rule_9a9de5683408_5 (e : Evidence) :
    review check_9a9de5683408_5 e = outcome check_9a9de5683408_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a9de5683408_5.context = .yes ∧ e.party check_9a9de5683408_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a9de5683408_5.action = .yes ∧ qualification check_9a9de5683408_5 e = .yes :=
  review_iff check_9a9de5683408_5 e
example : tests check_9a9de5683408_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第四十二条（节选）　经补检不合格的动物，货主应当在农业农村主管部门的监督下按照国家有关规定处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4a2c796ccf81_42 : Rule :=
  ⟨"经补检不合格的动物，货主", "本分句依上下文确定的适用主体", "", "在农业农村主管部门的监督下按照国家有关规定处理", .duty⟩
theorem rule_4a2c796ccf81_42 (e : Evidence) :
    review check_4a2c796ccf81_42 e = outcome check_4a2c796ccf81_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2c796ccf81_42.context = .yes ∧ e.party check_4a2c796ccf81_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2c796ccf81_42.action = .yes ∧ qualification check_4a2c796ccf81_42 e = .yes :=
  review_iff check_4a2c796ccf81_42 e
example : tests check_4a2c796ccf81_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十二条（节选）　自治区人民政府司法行政部门应当自收到申请材料和初步审查意见之日起二十个工作日内进行审核，并作出是否准予登记的决定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9325cd749710_12 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府司法行政部门", "", "自收到申请材料和初步审查意见之日起二十个工作日内进行审核，并作出是否准予登记的决定", .duty⟩
theorem rule_9325cd749710_12 (e : Evidence) :
    review check_9325cd749710_12 e = outcome check_9325cd749710_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9325cd749710_12.context = .yes ∧ e.party check_9325cd749710_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9325cd749710_12.action = .yes ∧ qualification check_9325cd749710_12 e = .yes :=
  review_iff check_9325cd749710_12 e
example : tests check_9325cd749710_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十一条（节选）　禁止在城乡规划区、人口集中地区和其他依法需要特殊保护的区域内，焚烧油毡、橡胶、塑料、皮革、沥青、垃圾等物质。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_693667c12bda_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在城乡规划区、人口集中地区和其他依法需要特殊保护的区域内，焚烧油毡、橡胶、塑料、皮革、沥青、垃圾等物质", .ban⟩
theorem rule_693667c12bda_31 (e : Evidence) :
    review check_693667c12bda_31 e = outcome check_693667c12bda_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_31.context = .yes ∧ e.party check_693667c12bda_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_31.action = .yes ∧ qualification check_693667c12bda_31 e = .yes :=
  review_iff check_693667c12bda_31 e
example : tests check_693667c12bda_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十二条（节选）　禁止乳制品生产企业在生鲜乳交易中实施达成垄断协议或者滥用市场支配地位，以及具有或者可能具有排除、限制竞争效果的经营者集中等垄断行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ebafe9aca48f_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "乳制品生产企业在生鲜乳交易中实施达成垄断协议或者滥用市场支配地位，以及具有或者可能具有排除、限制竞争效果的经营者集中等垄断行为", .ban⟩
theorem rule_ebafe9aca48f_22 (e : Evidence) :
    review check_ebafe9aca48f_22 e = outcome check_ebafe9aca48f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_22.context = .yes ∧ e.party check_ebafe9aca48f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_22.action = .yes ∧ qualification check_ebafe9aca48f_22 e = .yes :=
  review_iff check_ebafe9aca48f_22 e
example : tests check_ebafe9aca48f_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十六条（节选）　事故发生单位应当按照规定立即如实向事故发生地负有安全生产监督管理职责的部门报告；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8f7023be3ad0_56 : Rule :=
  ⟨"本条适用范围与共同条件", "事故发生单位", "", "按照规定立即如实向事故发生地负有安全生产监督管理职责的部门报告", .duty⟩
theorem rule_8f7023be3ad0_56 (e : Evidence) :
    review check_8f7023be3ad0_56 e = outcome check_8f7023be3ad0_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_56.context = .yes ∧ e.party check_8f7023be3ad0_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_56.action = .yes ∧ qualification check_8f7023be3ad0_56 e = .yes :=
  review_iff check_8f7023be3ad0_56 e
example : tests check_8f7023be3ad0_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十条（节选）　归侨、侨眷确因境外直系亲属病危、死亡、限期处理境外财产、参加紧急商务活动或者出国留学开学时间临近等特殊情况急需出境的，公安出入境管理部门应当根据申请人提供的有效证明，在两个工作日内作出批准或者不予批准的答复。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a65552261a7d_20 : Rule :=
  ⟨"归侨、侨眷确因境外直系亲属病危、死亡、限期处理境外财产、参加紧急商务活动或者出国留学开学时间临近等特殊情况急需出境的", "公安出入境管理部门", "", "根据申请人提供的有效证明，在两个工作日内作出批准或者不予批准的答复", .duty⟩
theorem rule_a65552261a7d_20 (e : Evidence) :
    review check_a65552261a7d_20 e = outcome check_a65552261a7d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_20.context = .yes ∧ e.party check_a65552261a7d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_20.action = .yes ∧ qualification check_a65552261a7d_20 e = .yes :=
  review_iff check_a65552261a7d_20 e
example : tests check_a65552261a7d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第五条（节选）　未成年人的父母或者其他监护人应当承担家庭教育主体责任，学习家庭教育知识，接受家庭教育指导，树立正确的家庭教育理念，加强亲子陪伴，创造良好、和睦、文明的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c3e7e9b926d_5 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "承担家庭教育主体责任，学习家庭教育知识，接受家庭教育指导，树立正确的家庭教育理念，加强亲子陪伴，创造良好、和睦、文明的家庭环境", .duty⟩
theorem rule_8c3e7e9b926d_5 (e : Evidence) :
    review check_8c3e7e9b926d_5 e = outcome check_8c3e7e9b926d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_5.context = .yes ∧ e.party check_8c3e7e9b926d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_5.action = .yes ∧ qualification check_8c3e7e9b926d_5 e = .yes :=
  review_iff check_8c3e7e9b926d_5 e
example : tests check_8c3e7e9b926d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十条（节选）　禁止在崩塌、滑坡危险区和泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3d1da0e2e8d2_10 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在崩塌、滑坡危险区和泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动", .ban⟩
theorem rule_3d1da0e2e8d2_10 (e : Evidence) :
    review check_3d1da0e2e8d2_10 e = outcome check_3d1da0e2e8d2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d1da0e2e8d2_10.context = .yes ∧ e.party check_3d1da0e2e8d2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d1da0e2e8d2_10.action = .yes ∧ qualification check_3d1da0e2e8d2_10 e = .yes :=
  review_iff check_3d1da0e2e8d2_10 e
example : tests check_3d1da0e2e8d2_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十一条（节选）　禁止在储粮区、柴草区乱拉乱接电线、吸烟和用火。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c603a37ff111_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在储粮区、柴草区乱拉乱接电线、吸烟和用火", .ban⟩
theorem rule_c603a37ff111_21 (e : Evidence) :
    review check_c603a37ff111_21 e = outcome check_c603a37ff111_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_21.context = .yes ∧ e.party check_c603a37ff111_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_21.action = .yes ∧ qualification check_c603a37ff111_21 e = .yes :=
  review_iff check_c603a37ff111_21 e
example : tests check_c603a37ff111_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十七条（节选）　火灾发生后，供水、供电、供气、气象、测绘、通信、交通运输、生态环境等有关单位，应当服从火灾现场总指挥的调度，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c603a37ff111_27 : Rule :=
  ⟨"火灾发生后，供水、供电、供气、气象、测绘、通信、交通运输、生态环境等有关单位，", "本分句依上下文确定的适用主体", "", "服从火灾现场总指挥的调度", .duty⟩
theorem rule_c603a37ff111_27 (e : Evidence) :
    review check_c603a37ff111_27 e = outcome check_c603a37ff111_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_27.context = .yes ∧ e.party check_c603a37ff111_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_27.action = .yes ∧ qualification check_c603a37ff111_27 e = .yes :=
  review_iff check_c603a37ff111_27 e
example : tests check_c603a37ff111_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十三条（节选）　未经消防救援机构同意，不得拆封或者使用被查封的部位或者场所。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c603a37ff111_33 : Rule :=
  ⟨"未经消防救援机构同意，", "本分句依上下文确定的适用主体", "", "拆封或者使用被查封的部位或者场所", .ban⟩
theorem rule_c603a37ff111_33 (e : Evidence) :
    review check_c603a37ff111_33 e = outcome check_c603a37ff111_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_33.context = .yes ∧ e.party check_c603a37ff111_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_33.action = .yes ∧ qualification check_c603a37ff111_33 e = .yes :=
  review_iff check_c603a37ff111_33 e
example : tests check_c603a37ff111_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十六条（节选）　从事建筑工程监理、工程质量检测的建筑中介服务机构，应当具备从事中介活动的相应资质条件，自主经营、自负盈亏、自担风险，依法进行中介服务活动，独立承担法律责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_270a545e5fe5_26 : Rule :=
  ⟨"从事建筑工程监理、工程质量检测的建筑中介服务机构，", "本分句依上下文确定的适用主体", "", "具备从事中介活动的相应资质条件，自主经营、自负盈亏、自担风险，依法进行中介服务活动，独立承担法律责任", .duty⟩
theorem rule_270a545e5fe5_26 (e : Evidence) :
    review check_270a545e5fe5_26 e = outcome check_270a545e5fe5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_26.context = .yes ∧ e.party check_270a545e5fe5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_26.action = .yes ∧ qualification check_270a545e5fe5_26 e = .yes :=
  review_iff check_270a545e5fe5_26 e
example : tests check_270a545e5fe5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十五条（节选）　预定征集对象所在单位或者企业事业组织应当支持其应征，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2e6d9f9fe35d_15 : Rule :=
  ⟨"本条适用范围与共同条件", "预定征集对象所在单位或者企业事业组织", "", "支持其应征", .duty⟩
theorem rule_2e6d9f9fe35d_15 (e : Evidence) :
    review check_2e6d9f9fe35d_15 e = outcome check_2e6d9f9fe35d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_15.context = .yes ∧ e.party check_2e6d9f9fe35d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_15.action = .yes ∧ qualification check_2e6d9f9fe35d_15 e = .yes :=
  review_iff check_2e6d9f9fe35d_15 e
example : tests check_2e6d9f9fe35d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十条（节选）　任何组织和个人不得散布有损民族团结进步的言论，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_486237c3273b_20 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "散布有损民族团结进步的言论", .ban⟩
theorem rule_486237c3273b_20 (e : Evidence) :
    review check_486237c3273b_20 e = outcome check_486237c3273b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_486237c3273b_20.context = .yes ∧ e.party check_486237c3273b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486237c3273b_20.action = .yes ∧ qualification check_486237c3273b_20 e = .yes :=
  review_iff check_486237c3273b_20 e
example : tests check_486237c3273b_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三十二条（节选）　因发生灾害或者意外事故，不能提前通知的，应当在抢修的同时通知用水单位和个人，尽快恢复正常供水，并报告供水行政主管部门。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c7120a31bcb_32 : Rule :=
  ⟨"因发生灾害或者意外事故，不能提前通知的，", "本分句依上下文确定的适用主体", "", "在抢修的同时通知用水单位和个人，尽快恢复正常供水，并报告供水行政主管部门", .duty⟩
theorem rule_1c7120a31bcb_32 (e : Evidence) :
    review check_1c7120a31bcb_32 e = outcome check_1c7120a31bcb_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c7120a31bcb_32.context = .yes ∧ e.party check_1c7120a31bcb_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c7120a31bcb_32.action = .yes ∧ qualification check_1c7120a31bcb_32 e = .yes :=
  review_iff check_1c7120a31bcb_32 e
example : tests check_1c7120a31bcb_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三十八条（节选）　水工程管理机构收取的水费，应当用于工程运行、管理、维护，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c7120a31bcb_38 : Rule :=
  ⟨"水工程管理机构收取的水费，", "本分句依上下文确定的适用主体", "", "用于工程运行、管理、维护", .duty⟩
theorem rule_1c7120a31bcb_38 (e : Evidence) :
    review check_1c7120a31bcb_38 e = outcome check_1c7120a31bcb_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c7120a31bcb_38.context = .yes ∧ e.party check_1c7120a31bcb_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c7120a31bcb_38.action = .yes ∧ qualification check_1c7120a31bcb_38 e = .yes :=
  review_iff check_1c7120a31bcb_38 e
example : tests check_1c7120a31bcb_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第十九条（节选）　企业事业单位和其他生产经营者排放污染物不得超过国家和自治区规定标准，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bed5e5192b3f_19 : Rule :=
  ⟨"企业事业单位和其他生产经营者排放污染物", "本分句依上下文确定的适用主体", "", "超过国家和自治区规定标准", .ban⟩
theorem rule_bed5e5192b3f_19 (e : Evidence) :
    review check_bed5e5192b3f_19 e = outcome check_bed5e5192b3f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed5e5192b3f_19.context = .yes ∧ e.party check_bed5e5192b3f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed5e5192b3f_19.action = .yes ∧ qualification check_bed5e5192b3f_19 e = .yes :=
  review_iff check_bed5e5192b3f_19 e
example : tests check_bed5e5192b3f_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十七条（节选）　对已经入侵的，应当采取措施清除，防止扩散。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9caedf8acae3_27 : Rule :=
  ⟨"对已经入侵的，", "本分句依上下文确定的适用主体", "", "采取措施清除，防止扩散", .duty⟩
theorem rule_9caedf8acae3_27 (e : Evidence) :
    review check_9caedf8acae3_27 e = outcome check_9caedf8acae3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_27.context = .yes ∧ e.party check_9caedf8acae3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_27.action = .yes ∧ qualification check_9caedf8acae3_27 e = .yes :=
  review_iff check_9caedf8acae3_27 e
example : tests check_9caedf8acae3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十一条（节选）　在以居住、医疗卫生、文化教育等为主要功能的环境敏感区，禁止新建、扩建污染环境的工业项目。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9caedf8acae3_31 : Rule :=
  ⟨"在以居住、医疗卫生、文化教育等为主要功能的环境敏感区，", "本分句依上下文确定的适用主体", "", "新建、扩建污染环境的工业项目", .ban⟩
theorem rule_9caedf8acae3_31 (e : Evidence) :
    review check_9caedf8acae3_31 e = outcome check_9caedf8acae3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_31.context = .yes ∧ e.party check_9caedf8acae3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_31.action = .yes ∧ qualification check_9caedf8acae3_31 e = .yes :=
  review_iff check_9caedf8acae3_31 e
example : tests check_9caedf8acae3_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十二条（节选）　禁止在距离架空电力线路杆塔、拉线基础外缘35千伏及以下5米、110千伏及以上10米范围内取土、打桩、钻探、开挖或者倾倒酸、碱、盐以及其他有害化学物品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cde6c0e0527e_32 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在距离架空电力线路杆塔、拉线基础外缘35千伏及以下5米、110千伏及以上10米范围内取土、打桩、钻探、开挖或者倾倒酸、碱、盐以及其他有害化学物品", .ban⟩
theorem rule_cde6c0e0527e_32 (e : Evidence) :
    review check_cde6c0e0527e_32 e = outcome check_cde6c0e0527e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_32.context = .yes ∧ e.party check_cde6c0e0527e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_32.action = .yes ∧ qualification check_cde6c0e0527e_32 e = .yes :=
  review_iff check_cde6c0e0527e_32 e
example : tests check_cde6c0e0527e_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第五条（节选）　电动自行车销售者应当销售符合强制性国家标准并获得强制性产品认证的电动自行车，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_780393bb079a_5 : Rule :=
  ⟨"电动自行车销售者", "本分句依上下文确定的适用主体", "", "销售符合强制性国家标准并获得强制性产品认证的电动自行车", .duty⟩
theorem rule_780393bb079a_5 (e : Evidence) :
    review check_780393bb079a_5 e = outcome check_780393bb079a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_780393bb079a_5.context = .yes ∧ e.party check_780393bb079a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_780393bb079a_5.action = .yes ∧ qualification check_780393bb079a_5 e = .yes :=
  review_iff check_780393bb079a_5 e
example : tests check_780393bb079a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十三条（节选）　未经同意不得擅自公开病历资料和个人信息。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5bb3bfddc0f_13 : Rule :=
  ⟨"未经同意", "本分句依上下文确定的适用主体", "", "擅自公开病历资料和个人信息", .ban⟩
theorem rule_e5bb3bfddc0f_13 (e : Evidence) :
    review check_e5bb3bfddc0f_13 e = outcome check_e5bb3bfddc0f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5bb3bfddc0f_13.context = .yes ∧ e.party check_e5bb3bfddc0f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5bb3bfddc0f_13.action = .yes ∧ qualification check_e5bb3bfddc0f_13 e = .yes :=
  review_iff check_e5bb3bfddc0f_13 e
example : tests check_e5bb3bfddc0f_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十条（节选）　现居住地与户籍所在地不一致的，由现居住地负责管控，户籍所在地应当予以配合。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_031f7a523a6c_20 : Rule :=
  ⟨"现居住地与户籍所在地不一致的，由现居住地负责管控，户籍所在地", "本分句依上下文确定的适用主体", "", "予以配合", .duty⟩
theorem rule_031f7a523a6c_20 (e : Evidence) :
    review check_031f7a523a6c_20 e = outcome check_031f7a523a6c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_20.context = .yes ∧ e.party check_031f7a523a6c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_20.action = .yes ∧ qualification check_031f7a523a6c_20 e = .yes :=
  review_iff check_031f7a523a6c_20 e
example : tests check_031f7a523a6c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十八条（节选）　拒不改正或者情节严重的，处十万元以上五十万元以下罚款，可以责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证，对直接负责的主管人员和其他直接责任人员，处一万元以上十万元以下罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_031f7a523a6c_48 : Rule :=
  ⟨"拒不改正或者情节严重的，处十万元以上五十万元以下罚款，", "本分句依上下文确定的适用主体", "", "责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证，对直接负责的主管人员和其他直接责任人员，处一万元以上十万元以下罚款", .choice⟩
theorem rule_031f7a523a6c_48 (e : Evidence) :
    review check_031f7a523a6c_48 e = outcome check_031f7a523a6c_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_48.context = .yes ∧ e.party check_031f7a523a6c_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_48.action = .yes ∧ qualification check_031f7a523a6c_48 e = .yes :=
  review_iff check_031f7a523a6c_48 e
example : tests check_031f7a523a6c_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十二条（节选）　科研机构应当支持和组织科学技术人员开展科普活动，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01dabb1abfae_22 : Rule :=
  ⟨"本条适用范围与共同条件", "科研机构", "", "支持和组织科学技术人员开展科普活动", .duty⟩
theorem rule_01dabb1abfae_22 (e : Evidence) :
    review check_01dabb1abfae_22 e = outcome check_01dabb1abfae_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_22.context = .yes ∧ e.party check_01dabb1abfae_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_22.action = .yes ∧ qualification check_01dabb1abfae_22 e = .yes :=
  review_iff check_01dabb1abfae_22 e
example : tests check_01dabb1abfae_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十一条（节选）　建设单位委托项目咨询、设计、施工、检验检测时，应当明确建筑工程的绿色建筑等级、装配式建筑装配率等指标要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_91cf92da8b5d_11 : Rule :=
  ⟨"建设单位委托项目咨询、设计、施工、检验检测时，", "本分句依上下文确定的适用主体", "", "明确建筑工程的绿色建筑等级、装配式建筑装配率等指标要求", .duty⟩
theorem rule_91cf92da8b5d_11 (e : Evidence) :
    review check_91cf92da8b5d_11 e = outcome check_91cf92da8b5d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cf92da8b5d_11.context = .yes ∧ e.party check_91cf92da8b5d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cf92da8b5d_11.action = .yes ∧ qualification check_91cf92da8b5d_11 e = .yes :=
  review_iff check_91cf92da8b5d_11 e
example : tests check_91cf92da8b5d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第九条（节选）　对定级不准确或者保护措施不符合技术规范的，应当自收到备案材料之日起十五个工作日内书面通知报送单位予以纠正。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9eda0f7342eb_9 : Rule :=
  ⟨"对定级不准确或者保护措施不符合技术规范的，", "本分句依上下文确定的适用主体", "", "自收到备案材料之日起十五个工作日内书面通知报送单位予以纠正", .duty⟩
theorem rule_9eda0f7342eb_9 (e : Evidence) :
    review check_9eda0f7342eb_9 e = outcome check_9eda0f7342eb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_9.context = .yes ∧ e.party check_9eda0f7342eb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_9.action = .yes ∧ qualification check_9eda0f7342eb_9 e = .yes :=
  review_iff check_9eda0f7342eb_9 e
example : tests check_9eda0f7342eb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第十一条（节选）　财政部门及其监督人员应当遵守国家有关保密规定，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_19302e142b0f_11 : Rule :=
  ⟨"本条适用范围与共同条件", "财政部门及其监督人员", "", "遵守国家有关保密规定", .duty⟩
theorem rule_19302e142b0f_11 (e : Evidence) :
    review check_19302e142b0f_11 e = outcome check_19302e142b0f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_19302e142b0f_11.context = .yes ∧ e.party check_19302e142b0f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19302e142b0f_11.action = .yes ∧ qualification check_19302e142b0f_11 e = .yes :=
  review_iff check_19302e142b0f_11 e
example : tests check_19302e142b0f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第十条（节选）　禁止在产区酿酒葡萄种植区保护范围内新建或者扩建化工、建材、制药、采矿、规模养殖以及产生重金属排放等对水、大气、土壤造成污染和对产区保护造成影响的项目。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c53e3c463fea_10 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在产区酿酒葡萄种植区保护范围内新建或者扩建化工、建材、制药、采矿、规模养殖以及产生重金属排放等对水、大气、土壤造成污染和对产区保护造成影响的项目", .ban⟩
theorem rule_c53e3c463fea_10 (e : Evidence) :
    review check_c53e3c463fea_10 e = outcome check_c53e3c463fea_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c53e3c463fea_10.context = .yes ∧ e.party check_c53e3c463fea_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c53e3c463fea_10.action = .yes ∧ qualification check_c53e3c463fea_10 e = .yes :=
  review_iff check_c53e3c463fea_10 e
example : tests check_c53e3c463fea_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十三条（节选）　宁夏商检机构及其指定的检验机构，可以接受对外贸易关系人、国内外有关单位或者外国检验机构的委托，办理进出口商品鉴定业务，签发鉴定证书。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f48e19602511_23 : Rule :=
  ⟨"宁夏商检机构及其指定的检验机构，", "本分句依上下文确定的适用主体", "", "接受对外贸易关系人、国内外有关单位或者外国检验机构的委托，办理进出口商品鉴定业务，签发鉴定证书", .choice⟩
theorem rule_f48e19602511_23 (e : Evidence) :
    review check_f48e19602511_23 e = outcome check_f48e19602511_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_23.context = .yes ∧ e.party check_f48e19602511_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_23.action = .yes ∧ qualification check_f48e19602511_23 e = .yes :=
  review_iff check_f48e19602511_23 e
example : tests check_f48e19602511_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十三条（节选）　未经认可或者指定的检验机构和检验人员，不得从事进出口商品的检验、鉴定工作。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f48e19602511_33 : Rule :=
  ⟨"未经认可或者指定的检验机构和检验人员，", "本分句依上下文确定的适用主体", "", "从事进出口商品的检验、鉴定工作", .ban⟩
theorem rule_f48e19602511_33 (e : Evidence) :
    review check_f48e19602511_33 e = outcome check_f48e19602511_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_33.context = .yes ∧ e.party check_f48e19602511_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_33.action = .yes ∧ qualification check_f48e19602511_33 e = .yes :=
  review_iff check_f48e19602511_33 e
example : tests check_f48e19602511_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第四条（节选）　保护野生动物及其生存环境，是公民应尽的义务，禁止任何单位和个人破坏或侵占。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0df778fd1941_4 : Rule :=
  ⟨"保护野生动物及其生存环境，是公民应尽的义务，", "本分句依上下文确定的适用主体", "", "任何单位和个人破坏或侵占", .ban⟩
theorem rule_0df778fd1941_4 (e : Evidence) :
    review check_0df778fd1941_4 e = outcome check_0df778fd1941_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_4.context = .yes ∧ e.party check_0df778fd1941_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_4.action = .yes ∧ qualification check_0df778fd1941_4 e = .yes :=
  review_iff check_0df778fd1941_4 e
example : tests check_0df778fd1941_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十三条（节选）　确需进行相关作业的，应当依法履行报批程序，并保证长城安全。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0653c7d0b8f3_13 : Rule :=
  ⟨"确需进行相关作业的，", "本分句依上下文确定的适用主体", "", "依法履行报批程序，并保证长城安全", .duty⟩
theorem rule_0653c7d0b8f3_13 (e : Evidence) :
    review check_0653c7d0b8f3_13 e = outcome check_0653c7d0b8f3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_13.context = .yes ∧ e.party check_0653c7d0b8f3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_13.action = .yes ∧ qualification check_0653c7d0b8f3_13 e = .yes :=
  review_iff check_0653c7d0b8f3_13 e
example : tests check_0653c7d0b8f3_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十四条（节选）　在治理利用区内禁止砍挖灌木、药材以及其他固沙植物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e821804081ee_14 : Rule :=
  ⟨"在治理利用区内", "本分句依上下文确定的适用主体", "", "砍挖灌木、药材以及其他固沙植物", .ban⟩
theorem rule_e821804081ee_14 (e : Evidence) :
    review check_e821804081ee_14 e = outcome check_e821804081ee_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e821804081ee_14.context = .yes ∧ e.party check_e821804081ee_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e821804081ee_14.action = .yes ∧ qualification check_e821804081ee_14 e = .yes :=
  review_iff check_e821804081ee_14 e
example : tests check_e821804081ee_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十六条（节选）　不得教唆、引诱、容留未成年人赌博或者为未成年人参与赌博提供便利条件。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_73080d1649fa_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "教唆、引诱、容留未成年人赌博或者为未成年人参与赌博提供便利条件", .ban⟩
theorem rule_73080d1649fa_26 (e : Evidence) :
    review check_73080d1649fa_26 e = outcome check_73080d1649fa_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_26.context = .yes ∧ e.party check_73080d1649fa_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_26.action = .yes ∧ qualification check_73080d1649fa_26 e = .yes :=
  review_iff check_73080d1649fa_26 e
example : tests check_73080d1649fa_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
