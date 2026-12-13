import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第十五条（节选）　中医医疗机构应当主要提供中医药服务，
首项明确行为的履行义务
-/
def check_c552c996af78_15 : Rule :=
  ⟨"本条适用范围与共同条件", "中医医疗机构", "", "主要提供中医药服务", .duty⟩
theorem rule_c552c996af78_15 (e : Evidence) :
    review check_c552c996af78_15 e = outcome check_c552c996af78_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c552c996af78_15.context = .yes ∧ e.party check_c552c996af78_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c552c996af78_15.action = .yes ∧ qualification check_c552c996af78_15 e = .yes :=
  review_iff check_c552c996af78_15 e
example : tests check_c552c996af78_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十九条（节选）　公安交通部门应当在通过学校门前的公路、街道旁设立标志，
首项明确行为的履行义务
-/
def check_4ad3348aae31_19 : Rule :=
  ⟨"本条适用范围与共同条件", "公安交通部门", "", "在通过学校门前的公路、街道旁设立标志", .duty⟩
theorem rule_4ad3348aae31_19 (e : Evidence) :
    review check_4ad3348aae31_19 e = outcome check_4ad3348aae31_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ad3348aae31_19.context = .yes ∧ e.party check_4ad3348aae31_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ad3348aae31_19.action = .yes ∧ qualification check_4ad3348aae31_19 e = .yes :=
  review_iff check_4ad3348aae31_19 e
example : tests check_4ad3348aae31_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第十七条（节选）　公共人力资源服务机构不得拒收符合存放政策的流动人员人事档案，
首项明确行为的禁止行为
-/
def check_0d5e7ec4a0ea_17 : Rule :=
  ⟨"本条适用范围与共同条件", "公共人力资源服务机构", "", "拒收符合存放政策的流动人员人事档案", .ban⟩
theorem rule_0d5e7ec4a0ea_17 (e : Evidence) :
    review check_0d5e7ec4a0ea_17 e = outcome check_0d5e7ec4a0ea_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d5e7ec4a0ea_17.context = .yes ∧ e.party check_0d5e7ec4a0ea_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d5e7ec4a0ea_17.action = .yes ∧ qualification check_0d5e7ec4a0ea_17 e = .yes :=
  review_iff check_0d5e7ec4a0ea_17 e
example : tests check_0d5e7ec4a0ea_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第二十九条（节选）　保健用品的保健功效不确、人体有严重不良反应或者其他原因危害人体健康的，原发证机关应当撤销生产批准证书，
首项明确行为的履行义务
-/
def check_96f5d98f296a_29 : Rule :=
  ⟨"保健用品的保健功效不确、人体有严重不良反应或者其他原因危害人体健康的", "原发证机关", "", "撤销生产批准证书", .duty⟩
theorem rule_96f5d98f296a_29 (e : Evidence) :
    review check_96f5d98f296a_29 e = outcome check_96f5d98f296a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_96f5d98f296a_29.context = .yes ∧ e.party check_96f5d98f296a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96f5d98f296a_29.action = .yes ∧ qualification check_96f5d98f296a_29 e = .yes :=
  review_iff check_96f5d98f296a_29 e
example : tests check_96f5d98f296a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第二十一条（节选）　任何组织和个人不得利用全民健身活动，
首项明确行为的禁止行为
-/
def check_754ec10b081f_21 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "利用全民健身活动", .ban⟩
theorem rule_754ec10b081f_21 (e : Evidence) :
    review check_754ec10b081f_21 e = outcome check_754ec10b081f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_754ec10b081f_21.context = .yes ∧ e.party check_754ec10b081f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_754ec10b081f_21.action = .yes ∧ qualification check_754ec10b081f_21 e = .yes :=
  review_iff check_754ec10b081f_21 e
example : tests check_754ec10b081f_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十七条（节选）　公路突发事件的应急管理应当纳入县级以上人民政府突发事件应急管理体系，
首项明确行为的履行义务
-/
def check_d932bb9df816_47 : Rule :=
  ⟨"本条适用范围与共同条件", "公路突发事件的应急管理", "", "纳入县级以上人民政府突发事件应急管理体系", .duty⟩
theorem rule_d932bb9df816_47 (e : Evidence) :
    review check_d932bb9df816_47 e = outcome check_d932bb9df816_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d932bb9df816_47.context = .yes ∧ e.party check_d932bb9df816_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d932bb9df816_47.action = .yes ∧ qualification check_d932bb9df816_47 e = .yes :=
  review_iff check_d932bb9df816_47 e
example : tests check_d932bb9df816_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第三十条（节选）　劳动保障行政部门依法实施劳动监察调查取证时，有关单位和人员应当给予协助，
首项明确行为的履行义务
-/
def check_f5b1dab6d0c9_30 : Rule :=
  ⟨"劳动保障行政部门依法实施劳动监察调查取证时", "有关单位和人员", "", "给予协助", .duty⟩
theorem rule_f5b1dab6d0c9_30 (e : Evidence) :
    review check_f5b1dab6d0c9_30 e = outcome check_f5b1dab6d0c9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5b1dab6d0c9_30.context = .yes ∧ e.party check_f5b1dab6d0c9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5b1dab6d0c9_30.action = .yes ∧ qualification check_f5b1dab6d0c9_30 e = .yes :=
  review_iff check_f5b1dab6d0c9_30 e
example : tests check_f5b1dab6d0c9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第十一条（节选）　哲学社会科学工作主管部门应当组织实施哲学社会科学创新工程，
首项明确行为的履行义务
-/
def check_e73d1826ba70_11 : Rule :=
  ⟨"本条适用范围与共同条件", "哲学社会科学工作主管部门", "", "组织实施哲学社会科学创新工程", .duty⟩
theorem rule_e73d1826ba70_11 (e : Evidence) :
    review check_e73d1826ba70_11 e = outcome check_e73d1826ba70_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e73d1826ba70_11.context = .yes ∧ e.party check_e73d1826ba70_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e73d1826ba70_11.action = .yes ∧ qualification check_e73d1826ba70_11 e = .yes :=
  review_iff check_e73d1826ba70_11 e
example : tests check_e73d1826ba70_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第三十一条（节选）　县级以上人民政府及其水利、生态环境、住房城乡建设、林业等有关主管部门应当组织有关单位按照以自然修复为主，
首项明确行为的履行义务
-/
def check_5cbe3c1717c0_31 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其水利、生态环境、住房城乡建设、林业等有关主管部门", "", "组织有关单位按照以自然修复为主", .duty⟩
theorem rule_5cbe3c1717c0_31 (e : Evidence) :
    review check_5cbe3c1717c0_31 e = outcome check_5cbe3c1717c0_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5cbe3c1717c0_31.context = .yes ∧ e.party check_5cbe3c1717c0_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5cbe3c1717c0_31.action = .yes ∧ qualification check_5cbe3c1717c0_31 e = .yes :=
  review_iff check_5cbe3c1717c0_31 e
example : tests check_5cbe3c1717c0_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第二十三条（节选）　道路上设置的井盖、雨箅应当保持完好，
首项明确行为的履行义务
-/
def check_2e08932e9c88_23 : Rule :=
  ⟨"道路上设置的井盖、雨箅", "本分句依上下文确定的适用主体", "", "保持完好", .duty⟩
theorem rule_2e08932e9c88_23 (e : Evidence) :
    review check_2e08932e9c88_23 e = outcome check_2e08932e9c88_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e08932e9c88_23.context = .yes ∧ e.party check_2e08932e9c88_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e08932e9c88_23.action = .yes ∧ qualification check_2e08932e9c88_23 e = .yes :=
  review_iff check_2e08932e9c88_23 e
example : tests check_2e08932e9c88_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第六条（节选）　城镇绿化应当加强科学研究，
首项明确行为的履行义务
-/
def check_71781dd3b785_6 : Rule :=
  ⟨"城镇绿化", "本分句依上下文确定的适用主体", "", "加强科学研究", .duty⟩
theorem rule_71781dd3b785_6 (e : Evidence) :
    review check_71781dd3b785_6 e = outcome check_71781dd3b785_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_71781dd3b785_6.context = .yes ∧ e.party check_71781dd3b785_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71781dd3b785_6.action = .yes ∧ qualification check_71781dd3b785_6 e = .yes :=
  review_iff check_71781dd3b785_6 e
example : tests check_71781dd3b785_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第十七条（节选）　道路运输动物的车辆进入或者途经本省行政区域的，应当经由省人民政府确定并公布的指定通道通行，
首项明确行为的履行义务
-/
def check_ea4629deffd2_17 : Rule :=
  ⟨"道路运输动物的车辆进入或者途经本省行政区域的，", "本分句依上下文确定的适用主体", "", "经由省人民政府确定并公布的指定通道通行", .duty⟩
theorem rule_ea4629deffd2_17 (e : Evidence) :
    review check_ea4629deffd2_17 e = outcome check_ea4629deffd2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea4629deffd2_17.context = .yes ∧ e.party check_ea4629deffd2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea4629deffd2_17.action = .yes ∧ qualification check_ea4629deffd2_17 e = .yes :=
  review_iff check_ea4629deffd2_17 e
example : tests check_ea4629deffd2_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十条（节选）　动物屠宰后，屠宰企业应当按照畜禽标识相关管理规定卸去佩戴的标识，
首项明确行为的履行义务
-/
def check_ea4629deffd2_30 : Rule :=
  ⟨"动物屠宰后", "屠宰企业", "", "按照畜禽标识相关管理规定卸去佩戴的标识", .duty⟩
theorem rule_ea4629deffd2_30 (e : Evidence) :
    review check_ea4629deffd2_30 e = outcome check_ea4629deffd2_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea4629deffd2_30.context = .yes ∧ e.party check_ea4629deffd2_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea4629deffd2_30.action = .yes ∧ qualification check_ea4629deffd2_30 e = .yes :=
  review_iff check_ea4629deffd2_30 e
example : tests check_ea4629deffd2_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当利用社会治安综合治理工作平台，
首项明确行为的履行义务
-/
def check_9820746e7b81_17 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "利用社会治安综合治理工作平台", .duty⟩
theorem rule_9820746e7b81_17 (e : Evidence) :
    review check_9820746e7b81_17 e = outcome check_9820746e7b81_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9820746e7b81_17.context = .yes ∧ e.party check_9820746e7b81_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9820746e7b81_17.action = .yes ∧ qualification check_9820746e7b81_17 e = .yes :=
  review_iff check_9820746e7b81_17 e
example : tests check_9820746e7b81_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十九条（节选）　工会发现企业违章指挥、强令冒险作业或者在生产过程中发现明显重大事故隐患和职业危害，有权提出解决的建议，
首项明确行为的行使权利
-/
def check_1e5dcf0eaa52_29 : Rule :=
  ⟨"工会发现企业违章指挥、强令冒险作业或者在生产过程中发现明显重大事故隐患和职业危害，", "本分句依上下文确定的适用主体", "", "提出解决的建议", .right⟩
theorem rule_1e5dcf0eaa52_29 (e : Evidence) :
    review check_1e5dcf0eaa52_29 e = outcome check_1e5dcf0eaa52_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e5dcf0eaa52_29.context = .yes ∧ e.party check_1e5dcf0eaa52_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e5dcf0eaa52_29.action = .yes ∧ qualification check_1e5dcf0eaa52_29 e = .yes :=
  review_iff check_1e5dcf0eaa52_29 e
example : tests check_1e5dcf0eaa52_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第二十七条（节选）　县级以上人民政府及有关部门应当建立健全科研机构与民营经济组织对接机制，
首项明确行为的履行义务
-/
def check_5824505e4a11_27 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及有关部门", "", "建立健全科研机构与民营经济组织对接机制", .duty⟩
theorem rule_5824505e4a11_27 (e : Evidence) :
    review check_5824505e4a11_27 e = outcome check_5824505e4a11_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5824505e4a11_27.context = .yes ∧ e.party check_5824505e4a11_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5824505e4a11_27.action = .yes ∧ qualification check_5824505e4a11_27 e = .yes :=
  review_iff check_5824505e4a11_27 e
example : tests check_5824505e4a11_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第十九条（节选）　县级以上人民政府应当组织公安、农业农村、林业等部门定期开展巡查、监测，
首项明确行为的履行义务
-/
def check_22c99d627fbe_19 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "组织公安、农业农村、林业等部门定期开展巡查、监测", .duty⟩
theorem rule_22c99d627fbe_19 (e : Evidence) :
    review check_22c99d627fbe_19 e = outcome check_22c99d627fbe_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_19.context = .yes ∧ e.party check_22c99d627fbe_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_19.action = .yes ∧ qualification check_22c99d627fbe_19 e = .yes :=
  review_iff check_22c99d627fbe_19 e
example : tests check_22c99d627fbe_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十五条（节选）　网信、公安、通信管理等部门应当建立协作机制，
首项明确行为的履行义务
-/
def check_22c99d627fbe_25 : Rule :=
  ⟨"本条适用范围与共同条件", "网信、公安、通信管理等部门", "", "建立协作机制", .duty⟩
theorem rule_22c99d627fbe_25 (e : Evidence) :
    review check_22c99d627fbe_25 e = outcome check_22c99d627fbe_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_25.context = .yes ∧ e.party check_22c99d627fbe_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_25.action = .yes ∧ qualification check_22c99d627fbe_25 e = .yes :=
  review_iff check_22c99d627fbe_25 e
example : tests check_22c99d627fbe_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四十条（节选）　社区戒毒、社区康复人员应当履行社区戒毒、社区康复协议，
首项明确行为的履行义务
-/
def check_22c99d627fbe_40 : Rule :=
  ⟨"本条适用范围与共同条件", "社区戒毒、社区康复人员", "", "履行社区戒毒、社区康复协议", .duty⟩
theorem rule_22c99d627fbe_40 (e : Evidence) :
    review check_22c99d627fbe_40 e = outcome check_22c99d627fbe_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_40.context = .yes ∧ e.party check_22c99d627fbe_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_40.action = .yes ∧ qualification check_22c99d627fbe_40 e = .yes :=
  review_iff check_22c99d627fbe_40 e
example : tests check_22c99d627fbe_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四十五条（节选）　对被解除强制隔离戒毒的人员，强制隔离戒毒决定机关应当根据其强制隔离戒毒期间的生理脱毒、身心健康、行为表现、社会环境与适应能力等诊断评估结果，
首项明确行为的履行义务
-/
def check_22c99d627fbe_45 : Rule :=
  ⟨"对被解除强制隔离戒毒的人员", "强制隔离戒毒决定机关", "", "根据其强制隔离戒毒期间的生理脱毒、身心健康、行为表现、社会环境与适应能力等诊断评估结果", .duty⟩
theorem rule_22c99d627fbe_45 (e : Evidence) :
    review check_22c99d627fbe_45 e = outcome check_22c99d627fbe_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_45.context = .yes ∧ e.party check_22c99d627fbe_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_45.action = .yes ∧ qualification check_22c99d627fbe_45 e = .yes :=
  review_iff check_22c99d627fbe_45 e
example : tests check_22c99d627fbe_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十九条（节选）　县级以上红十字会接收、使用捐赠财产开展应急救援、应急救护、人道救助等人道主义工作所产生的实际成本，可以从捐赠资金中据实列支并向社会公开，
首项明确行为的选择办理
-/
def check_16098ed68b90_39 : Rule :=
  ⟨"县级以上红十字会接收、使用捐赠财产开展应急救援、应急救护、人道救助等人道主义工作所产生的实际成本，", "本分句依上下文确定的适用主体", "", "从捐赠资金中据实列支并向社会公开", .choice⟩
theorem rule_16098ed68b90_39 (e : Evidence) :
    review check_16098ed68b90_39 e = outcome check_16098ed68b90_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_16098ed68b90_39.context = .yes ∧ e.party check_16098ed68b90_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16098ed68b90_39.action = .yes ∧ qualification check_16098ed68b90_39 e = .yes :=
  review_iff check_16098ed68b90_39 e
example : tests check_16098ed68b90_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十二条（节选）　统计调查人员进行统计调查时，应当向统计调查对象出示《统计调查员证》或者《临时统计调查员证》，
首项明确行为的履行义务
-/
def check_6130e969ab9d_12 : Rule :=
  ⟨"统计调查人员进行统计调查时，", "本分句依上下文确定的适用主体", "", "向统计调查对象出示《统计调查员证》或者《临时统计调查员证》", .duty⟩
theorem rule_6130e969ab9d_12 (e : Evidence) :
    review check_6130e969ab9d_12 e = outcome check_6130e969ab9d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6130e969ab9d_12.context = .yes ∧ e.party check_6130e969ab9d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6130e969ab9d_12.action = .yes ∧ qualification check_6130e969ab9d_12 e = .yes :=
  review_iff check_6130e969ab9d_12 e
example : tests check_6130e969ab9d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第二十四条（节选）　对首次引进的草种，应当进行隔离试种和风险评估，
首项明确行为的履行义务
-/
def check_f7d01ea47b07_24 : Rule :=
  ⟨"对首次引进的草种，", "本分句依上下文确定的适用主体", "", "进行隔离试种和风险评估", .duty⟩
theorem rule_f7d01ea47b07_24 (e : Evidence) :
    review check_f7d01ea47b07_24 e = outcome check_f7d01ea47b07_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7d01ea47b07_24.context = .yes ∧ e.party check_f7d01ea47b07_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7d01ea47b07_24.action = .yes ∧ qualification check_f7d01ea47b07_24 e = .yes :=
  review_iff check_f7d01ea47b07_24 e
example : tests check_f7d01ea47b07_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第十七条（节选）　公安机关应当会同教育、司法行政、卫生健康、财政等部门建立学校、社区和家庭禁毒教育衔接机制，
首项明确行为的履行义务
-/
def check_77f92a76a749_17 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "会同教育、司法行政、卫生健康、财政等部门建立学校、社区和家庭禁毒教育衔接机制", .duty⟩
theorem rule_77f92a76a749_17 (e : Evidence) :
    review check_77f92a76a749_17 e = outcome check_77f92a76a749_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_77f92a76a749_17.context = .yes ∧ e.party check_77f92a76a749_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77f92a76a749_17.action = .yes ∧ qualification check_77f92a76a749_17 e = .yes :=
  review_iff check_77f92a76a749_17 e
example : tests check_77f92a76a749_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第二十条（节选）　工会劳动法律监督委员会、工会劳动法律监督员对用人单位违反劳动法律法规，侵犯职工合法权益的行为进行调查时，应当充分听取用人单位和职工的意见，
首项明确行为的履行义务
-/
def check_30978083a6d0_20 : Rule :=
  ⟨"工会劳动法律监督委员会、工会劳动法律监督员对用人单位违反劳动法律法规，侵犯职工合法权益的行为进行调查时，", "本分句依上下文确定的适用主体", "", "充分听取用人单位和职工的意见", .duty⟩
theorem rule_30978083a6d0_20 (e : Evidence) :
    review check_30978083a6d0_20 e = outcome check_30978083a6d0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_30978083a6d0_20.context = .yes ∧ e.party check_30978083a6d0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30978083a6d0_20.action = .yes ∧ qualification check_30978083a6d0_20 e = .yes :=
  review_iff check_30978083a6d0_20 e
example : tests check_30978083a6d0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第三十七条（节选）　施工单位应当加强施工现场管理，
首项明确行为的履行义务
-/
def check_942a65b11222_37 : Rule :=
  ⟨"本条适用范围与共同条件", "施工单位", "", "加强施工现场管理", .duty⟩
theorem rule_942a65b11222_37 (e : Evidence) :
    review check_942a65b11222_37 e = outcome check_942a65b11222_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_942a65b11222_37.context = .yes ∧ e.party check_942a65b11222_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_942a65b11222_37.action = .yes ∧ qualification check_942a65b11222_37 e = .yes :=
  review_iff check_942a65b11222_37 e
example : tests check_942a65b11222_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第四十条（节选）　律师在执业活动中应当遵守律师执业行为规范，
首项明确行为的履行义务
-/
def check_90dd1051502b_40 : Rule :=
  ⟨"律师在执业活动中", "本分句依上下文确定的适用主体", "", "遵守律师执业行为规范", .duty⟩
theorem rule_90dd1051502b_40 (e : Evidence) :
    review check_90dd1051502b_40 e = outcome check_90dd1051502b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd1051502b_40.context = .yes ∧ e.party check_90dd1051502b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd1051502b_40.action = .yes ∧ qualification check_90dd1051502b_40 e = .yes :=
  review_iff check_90dd1051502b_40 e
example : tests check_90dd1051502b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第四十条（节选）　县级以上人民政府应当支持开发利用太阳能、风能、地热能、生物质能等新型能源，
首项明确行为的履行义务
-/
def check_3d8e0b707c23_40 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "支持开发利用太阳能、风能、地热能、生物质能等新型能源", .duty⟩
theorem rule_3d8e0b707c23_40 (e : Evidence) :
    review check_3d8e0b707c23_40 e = outcome check_3d8e0b707c23_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d8e0b707c23_40.context = .yes ∧ e.party check_3d8e0b707c23_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d8e0b707c23_40.action = .yes ∧ qualification check_3d8e0b707c23_40 e = .yes :=
  review_iff check_3d8e0b707c23_40 e
example : tests check_3d8e0b707c23_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第十五条（节选）　射线装置的调试单位应当检查调试场所的环境条件和安全措施，
首项明确行为的履行义务
-/
def check_66410aa3f088_15 : Rule :=
  ⟨"本条适用范围与共同条件", "射线装置的调试单位", "", "检查调试场所的环境条件和安全措施", .duty⟩
theorem rule_66410aa3f088_15 (e : Evidence) :
    review check_66410aa3f088_15 e = outcome check_66410aa3f088_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_66410aa3f088_15.context = .yes ∧ e.party check_66410aa3f088_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66410aa3f088_15.action = .yes ∧ qualification check_66410aa3f088_15 e = .yes :=
  review_iff check_66410aa3f088_15 e
example : tests check_66410aa3f088_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十四条（节选）　跨省（自治区、直辖市）调运林业植物及其产品的，调入单位或者个人应当事先征得调入地省级林检机构或者其委托单位的同意，
首项明确行为的履行义务
-/
def check_c71534bd0c83_24 : Rule :=
  ⟨"跨省（自治区、直辖市）调运林业植物及其产品的", "调入单位或者个人", "事先", "征得调入地省级林检机构或者其委托单位的同意", .duty⟩
theorem rule_c71534bd0c83_24 (e : Evidence) :
    review check_c71534bd0c83_24 e = outcome check_c71534bd0c83_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_24.context = .yes ∧ e.party check_c71534bd0c83_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_24.action = .yes ∧ qualification check_c71534bd0c83_24 e = .yes :=
  review_iff check_c71534bd0c83_24 e
example : tests check_c71534bd0c83_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十三条（节选）　县级以上林业行政主管部门应当与海关及其派驻机构、示范区、开发区、新区和港务区等的相关管理部门建立信息共享机制，
首项明确行为的履行义务
-/
def check_c71534bd0c83_33 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上林业行政主管部门", "", "与海关及其派驻机构、示范区、开发区、新区和港务区等的相关管理部门建立信息共享机制", .duty⟩
theorem rule_c71534bd0c83_33 (e : Evidence) :
    review check_c71534bd0c83_33 e = outcome check_c71534bd0c83_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_33.context = .yes ∧ e.party check_c71534bd0c83_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_33.action = .yes ∧ qualification check_c71534bd0c83_33 e = .yes :=
  review_iff check_c71534bd0c83_33 e
example : tests check_c71534bd0c83_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十七条（节选）　疫区所在地县级以上人民政府应当采取封锁、消灭等措施，
首项明确行为的履行义务
-/
def check_c71534bd0c83_37 : Rule :=
  ⟨"本条适用范围与共同条件", "疫区所在地县级以上人民政府", "", "采取封锁、消灭等措施", .duty⟩
theorem rule_c71534bd0c83_37 (e : Evidence) :
    review check_c71534bd0c83_37 e = outcome check_c71534bd0c83_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_37.context = .yes ∧ e.party check_c71534bd0c83_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_37.action = .yes ∧ qualification check_c71534bd0c83_37 e = .yes :=
  review_iff check_c71534bd0c83_37 e
example : tests check_c71534bd0c83_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三十九条（节选）　消防救援部门可以按照相关规定通过现代信息技术开展消防监督检查，
首项明确行为的选择办理
-/
def check_a983eb2c3aed_39 : Rule :=
  ⟨"本条适用范围与共同条件", "消防救援部门", "", "按照相关规定通过现代信息技术开展消防监督检查", .choice⟩
theorem rule_a983eb2c3aed_39 (e : Evidence) :
    review check_a983eb2c3aed_39 e = outcome check_a983eb2c3aed_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_39.context = .yes ∧ e.party check_a983eb2c3aed_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_39.action = .yes ∧ qualification check_a983eb2c3aed_39 e = .yes :=
  review_iff check_a983eb2c3aed_39 e
example : tests check_a983eb2c3aed_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第十九条（节选）　经批准的规划应当严格执行，
首项明确行为的履行义务
-/
def check_872bf1468634_19 : Rule :=
  ⟨"本条适用范围与共同条件", "经批准的规划", "", "严格执行", .duty⟩
theorem rule_872bf1468634_19 (e : Evidence) :
    review check_872bf1468634_19 e = outcome check_872bf1468634_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_872bf1468634_19.context = .yes ∧ e.party check_872bf1468634_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872bf1468634_19.action = .yes ∧ qualification check_872bf1468634_19 e = .yes :=
  review_iff check_872bf1468634_19 e
example : tests check_872bf1468634_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十四条（节选）　渭河生态区一级管控区应当以植被绿化和生态保护修复治理为主，
首项明确行为的履行义务
-/
def check_872bf1468634_74 : Rule :=
  ⟨"渭河生态区一级管控区", "本分句依上下文确定的适用主体", "", "以植被绿化和生态保护修复治理为主", .duty⟩
theorem rule_872bf1468634_74 (e : Evidence) :
    review check_872bf1468634_74 e = outcome check_872bf1468634_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_872bf1468634_74.context = .yes ∧ e.party check_872bf1468634_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872bf1468634_74.action = .yes ∧ qualification check_872bf1468634_74 e = .yes :=
  review_iff check_872bf1468634_74 e
example : tests check_872bf1468634_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第四十八条（节选）　县级以上人民政府应当将科学技术基础设施建设纳入年度基本建设投资计划，
首项明确行为的履行义务
-/
def check_44af9bd304ee_48 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将科学技术基础设施建设纳入年度基本建设投资计划", .duty⟩
theorem rule_44af9bd304ee_48 (e : Evidence) :
    review check_44af9bd304ee_48 e = outcome check_44af9bd304ee_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_44af9bd304ee_48.context = .yes ∧ e.party check_44af9bd304ee_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44af9bd304ee_48.action = .yes ∧ qualification check_44af9bd304ee_48 e = .yes :=
  review_iff check_44af9bd304ee_48 e
example : tests check_44af9bd304ee_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十七条（节选）　邮筒（箱）、邮亭、邮政报刊亭等邮政设施应当保持整洁、美观，
首项明确行为的履行义务
-/
def check_1dd78c77459d_17 : Rule :=
  ⟨"本条适用范围与共同条件", "邮筒（箱）、邮亭、邮政报刊亭等邮政设施", "", "保持整洁、美观", .duty⟩
theorem rule_1dd78c77459d_17 (e : Evidence) :
    review check_1dd78c77459d_17 e = outcome check_1dd78c77459d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dd78c77459d_17.context = .yes ∧ e.party check_1dd78c77459d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dd78c77459d_17.action = .yes ∧ qualification check_1dd78c77459d_17 e = .yes :=
  review_iff check_1dd78c77459d_17 e
example : tests check_1dd78c77459d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第三十八条（节选）　在饮用水水源保护区的危险路段，县级以上公安机关应当采取设置警示标志，
首项明确行为的履行义务
-/
def check_0d6822fc71dd_38 : Rule :=
  ⟨"在饮用水水源保护区的危险路段", "县级以上公安机关", "", "采取设置警示标志", .duty⟩
theorem rule_0d6822fc71dd_38 (e : Evidence) :
    review check_0d6822fc71dd_38 e = outcome check_0d6822fc71dd_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d6822fc71dd_38.context = .yes ∧ e.party check_0d6822fc71dd_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d6822fc71dd_38.action = .yes ∧ qualification check_0d6822fc71dd_38 e = .yes :=
  review_iff check_0d6822fc71dd_38 e
example : tests check_0d6822fc71dd_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
