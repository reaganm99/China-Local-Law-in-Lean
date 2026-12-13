import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二十二条（节选）　不得携犬进入机关、医院、学校、幼儿园、疗养院、少年儿童活动场所、体育场馆、博物馆、图书馆、影剧院、宾馆、饭店、商场、室内农贸市场、金融经营场所，以及设有犬只禁入标识的公园、风景名胜区等公共场所。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7856588b0f28_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携犬进入机关、医院、学校、幼儿园、疗养院、少年儿童活动场所、体育场馆、博物馆、图书馆、影剧院、宾馆、饭店、商场、室内农贸市场、金融经营场所，以及设有犬只禁入标识的公园、风景名胜区等公共场所", .ban⟩
theorem rule_7856588b0f28_22 (e : Evidence) :
    review check_7856588b0f28_22 e = outcome check_7856588b0f28_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7856588b0f28_22.context = .yes ∧ e.party check_7856588b0f28_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7856588b0f28_22.action = .yes ∧ qualification check_7856588b0f28_22 e = .yes :=
  review_iff check_7856588b0f28_22 e
example : tests check_7856588b0f28_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第二十六条（节选）　已经进入的，保护和管理单位应当要求其离开；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b818cb4a569f_26 : Rule :=
  ⟨"已经进入的", "保护和管理单位", "", "要求其离开", .duty⟩
theorem rule_b818cb4a569f_26 (e : Evidence) :
    review check_b818cb4a569f_26 e = outcome check_b818cb4a569f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b818cb4a569f_26.context = .yes ∧ e.party check_b818cb4a569f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b818cb4a569f_26.action = .yes ∧ qualification check_b818cb4a569f_26 e = .yes :=
  review_iff check_b818cb4a569f_26 e
example : tests check_b818cb4a569f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第五十条（节选）　禁止侵占或者擅自占用、挪移、拆除、损坏风景名胜区内的公用设施、夜景灯光设施以及其他公共设施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_76c6519fcf02_50 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "侵占或者擅自占用、挪移、拆除、损坏风景名胜区内的公用设施、夜景灯光设施以及其他公共设施", .ban⟩
theorem rule_76c6519fcf02_50 (e : Evidence) :
    review check_76c6519fcf02_50 e = outcome check_76c6519fcf02_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_76c6519fcf02_50.context = .yes ∧ e.party check_76c6519fcf02_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76c6519fcf02_50.action = .yes ∧ qualification check_76c6519fcf02_50 e = .yes :=
  review_iff check_76c6519fcf02_50 e
example : tests check_76c6519fcf02_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二条（节选）　本市落实男女平等基本国策，采取必要措施，促进男女平等，依法保障妇女在政治、经济、文化、社会和家庭生活等方面的权益，消除对妇女一切形式的歧视，禁止排斥、限制妇女依法享有和行使各项权益。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b4f23f7b5c93_2 : Rule :=
  ⟨"本市落实男女平等基本国策，采取必要措施，促进男女平等，依法保障妇女在政治、经济、文化、社会和家庭生活等方面的权益，消除对妇女一切形式的歧视，", "本分句依上下文确定的适用主体", "", "排斥、限制妇女依法享有和行使各项权益", .ban⟩
theorem rule_b4f23f7b5c93_2 (e : Evidence) :
    review check_b4f23f7b5c93_2 e = outcome check_b4f23f7b5c93_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f23f7b5c93_2.context = .yes ∧ e.party check_b4f23f7b5c93_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f23f7b5c93_2.action = .yes ∧ qualification check_b4f23f7b5c93_2 e = .yes :=
  review_iff check_b4f23f7b5c93_2 e
example : tests check_b4f23f7b5c93_2 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第三十六条（节选）　民用建筑所有权人、使用权人或者其委托的物业服务企业应当保障民用建筑用能系统的正常运行，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ac63fd6c002_36 : Rule :=
  ⟨"本条适用范围与共同条件", "民用建筑所有权人、使用权人或者其委托的物业服务企业", "", "保障民用建筑用能系统的正常运行", .duty⟩
theorem rule_4ac63fd6c002_36 (e : Evidence) :
    review check_4ac63fd6c002_36 e = outcome check_4ac63fd6c002_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ac63fd6c002_36.context = .yes ∧ e.party check_4ac63fd6c002_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ac63fd6c002_36.action = .yes ∧ qualification check_4ac63fd6c002_36 e = .yes :=
  review_iff check_4ac63fd6c002_36 e
example : tests check_4ac63fd6c002_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第四十三条（节选）　本条例第三十九条、第四十条、第四十一条、第四十二条规定的行政处罚，有关行政主管部门可以依法委托管理机构实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4e05b612cca1_43 : Rule :=
  ⟨"本条例第三十九条、第四十条、第四十一条、第四十二条规定的行政处罚", "有关行政主管部门", "", "依法委托管理机构实施", .choice⟩
theorem rule_4e05b612cca1_43 (e : Evidence) :
    review check_4e05b612cca1_43 e = outcome check_4e05b612cca1_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e05b612cca1_43.context = .yes ∧ e.party check_4e05b612cca1_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e05b612cca1_43.action = .yes ∧ qualification check_4e05b612cca1_43 e = .yes :=
  review_iff check_4e05b612cca1_43 e
example : tests check_4e05b612cca1_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十九条（节选）　禁止采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_515e0fb155dc_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息", .ban⟩
theorem rule_515e0fb155dc_29 (e : Evidence) :
    review check_515e0fb155dc_29 e = outcome check_515e0fb155dc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_515e0fb155dc_29.context = .yes ∧ e.party check_515e0fb155dc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_515e0fb155dc_29.action = .yes ∧ qualification check_515e0fb155dc_29 e = .yes :=
  review_iff check_515e0fb155dc_29 e
example : tests check_515e0fb155dc_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十一条（节选）　严格执行长江经济带发展负面清单和沿江产业发展政策，严禁产能严重过剩、污染物排放量大、环境风险突出的产业转移输入，推动沿江产业升级，保障产业结构和布局与流域生态系统和资源环境承载能力相适应。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_44474dc3f795_41 : Rule :=
  ⟨"严格执行长江经济带发展负面清单和沿江产业发展政策，", "本分句依上下文确定的适用主体", "", "产能严重过剩、污染物排放量大、环境风险突出的产业转移输入，推动沿江产业升级，保障产业结构和布局与流域生态系统和资源环境承载能力相适应", .ban⟩
theorem rule_44474dc3f795_41 (e : Evidence) :
    review check_44474dc3f795_41 e = outcome check_44474dc3f795_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_44474dc3f795_41.context = .yes ∧ e.party check_44474dc3f795_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44474dc3f795_41.action = .yes ∧ qualification check_44474dc3f795_41 e = .yes :=
  review_iff check_44474dc3f795_41 e
example : tests check_44474dc3f795_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第四十二条（节选）　属于先进技术企业和产品出口企业的，其照顾办理户粮关系的人数，可以在原规定名额的基础上增加一名。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2c817345546_42 : Rule :=
  ⟨"属于先进技术企业和产品出口企业的，其照顾办理户粮关系的人数，", "本分句依上下文确定的适用主体", "", "在原规定名额的基础上增加一名", .choice⟩
theorem rule_d2c817345546_42 (e : Evidence) :
    review check_d2c817345546_42 e = outcome check_d2c817345546_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c817345546_42.context = .yes ∧ e.party check_d2c817345546_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c817345546_42.action = .yes ∧ qualification check_d2c817345546_42 e = .yes :=
  review_iff check_d2c817345546_42 e
example : tests check_d2c817345546_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
