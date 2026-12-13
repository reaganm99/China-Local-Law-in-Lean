import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十二条（节选）　自治区人民政府应当加强野生中药资源保护，建立和完善濒危药用野生动植物保护区、药用野生动植物保护名录，支持依法开展珍贵、濒危药用野生动植物的保护、繁育及其相关研究活动。
同一主体整组行为的履行义务
-/
def check_3caa8f7fb4e6_22 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府", "", "加强野生中药资源保护，建立和完善濒危药用野生动植物保护区、药用野生动植物保护名录，支持依法开展珍贵、濒危药用野生动植物的保护、繁育及其相关研究活动", .duty⟩
theorem rule_3caa8f7fb4e6_22 (e : Evidence) :
    review check_3caa8f7fb4e6_22 e = outcome check_3caa8f7fb4e6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_22.context = .yes ∧ e.party check_3caa8f7fb4e6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_22.action = .yes ∧ qualification check_3caa8f7fb4e6_22 e = .yes :=
  review_iff check_3caa8f7fb4e6_22 e
example : tests check_3caa8f7fb4e6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第十八条（节选）　农机监理机构应当根据各地实际情况，在县、乡（镇）、村就近组织农业机械安全技术检验。
同一主体整组行为的履行义务
-/
def check_db16ac8789e5_18 : Rule :=
  ⟨"本条适用范围与共同条件", "农机监理机构", "", "根据各地实际情况，在县、乡（镇）、村就近组织农业机械安全技术检验", .duty⟩
theorem rule_db16ac8789e5_18 (e : Evidence) :
    review check_db16ac8789e5_18 e = outcome check_db16ac8789e5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_18.context = .yes ∧ e.party check_db16ac8789e5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_18.action = .yes ∧ qualification check_db16ac8789e5_18 e = .yes :=
  review_iff check_db16ac8789e5_18 e
example : tests check_db16ac8789e5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十二条（节选）　设区的市、县级人民政府有关部门以及乡镇人民政府、街道办事处，应当按照规定做好流浪犬、猫的控制和处置，防止疫病传播。
同一主体整组行为的履行义务
-/
def check_3e6731c08208_12 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县级人民政府有关部门以及乡镇人民政府、街道办事处", "", "按照规定做好流浪犬、猫的控制和处置，防止疫病传播", .duty⟩
theorem rule_3e6731c08208_12 (e : Evidence) :
    review check_3e6731c08208_12 e = outcome check_3e6731c08208_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_12.context = .yes ∧ e.party check_3e6731c08208_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_12.action = .yes ∧ qualification check_3e6731c08208_12 e = .yes :=
  review_iff check_3e6731c08208_12 e
example : tests check_3e6731c08208_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十六条（节选）　设区的市人民政府可以根据牛、羊养殖和屠宰的规模，实行牛、羊定点屠宰或者集中屠宰。
同一主体整组行为的选择办理
-/
def check_3e6731c08208_26 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市人民政府", "", "根据牛、羊养殖和屠宰的规模，实行牛、羊定点屠宰或者集中屠宰", .choice⟩
theorem rule_3e6731c08208_26 (e : Evidence) :
    review check_3e6731c08208_26 e = outcome check_3e6731c08208_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_26.context = .yes ∧ e.party check_3e6731c08208_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_26.action = .yes ∧ qualification check_3e6731c08208_26 e = .yes :=
  review_iff check_3e6731c08208_26 e
example : tests check_3e6731c08208_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第十一条（节选）　各级人民政府及其所属部门不得滥用行政权力，限定经营者销售商品的范围、方式、对象、数量、价格等；
同一主体整组行为的禁止行为
-/
def check_1249672d3bd7_11 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及其所属部门", "", "滥用行政权力，限定经营者销售商品的范围、方式、对象、数量、价格等", .ban⟩
theorem rule_1249672d3bd7_11 (e : Evidence) :
    review check_1249672d3bd7_11 e = outcome check_1249672d3bd7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1249672d3bd7_11.context = .yes ∧ e.party check_1249672d3bd7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1249672d3bd7_11.action = .yes ∧ qualification check_1249672d3bd7_11 e = .yes :=
  review_iff check_1249672d3bd7_11 e
example : tests check_1249672d3bd7_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十五条（节选）　卫生健康、生态环境、环境卫生、交通运输等主管部门应当协同配合，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_1bb91f5e4999_45 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、环境卫生、交通运输等主管部门", "", "协同配合，依法履行应急处置职责", .duty⟩
theorem rule_1bb91f5e4999_45 (e : Evidence) :
    review check_1bb91f5e4999_45 e = outcome check_1bb91f5e4999_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_45.context = .yes ∧ e.party check_1bb91f5e4999_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_45.action = .yes ∧ qualification check_1bb91f5e4999_45 e = .yes :=
  review_iff check_1bb91f5e4999_45 e
example : tests check_1bb91f5e4999_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十三条（节选）　发生突发事件造成或者可能造成土壤污染的，各级人民政府及其有关部门和责任企业事业单位以及相关生产经营者应当采取应急处置措施，防止污染扩大或者发生次生、衍生事件，并依法做好土壤污染状况监测、调查和土壤污染风险评估、风险管控、修复等工作。
同一主体整组行为的履行义务
-/
def check_47c7ed41ecfb_33 : Rule :=
  ⟨"发生突发事件造成或者可能造成土壤污染的", "各级人民政府及其有关部门和责任企业事业单位以及相关生产经营者", "", "采取应急处置措施，防止污染扩大或者发生次生、衍生事件，并依法做好土壤污染状况监测、调查和土壤污染风险评估、风险管控、修复等工作", .duty⟩
theorem rule_47c7ed41ecfb_33 (e : Evidence) :
    review check_47c7ed41ecfb_33 e = outcome check_47c7ed41ecfb_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_33.context = .yes ∧ e.party check_47c7ed41ecfb_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_33.action = .yes ∧ qualification check_47c7ed41ecfb_33 e = .yes :=
  review_iff check_47c7ed41ecfb_33 e
example : tests check_47c7ed41ecfb_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十八条（节选）　生产经营单位应当建立健全生产安全事故隐患治理制度，对排查出的事故隐患采取有效的安全防范措施，并及时予以排除。
同一主体整组行为的履行义务
-/
def check_5a84430c13b4_28 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位", "", "建立健全生产安全事故隐患治理制度，对排查出的事故隐患采取有效的安全防范措施，并及时予以排除", .duty⟩
theorem rule_5a84430c13b4_28 (e : Evidence) :
    review check_5a84430c13b4_28 e = outcome check_5a84430c13b4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_28.context = .yes ∧ e.party check_5a84430c13b4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_28.action = .yes ∧ qualification check_5a84430c13b4_28 e = .yes :=
  review_iff check_5a84430c13b4_28 e
example : tests check_5a84430c13b4_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十三条（节选）　危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工等单位应当建立应急救援组织；
同一主体整组行为的履行义务
-/
def check_5a84430c13b4_53 : Rule :=
  ⟨"本条适用范围与共同条件", "危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工等单位", "", "建立应急救援组织", .duty⟩
theorem rule_5a84430c13b4_53 (e : Evidence) :
    review check_5a84430c13b4_53 e = outcome check_5a84430c13b4_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_53.context = .yes ∧ e.party check_5a84430c13b4_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_53.action = .yes ∧ qualification check_5a84430c13b4_53 e = .yes :=
  review_iff check_5a84430c13b4_53 e
example : tests check_5a84430c13b4_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十一条（节选）　各级人民政府和有关部门应当对刑满释放和戒毒的妇女进行帮教，采用多种形式，解决其生产、工作和生活问题，帮助其融入社会。
同一主体整组行为的履行义务
-/
def check_33663d30cb0a_31 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和有关部门", "", "对刑满释放和戒毒的妇女进行帮教，采用多种形式，解决其生产、工作和生活问题，帮助其融入社会", .duty⟩
theorem rule_33663d30cb0a_31 (e : Evidence) :
    review check_33663d30cb0a_31 e = outcome check_33663d30cb0a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_31.context = .yes ∧ e.party check_33663d30cb0a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_31.action = .yes ∧ qualification check_33663d30cb0a_31 e = .yes :=
  review_iff check_33663d30cb0a_31 e
example : tests check_33663d30cb0a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十二条（节选）　在紧急情况下，履行统一领导职责或者负责组织处置突发事件的人民政府可以灵活确定应急处置措施的步骤、顺序、方式、形式和时限，变通或者部分省略有关行政程序；
同一主体整组行为的选择办理
-/
def check_1f21668d2bba_42 : Rule :=
  ⟨"在紧急情况下", "履行统一领导职责或者负责组织处置突发事件的人民政府", "", "灵活确定应急处置措施的步骤、顺序、方式、形式和时限，变通或者部分省略有关行政程序", .choice⟩
theorem rule_1f21668d2bba_42 (e : Evidence) :
    review check_1f21668d2bba_42 e = outcome check_1f21668d2bba_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_42.context = .yes ∧ e.party check_1f21668d2bba_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_42.action = .yes ∧ qualification check_1f21668d2bba_42 e = .yes :=
  review_iff check_1f21668d2bba_42 e
example : tests check_1f21668d2bba_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十五条（节选）　任何单位和个人不得编造、传播有关突发事件发生、事态发展或者应急处置工作虚假信息。
同一主体整组行为的禁止行为
-/
def check_1f21668d2bba_45 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "编造、传播有关突发事件发生、事态发展或者应急处置工作虚假信息", .ban⟩
theorem rule_1f21668d2bba_45 (e : Evidence) :
    review check_1f21668d2bba_45 e = outcome check_1f21668d2bba_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_45.context = .yes ∧ e.party check_1f21668d2bba_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_45.action = .yes ∧ qualification check_1f21668d2bba_45 e = .yes :=
  review_iff check_1f21668d2bba_45 e
example : tests check_1f21668d2bba_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第六条（节选）　县级以上人民政府应当将红十字应急救援工作纳入政府应急管理体系，将红十字救援队伍、仓储设施、物资储备、信息保障和应急救援培训基地等列入当地应急体系规划建设。
同一主体整组行为的履行义务
-/
def check_bedbd3cbe742_6 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将红十字应急救援工作纳入政府应急管理体系，将红十字救援队伍、仓储设施、物资储备、信息保障和应急救援培训基地等列入当地应急体系规划建设", .duty⟩
theorem rule_bedbd3cbe742_6 (e : Evidence) :
    review check_bedbd3cbe742_6 e = outcome check_bedbd3cbe742_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_bedbd3cbe742_6.context = .yes ∧ e.party check_bedbd3cbe742_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bedbd3cbe742_6.action = .yes ∧ qualification check_bedbd3cbe742_6 e = .yes :=
  review_iff check_bedbd3cbe742_6 e
example : tests check_bedbd3cbe742_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十六条（节选）　县级以上人民政府及其有关部门可以依法通过购买服务等方式，支持红十字会承接防灾救灾、应急救护培训、人道救助、养老服务、志愿服务、生命教育、对外交流等与红十字会职责相关的社会服务项目，推动红十字事业可持续发展。
同一主体整组行为的选择办理
-/
def check_bedbd3cbe742_16 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "依法通过购买服务等方式，支持红十字会承接防灾救灾、应急救护培训、人道救助、养老服务、志愿服务、生命教育、对外交流等与红十字会职责相关的社会服务项目，推动红十字事业可持续发展", .choice⟩
theorem rule_bedbd3cbe742_16 (e : Evidence) :
    review check_bedbd3cbe742_16 e = outcome check_bedbd3cbe742_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bedbd3cbe742_16.context = .yes ∧ e.party check_bedbd3cbe742_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bedbd3cbe742_16.action = .yes ∧ qualification check_bedbd3cbe742_16 e = .yes :=
  review_iff check_bedbd3cbe742_16 e
example : tests check_bedbd3cbe742_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十条（节选）　文物收藏单位应当按照国家有关规定确认风险等级，并按照风险等级进行安全防护管理。
同一主体整组行为的履行义务
-/
def check_9a7551d8aa07_30 : Rule :=
  ⟨"本条适用范围与共同条件", "文物收藏单位", "", "按照国家有关规定确认风险等级，并按照风险等级进行安全防护管理", .duty⟩
theorem rule_9a7551d8aa07_30 (e : Evidence) :
    review check_9a7551d8aa07_30 e = outcome check_9a7551d8aa07_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7551d8aa07_30.context = .yes ∧ e.party check_9a7551d8aa07_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7551d8aa07_30.action = .yes ∧ qualification check_9a7551d8aa07_30 e = .yes :=
  review_iff check_9a7551d8aa07_30 e
example : tests check_9a7551d8aa07_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十二条（节选）　任何单位和个人不得擅自占用林木种质资源库、种质资源保护区、种质资源保护地。
同一主体整组行为的禁止行为
-/
def check_a1748d8fa2ae_12 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "擅自占用林木种质资源库、种质资源保护区、种质资源保护地", .ban⟩
theorem rule_a1748d8fa2ae_12 (e : Evidence) :
    review check_a1748d8fa2ae_12 e = outcome check_a1748d8fa2ae_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1748d8fa2ae_12.context = .yes ∧ e.party check_a1748d8fa2ae_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1748d8fa2ae_12.action = .yes ∧ qualification check_a1748d8fa2ae_12 e = .yes :=
  review_iff check_a1748d8fa2ae_12 e
example : tests check_a1748d8fa2ae_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第五十九条（节选）　化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，应当采取防渗漏等措施，并建设地下水水质监测井进行监测，定期向生态环境主管部门提交地下水水质监测报告。
同一主体整组行为的履行义务
-/
def check_3d2ad24e5d8b_59 : Rule :=
  ⟨"本条适用范围与共同条件", "化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位", "", "采取防渗漏等措施，并建设地下水水质监测井进行监测，定期向生态环境主管部门提交地下水水质监测报告", .duty⟩
theorem rule_3d2ad24e5d8b_59 (e : Evidence) :
    review check_3d2ad24e5d8b_59 e = outcome check_3d2ad24e5d8b_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d2ad24e5d8b_59.context = .yes ∧ e.party check_3d2ad24e5d8b_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d2ad24e5d8b_59.action = .yes ∧ qualification check_3d2ad24e5d8b_59 e = .yes :=
  review_iff check_3d2ad24e5d8b_59 e
example : tests check_3d2ad24e5d8b_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十五条（节选）　县级以上人民政府负责公共卫生和应急处置管理的职能部门应当加大疫病防治、野生动物保护、公共卫生安全等方面法律法规和相关知识的宣传力度，增强公民疫病预防、应对突发公共卫生事件的意识。
同一主体整组行为的履行义务
-/
def check_577d70d66d58_15 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府负责公共卫生和应急处置管理的职能部门", "", "加大疫病防治、野生动物保护、公共卫生安全等方面法律法规和相关知识的宣传力度，增强公民疫病预防、应对突发公共卫生事件的意识", .duty⟩
theorem rule_577d70d66d58_15 (e : Evidence) :
    review check_577d70d66d58_15 e = outcome check_577d70d66d58_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_577d70d66d58_15.context = .yes ∧ e.party check_577d70d66d58_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_577d70d66d58_15.action = .yes ∧ qualification check_577d70d66d58_15 e = .yes :=
  review_iff check_577d70d66d58_15 e
example : tests check_577d70d66d58_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十四条（节选）　海洋石油开采和沿海石化、造纸、冶金、核电、航运、港口等可能发生重大海洋环境污染事故的单位，应当建立兼职应急救援队伍，配备必要的专用应急救援设备、设施和器材，定期组织演练。
同一主体整组行为的履行义务
-/
def check_14f0bb271a82_14 : Rule :=
  ⟨"本条适用范围与共同条件", "海洋石油开采和沿海石化、造纸、冶金、核电、航运、港口等可能发生重大海洋环境污染事故的单位", "", "建立兼职应急救援队伍，配备必要的专用应急救援设备、设施和器材，定期组织演练", .duty⟩
theorem rule_14f0bb271a82_14 (e : Evidence) :
    review check_14f0bb271a82_14 e = outcome check_14f0bb271a82_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_14.context = .yes ∧ e.party check_14f0bb271a82_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_14.action = .yes ∧ qualification check_14f0bb271a82_14 e = .yes :=
  review_iff check_14f0bb271a82_14 e
example : tests check_14f0bb271a82_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十三条（节选）　港口建设项目施工，建设单位应当采取相应的安全防护措施和环境保护措施；
同一主体整组行为的履行义务
-/
def check_e68db408a5d3_23 : Rule :=
  ⟨"港口建设项目施工", "建设单位", "", "采取相应的安全防护措施和环境保护措施", .duty⟩
theorem rule_e68db408a5d3_23 (e : Evidence) :
    review check_e68db408a5d3_23 e = outcome check_e68db408a5d3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e68db408a5d3_23.context = .yes ∧ e.party check_e68db408a5d3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e68db408a5d3_23.action = .yes ∧ qualification check_e68db408a5d3_23 e = .yes :=
  review_iff check_e68db408a5d3_23 e
example : tests check_e68db408a5d3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十九条（节选）　县级以上人民政府应当将电梯应急救援纳入本行政区域应急救援体系，建立电梯应急救援公共服务平台，统一协调指挥电梯应急救援工作。
同一主体整组行为的履行义务
-/
def check_aa9480b84d91_39 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将电梯应急救援纳入本行政区域应急救援体系，建立电梯应急救援公共服务平台，统一协调指挥电梯应急救援工作", .duty⟩
theorem rule_aa9480b84d91_39 (e : Evidence) :
    review check_aa9480b84d91_39 e = outcome check_aa9480b84d91_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_39.context = .yes ∧ e.party check_aa9480b84d91_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_39.action = .yes ∧ qualification check_aa9480b84d91_39 e = .yes :=
  review_iff check_aa9480b84d91_39 e
example : tests check_aa9480b84d91_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十九条（节选）　自治区人民政府人力资源社会保障行政部门应当会同数据等有关部门建立健全一卡通平台安全防护体系。
同一主体整组行为的履行义务
-/
def check_65ff37285e87_19 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府人力资源社会保障行政部门", "", "会同数据等有关部门建立健全一卡通平台安全防护体系", .duty⟩
theorem rule_65ff37285e87_19 (e : Evidence) :
    review check_65ff37285e87_19 e = outcome check_65ff37285e87_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ff37285e87_19.context = .yes ∧ e.party check_65ff37285e87_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ff37285e87_19.action = .yes ∧ qualification check_65ff37285e87_19 e = .yes :=
  review_iff check_65ff37285e87_19 e
example : tests check_65ff37285e87_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位以及其他组织和公民，应当依照有关法律、法规的规定，履行禁毒职责或者义务。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_4 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、社会团体、企业事业单位以及其他组织和公民", "", "依照有关法律、法规的规定，履行禁毒职责或者义务", .duty⟩
theorem rule_fc4f32a08667_4 (e : Evidence) :
    review check_fc4f32a08667_4 e = outcome check_fc4f32a08667_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_4.context = .yes ∧ e.party check_fc4f32a08667_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_4.action = .yes ∧ qualification check_fc4f32a08667_4 e = .yes :=
  review_iff check_fc4f32a08667_4 e
example : tests check_fc4f32a08667_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五条（节选）　县级以上人民政府应当将禁毒工作纳入国民经济和社会发展规划，纳入平安建设考核、文明创建考核评价体系，实行禁毒工作责任制。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_5 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将禁毒工作纳入国民经济和社会发展规划，纳入平安建设考核、文明创建考核评价体系，实行禁毒工作责任制", .duty⟩
theorem rule_fc4f32a08667_5 (e : Evidence) :
    review check_fc4f32a08667_5 e = outcome check_fc4f32a08667_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_5.context = .yes ∧ e.party check_fc4f32a08667_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_5.action = .yes ∧ qualification check_fc4f32a08667_5 e = .yes :=
  review_iff check_fc4f32a08667_5 e
example : tests check_fc4f32a08667_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六条（节选）　县级以上人民政府应当将禁毒经费列入本级预算，加强禁毒基础设施建设，配备禁毒装备，保障禁毒宣传教育、缉毒执法、强制隔离戒毒、社区戒毒、社区康复、戒毒治疗、队伍建设、举报奖励等禁毒工作需要。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_6 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将禁毒经费列入本级预算，加强禁毒基础设施建设，配备禁毒装备，保障禁毒宣传教育、缉毒执法、强制隔离戒毒、社区戒毒、社区康复、戒毒治疗、队伍建设、举报奖励等禁毒工作需要", .duty⟩
theorem rule_fc4f32a08667_6 (e : Evidence) :
    review check_fc4f32a08667_6 e = outcome check_fc4f32a08667_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_6.context = .yes ∧ e.party check_fc4f32a08667_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_6.action = .yes ∧ qualification check_fc4f32a08667_6 e = .yes :=
  review_iff check_fc4f32a08667_6 e
example : tests check_fc4f32a08667_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第八条（节选）　教育、财政、民政、人力资源社会保障、交通运输、文化和旅游、市场监督管理、广播电视、网信、体育等相关部门应当加强行业监管，落实禁毒工作责任。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_8 : Rule :=
  ⟨"本条适用范围与共同条件", "教育、财政、民政、人力资源社会保障、交通运输、文化和旅游、市场监督管理、广播电视、网信、体育等相关部门", "", "加强行业监管，落实禁毒工作责任", .duty⟩
theorem rule_fc4f32a08667_8 (e : Evidence) :
    review check_fc4f32a08667_8 e = outcome check_fc4f32a08667_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_8.context = .yes ∧ e.party check_fc4f32a08667_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_8.action = .yes ∧ qualification check_fc4f32a08667_8 e = .yes :=
  review_iff check_fc4f32a08667_8 e
example : tests check_fc4f32a08667_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十一条（节选）　村民委员会、居民委员会应当协助人民政府以及公安机关等部门，加强禁毒宣传教育，落实禁毒防范措施。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_11 : Rule :=
  ⟨"本条适用范围与共同条件", "村民委员会、居民委员会", "", "协助人民政府以及公安机关等部门，加强禁毒宣传教育，落实禁毒防范措施", .duty⟩
theorem rule_fc4f32a08667_11 (e : Evidence) :
    review check_fc4f32a08667_11 e = outcome check_fc4f32a08667_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_11.context = .yes ∧ e.party check_fc4f32a08667_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_11.action = .yes ∧ qualification check_fc4f32a08667_11 e = .yes :=
  review_iff check_fc4f32a08667_11 e
example : tests check_fc4f32a08667_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十五条（节选）　各级人民政府以及公安、司法行政、人力资源社会保障、卫生健康等部门应当采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_15 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府以及公安、司法行政、人力资源社会保障、卫生健康等部门", "", "采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险", .duty⟩
theorem rule_fc4f32a08667_15 (e : Evidence) :
    review check_fc4f32a08667_15 e = outcome check_fc4f32a08667_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_15.context = .yes ∧ e.party check_fc4f32a08667_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_15.action = .yes ∧ qualification check_fc4f32a08667_15 e = .yes :=
  review_iff check_fc4f32a08667_15 e
example : tests check_fc4f32a08667_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十八条（节选）　妇女联合会应当开展面向家庭、妇女、儿童的禁毒宣传教育活动，加强农村留守儿童禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_18 : Rule :=
  ⟨"本条适用范围与共同条件", "妇女联合会", "", "开展面向家庭、妇女、儿童的禁毒宣传教育活动，加强农村留守儿童禁毒宣传教育", .duty⟩
theorem rule_fc4f32a08667_18 (e : Evidence) :
    review check_fc4f32a08667_18 e = outcome check_fc4f32a08667_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_18.context = .yes ∧ e.party check_fc4f32a08667_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_18.action = .yes ∧ qualification check_fc4f32a08667_18 e = .yes :=
  review_iff check_fc4f32a08667_18 e
example : tests check_fc4f32a08667_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十一条（节选）　交通运输部门应当督促检查运输经营单位做好禁毒宣传教育工作。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_21 : Rule :=
  ⟨"本条适用范围与共同条件", "交通运输部门", "", "督促检查运输经营单位做好禁毒宣传教育工作", .duty⟩
theorem rule_fc4f32a08667_21 (e : Evidence) :
    review check_fc4f32a08667_21 e = outcome check_fc4f32a08667_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_21.context = .yes ∧ e.party check_fc4f32a08667_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_21.action = .yes ∧ qualification check_fc4f32a08667_21 e = .yes :=
  review_iff check_fc4f32a08667_21 e
example : tests check_fc4f32a08667_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十二条（节选）　人力资源社会保障部门应当结合就业服务和就业援助工作，依托公共就业服务机构和职业培训机构开展禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_22 : Rule :=
  ⟨"本条适用范围与共同条件", "人力资源社会保障部门", "", "结合就业服务和就业援助工作，依托公共就业服务机构和职业培训机构开展禁毒宣传教育", .duty⟩
theorem rule_fc4f32a08667_22 (e : Evidence) :
    review check_fc4f32a08667_22 e = outcome check_fc4f32a08667_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_22.context = .yes ∧ e.party check_fc4f32a08667_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_22.action = .yes ∧ qualification check_fc4f32a08667_22 e = .yes :=
  review_iff check_fc4f32a08667_22 e
example : tests check_fc4f32a08667_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十三条（节选）　文化和旅游、市场监督管理、公安等部门应当督促、检查、指导娱乐场所和旅店、网吧、酒吧、会所、洗浴店等其他经营服务场所的经营者、管理者开展禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_23 : Rule :=
  ⟨"本条适用范围与共同条件", "文化和旅游、市场监督管理、公安等部门", "", "督促、检查、指导娱乐场所和旅店、网吧、酒吧、会所、洗浴店等其他经营服务场所的经营者、管理者开展禁毒宣传教育", .duty⟩
theorem rule_fc4f32a08667_23 (e : Evidence) :
    review check_fc4f32a08667_23 e = outcome check_fc4f32a08667_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_23.context = .yes ∧ e.party check_fc4f32a08667_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_23.action = .yes ∧ qualification check_fc4f32a08667_23 e = .yes :=
  review_iff check_fc4f32a08667_23 e
example : tests check_fc4f32a08667_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十四条（节选）　国家机关、社会团体、企业事业单位以及其他组织，应当加强对本单位人员的禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_24 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、社会团体、企业事业单位以及其他组织", "", "加强对本单位人员的禁毒宣传教育", .duty⟩
theorem rule_fc4f32a08667_24 (e : Evidence) :
    review check_fc4f32a08667_24 e = outcome check_fc4f32a08667_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_24.context = .yes ∧ e.party check_fc4f32a08667_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_24.action = .yes ∧ qualification check_fc4f32a08667_24 e = .yes :=
  review_iff check_fc4f32a08667_24 e
example : tests check_fc4f32a08667_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十二条（节选）　娱乐场所和旅店、网吧、酒吧、会所、洗浴店等其他经营服务场所经营者、管理者应当建立巡查制度，落实禁毒防范措施；
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_32 : Rule :=
  ⟨"本条适用范围与共同条件", "娱乐场所和旅店、网吧、酒吧、会所、洗浴店等其他经营服务场所经营者、管理者", "", "建立巡查制度，落实禁毒防范措施", .duty⟩
theorem rule_fc4f32a08667_32 (e : Evidence) :
    review check_fc4f32a08667_32 e = outcome check_fc4f32a08667_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_32.context = .yes ∧ e.party check_fc4f32a08667_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_32.action = .yes ∧ qualification check_fc4f32a08667_32 e = .yes :=
  review_iff check_fc4f32a08667_32 e
example : tests check_fc4f32a08667_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十三条（节选）　公安机关应当根据吸毒检测结果对上述人员依法作出处理。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_43 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "根据吸毒检测结果对上述人员依法作出处理", .duty⟩
theorem rule_fc4f32a08667_43 (e : Evidence) :
    review check_fc4f32a08667_43 e = outcome check_fc4f32a08667_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_43.context = .yes ∧ e.party check_fc4f32a08667_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_43.action = .yes ∧ qualification check_fc4f32a08667_43 e = .yes :=
  review_iff check_fc4f32a08667_43 e
example : tests check_fc4f32a08667_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十九条（节选）　戒毒人员的家属和戒毒人员就医、就业、就学的单位，应当配合乡镇人民政府、街道办事处及其指定的基层组织开展社区戒毒工作，帮助戒毒人员戒毒。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_49 : Rule :=
  ⟨"本条适用范围与共同条件", "戒毒人员的家属和戒毒人员就医、就业、就学的单位", "", "配合乡镇人民政府、街道办事处及其指定的基层组织开展社区戒毒工作，帮助戒毒人员戒毒", .duty⟩
theorem rule_fc4f32a08667_49 (e : Evidence) :
    review check_fc4f32a08667_49 e = outcome check_fc4f32a08667_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_49.context = .yes ∧ e.party check_fc4f32a08667_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_49.action = .yes ∧ qualification check_fc4f32a08667_49 e = .yes :=
  review_iff check_fc4f32a08667_49 e
example : tests check_fc4f32a08667_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十五条（节选）　乡镇人民政府、街道办事处应当根据社区戒毒、社区康复工作需要和自治区有关规定，配备社区戒毒（康复）专职工作人员，制定社区戒毒、社区康复工作计划，落实社区戒毒、社区康复措施。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_55 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "根据社区戒毒、社区康复工作需要和自治区有关规定，配备社区戒毒（康复）专职工作人员，制定社区戒毒、社区康复工作计划，落实社区戒毒、社区康复措施", .duty⟩
theorem rule_fc4f32a08667_55 (e : Evidence) :
    review check_fc4f32a08667_55 e = outcome check_fc4f32a08667_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_55.context = .yes ∧ e.party check_fc4f32a08667_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_55.action = .yes ∧ qualification check_fc4f32a08667_55 e = .yes :=
  review_iff check_fc4f32a08667_55 e
example : tests check_fc4f32a08667_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十八条（节选）　县级以上人民政府应当根据财力状况和戒毒工作需要，加强强制隔离戒毒场所建设和维护，所需资金列入本级预算内基建投资计划统筹解决。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_58 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "根据财力状况和戒毒工作需要，加强强制隔离戒毒场所建设和维护，所需资金列入本级预算内基建投资计划统筹解决", .duty⟩
theorem rule_fc4f32a08667_58 (e : Evidence) :
    review check_fc4f32a08667_58 e = outcome check_fc4f32a08667_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_58.context = .yes ∧ e.party check_fc4f32a08667_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_58.action = .yes ∧ qualification check_fc4f32a08667_58 e = .yes :=
  review_iff check_fc4f32a08667_58 e
example : tests check_fc4f32a08667_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十二条（节选）　自治区人民政府公安机关、司法行政部门、卫生健康主管部门应当建立完善强制隔离戒毒诊断评估制度。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_62 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府公安机关、司法行政部门、卫生健康主管部门", "", "建立完善强制隔离戒毒诊断评估制度", .duty⟩
theorem rule_fc4f32a08667_62 (e : Evidence) :
    review check_fc4f32a08667_62 e = outcome check_fc4f32a08667_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_62.context = .yes ∧ e.party check_fc4f32a08667_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_62.action = .yes ∧ qualification check_fc4f32a08667_62 e = .yes :=
  review_iff check_fc4f32a08667_62 e
example : tests check_fc4f32a08667_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十三条（节选）　各级人民政府和人力资源社会保障等有关部门应当加强对戒毒人员的职业技能培训和就业指导，提供就业信息，拓宽就业渠道，鼓励和扶持戒毒人员自谋职业、自主创业，帮助其回归社会。
同一主体整组行为的履行义务
-/
def check_fc4f32a08667_63 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和人力资源社会保障等有关部门", "", "加强对戒毒人员的职业技能培训和就业指导，提供就业信息，拓宽就业渠道，鼓励和扶持戒毒人员自谋职业、自主创业，帮助其回归社会", .duty⟩
theorem rule_fc4f32a08667_63 (e : Evidence) :
    review check_fc4f32a08667_63 e = outcome check_fc4f32a08667_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_63.context = .yes ∧ e.party check_fc4f32a08667_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_63.action = .yes ∧ qualification check_fc4f32a08667_63 e = .yes :=
  review_iff check_fc4f32a08667_63 e
example : tests check_fc4f32a08667_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十六条（节选）　用人单位不得安排在执行社区戒毒、社区康复、强制隔离戒毒期间的吸毒人员从事上述活动。
同一主体整组行为的禁止行为
-/
def check_fc4f32a08667_66 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "", "安排在执行社区戒毒、社区康复、强制隔离戒毒期间的吸毒人员从事上述活动", .ban⟩
theorem rule_fc4f32a08667_66 (e : Evidence) :
    review check_fc4f32a08667_66 e = outcome check_fc4f32a08667_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_66.context = .yes ∧ e.party check_fc4f32a08667_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_66.action = .yes ∧ qualification check_fc4f32a08667_66 e = .yes :=
  review_iff check_fc4f32a08667_66 e
example : tests check_fc4f32a08667_66 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十六条（节选）　司法行政、公安部门应当加强对监狱、看守所、强制隔离戒毒场所、拘留所等监管场所内被监管人员的艾滋病防治知识教育。
同一主体整组行为的履行义务
-/
def check_6bd0c9510954_16 : Rule :=
  ⟨"本条适用范围与共同条件", "司法行政、公安部门", "", "加强对监狱、看守所、强制隔离戒毒场所、拘留所等监管场所内被监管人员的艾滋病防治知识教育", .duty⟩
theorem rule_6bd0c9510954_16 (e : Evidence) :
    review check_6bd0c9510954_16 e = outcome check_6bd0c9510954_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_16.context = .yes ∧ e.party check_6bd0c9510954_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_16.action = .yes ∧ qualification check_6bd0c9510954_16 e = .yes :=
  review_iff check_6bd0c9510954_16 e
example : tests check_6bd0c9510954_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十三条（节选）　县级以上人民政府农业农村主管部门应当加强对本区域内蚕种质量的监督管理，制定蚕种质量监督检查计划，依法对生产、经营的蚕种质量进行监督抽查，并将抽查结果予以通报或者公告。
同一主体整组行为的履行义务
-/
def check_8917d8171631_23 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村主管部门", "", "加强对本区域内蚕种质量的监督管理，制定蚕种质量监督检查计划，依法对生产、经营的蚕种质量进行监督抽查，并将抽查结果予以通报或者公告", .duty⟩
theorem rule_8917d8171631_23 (e : Evidence) :
    review check_8917d8171631_23 e = outcome check_8917d8171631_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8917d8171631_23.context = .yes ∧ e.party check_8917d8171631_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8917d8171631_23.action = .yes ∧ qualification check_8917d8171631_23 e = .yes :=
  review_iff check_8917d8171631_23 e
example : tests check_8917d8171631_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十九条（节选）　机动车安全技术检验机构应当建立机动车检验管理信息系统，并与质量技术监督管理部门、公安机关交通管理部门实现信息实时联通。
同一主体整组行为的履行义务
-/
def check_2ae4e0e4396f_19 : Rule :=
  ⟨"本条适用范围与共同条件", "机动车安全技术检验机构", "", "建立机动车检验管理信息系统，并与质量技术监督管理部门、公安机关交通管理部门实现信息实时联通", .duty⟩
theorem rule_2ae4e0e4396f_19 (e : Evidence) :
    review check_2ae4e0e4396f_19 e = outcome check_2ae4e0e4396f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_19.context = .yes ∧ e.party check_2ae4e0e4396f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_19.action = .yes ∧ qualification check_2ae4e0e4396f_19 e = .yes :=
  review_iff check_2ae4e0e4396f_19 e
example : tests check_2ae4e0e4396f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十一条（节选）　道路主管部门、道路建设养护单位以及道路经营管理单位应当根据道路等级、交通流量、安全状况和交通管理的需要，按照国家标准在道路上设置并维护交通安全设施。
同一主体整组行为的履行义务
-/
def check_2ae4e0e4396f_21 : Rule :=
  ⟨"本条适用范围与共同条件", "道路主管部门、道路建设养护单位以及道路经营管理单位", "", "根据道路等级、交通流量、安全状况和交通管理的需要，按照国家标准在道路上设置并维护交通安全设施", .duty⟩
theorem rule_2ae4e0e4396f_21 (e : Evidence) :
    review check_2ae4e0e4396f_21 e = outcome check_2ae4e0e4396f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_21.context = .yes ∧ e.party check_2ae4e0e4396f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_21.action = .yes ∧ qualification check_2ae4e0e4396f_21 e = .yes :=
  review_iff check_2ae4e0e4396f_21 e
example : tests check_2ae4e0e4396f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第七条（节选）　地震重点监视防御地区（城市）和地震危险区的县级以上人民政府应当加强震情跟踪、流动监测和群测群防工作，加强工程性和非工程性防御措施，加强地震应急演练，做好地震应急救援准备。
同一主体整组行为的履行义务
-/
def check_1bc0869c33b6_7 : Rule :=
  ⟨"本条适用范围与共同条件", "地震重点监视防御地区（城市）和地震危险区的县级以上人民政府", "", "加强震情跟踪、流动监测和群测群防工作，加强工程性和非工程性防御措施，加强地震应急演练，做好地震应急救援准备", .duty⟩
theorem rule_1bc0869c33b6_7 (e : Evidence) :
    review check_1bc0869c33b6_7 e = outcome check_1bc0869c33b6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_7.context = .yes ∧ e.party check_1bc0869c33b6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_7.action = .yes ∧ qualification check_1bc0869c33b6_7 e = .yes :=
  review_iff check_1bc0869c33b6_7 e
example : tests check_1bc0869c33b6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十一条（节选）　县级以上人民政府应当建立地震应急物资储备调用制度，健全储备、调拨、配送、征用和监督管理体制与紧急调用机制，保障地震应急救援装备和应急物资供应。
同一主体整组行为的履行义务
-/
def check_1bc0869c33b6_41 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立地震应急物资储备调用制度，健全储备、调拨、配送、征用和监督管理体制与紧急调用机制，保障地震应急救援装备和应急物资供应", .duty⟩
theorem rule_1bc0869c33b6_41 (e : Evidence) :
    review check_1bc0869c33b6_41 e = outcome check_1bc0869c33b6_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_41.context = .yes ∧ e.party check_1bc0869c33b6_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_41.action = .yes ∧ qualification check_1bc0869c33b6_41 e = .yes :=
  review_iff check_1bc0869c33b6_41 e
example : tests check_1bc0869c33b6_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五十条（节选）　县级以上人民政府地震、财政、民政等有关部门和审计机关应当加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理。
同一主体整组行为的履行义务
-/
def check_1bc0869c33b6_50 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府地震、财政、民政等有关部门和审计机关", "", "加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理", .duty⟩
theorem rule_1bc0869c33b6_50 (e : Evidence) :
    review check_1bc0869c33b6_50 e = outcome check_1bc0869c33b6_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_50.context = .yes ∧ e.party check_1bc0869c33b6_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_50.action = .yes ∧ qualification check_1bc0869c33b6_50 e = .yes :=
  review_iff check_1bc0869c33b6_50 e
example : tests check_1bc0869c33b6_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第八条（节选）　县级以上人民政府应当建立信息共享机制，健全社会治理网格化管理信息平台，收集、汇总和分析本行政区域内未成年人信息，对留守未成年人、闲散未成年人、流浪乞讨未成年人、服刑或者强制隔离戒毒人员的未成年子女、有不良行为或者严重不良行为的未成年人等特殊未成年群体给予生活、就学、就业重点关注。
同一主体整组行为的履行义务
-/
def check_7fb4ee274020_8 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立信息共享机制，健全社会治理网格化管理信息平台，收集、汇总和分析本行政区域内未成年人信息，对留守未成年人、闲散未成年人、流浪乞讨未成年人、服刑或者强制隔离戒毒人员的未成年子女、有不良行为或者严重不良行为的未成年人等特殊未成年群体给予生活、就学、就业重点关注", .duty⟩
theorem rule_7fb4ee274020_8 (e : Evidence) :
    review check_7fb4ee274020_8 e = outcome check_7fb4ee274020_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_8.context = .yes ∧ e.party check_7fb4ee274020_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_8.action = .yes ∧ qualification check_7fb4ee274020_8 e = .yes :=
  review_iff check_7fb4ee274020_8 e
example : tests check_7fb4ee274020_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
