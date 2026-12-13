import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二十九条（节选）　企业工会有权参与劳动安全卫生与环境、职业病危害等事故以及严重危害职工人身安全和心理健康问题的调查，提出处理建议，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5e0560f81e7_29 : Rule :=
  ⟨"企业工会", "本分句依上下文确定的适用主体", "", "参与劳动安全卫生与环境、职业病危害等事故以及严重危害职工人身安全和心理健康问题的调查，提出处理建议", .right⟩
theorem rule_a5e0560f81e7_29 (e : Evidence) :
    review check_a5e0560f81e7_29 e = outcome check_a5e0560f81e7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5e0560f81e7_29.context = .yes ∧ e.party check_a5e0560f81e7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5e0560f81e7_29.action = .yes ∧ qualification check_a5e0560f81e7_29 e = .yes :=
  review_iff check_a5e0560f81e7_29 e
example : tests check_a5e0560f81e7_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十条（节选）　企业制定的规章制度中有违反法律法规内容的规定，工会应当向企业提出，必要时提请当地人民政府依法处理。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5e0560f81e7_30 : Rule :=
  ⟨"企业制定的规章制度中有违反法律法规内容的规定，工会", "本分句依上下文确定的适用主体", "", "向企业提出，必要时提请当地人民政府依法处理", .duty⟩
theorem rule_a5e0560f81e7_30 (e : Evidence) :
    review check_a5e0560f81e7_30 e = outcome check_a5e0560f81e7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5e0560f81e7_30.context = .yes ∧ e.party check_a5e0560f81e7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5e0560f81e7_30.action = .yes ∧ qualification check_a5e0560f81e7_30 e = .yes :=
  review_iff check_a5e0560f81e7_30 e
example : tests check_a5e0560f81e7_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十二条（节选）　村道建设项目的设计可以由县级以上人民政府交通主管部门组织有相关工程设计经验的技术人员承担，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d1ff492bedb4_12 : Rule :=
  ⟨"村道建设项目的设计", "本分句依上下文确定的适用主体", "", "由县级以上人民政府交通主管部门组织有相关工程设计经验的技术人员承担", .choice⟩
theorem rule_d1ff492bedb4_12 (e : Evidence) :
    review check_d1ff492bedb4_12 e = outcome check_d1ff492bedb4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1ff492bedb4_12.context = .yes ∧ e.party check_d1ff492bedb4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1ff492bedb4_12.action = .yes ∧ qualification check_d1ff492bedb4_12 e = .yes :=
  review_iff check_d1ff492bedb4_12 e
example : tests check_d1ff492bedb4_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第二十二条（节选）　承包方对承包的土地享有占有、使用、收益和依法流转的权利，有权自主组织生产经营和处置产品。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f82e110aae9_22 : Rule :=
  ⟨"承包方对承包的土地享有占有、使用、收益和依法流转的权利，", "本分句依上下文确定的适用主体", "", "自主组织生产经营和处置产品", .right⟩
theorem rule_5f82e110aae9_22 (e : Evidence) :
    review check_5f82e110aae9_22 e = outcome check_5f82e110aae9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f82e110aae9_22.context = .yes ∧ e.party check_5f82e110aae9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f82e110aae9_22.action = .yes ∧ qualification check_5f82e110aae9_22 e = .yes :=
  review_iff check_5f82e110aae9_22 e
example : tests check_5f82e110aae9_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第五条（节选）　驻在乡、民族乡、镇的不属于县级以下政府领导的机关、团体和企业事业单位的选民，可以只参加县级人民代表大会代表的选举，不参加乡级人民代表大会代表的选举。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1baae04b3e56_5 : Rule :=
  ⟨"驻在乡、民族乡、镇的不属于县级以下政府领导的机关、团体和企业事业单位的选民，", "本分句依上下文确定的适用主体", "", "只参加县级人民代表大会代表的选举，不参加乡级人民代表大会代表的选举", .choice⟩
theorem rule_1baae04b3e56_5 (e : Evidence) :
    review check_1baae04b3e56_5 e = outcome check_1baae04b3e56_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1baae04b3e56_5.context = .yes ∧ e.party check_1baae04b3e56_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1baae04b3e56_5.action = .yes ∧ qualification check_1baae04b3e56_5 e = .yes :=
  review_iff check_1baae04b3e56_5 e
example : tests check_1baae04b3e56_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第十七条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1baae04b3e56_17 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_1baae04b3e56_17 (e : Evidence) :
    review check_1baae04b3e56_17 e = outcome check_1baae04b3e56_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1baae04b3e56_17.context = .yes ∧ e.party check_1baae04b3e56_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1baae04b3e56_17.action = .yes ∧ qualification check_1baae04b3e56_17 e = .yes :=
  review_iff check_1baae04b3e56_17 e
example : tests check_1baae04b3e56_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四十条（节选）　选民对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1baae04b3e56_40 : Rule :=
  ⟨"选民对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_1baae04b3e56_40 (e : Evidence) :
    review check_1baae04b3e56_40 e = outcome check_1baae04b3e56_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_1baae04b3e56_40.context = .yes ∧ e.party check_1baae04b3e56_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1baae04b3e56_40.action = .yes ∧ qualification check_1baae04b3e56_40 e = .yes :=
  review_iff check_1baae04b3e56_40 e
example : tests check_1baae04b3e56_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第三十一条（节选）　法律规定需要保护的用地以及城乡规划确定的林地、湿地、湖泊、山体、风景名胜区、重要历史建筑和街区、文物古迹、防震减灾通道和避难场所、危险废弃物处理场等用地，禁止擅自改变用途。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8182a9dcd187_31 : Rule :=
  ⟨"法律规定需要保护的用地以及城乡规划确定的林地、湿地、湖泊、山体、风景名胜区、重要历史建筑和街区、文物古迹、防震减灾通道和避难场所、危险废弃物处理场等用地，", "本分句依上下文确定的适用主体", "擅自", "改变用途", .ban⟩
theorem rule_8182a9dcd187_31 (e : Evidence) :
    review check_8182a9dcd187_31 e = outcome check_8182a9dcd187_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8182a9dcd187_31.context = .yes ∧ e.party check_8182a9dcd187_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8182a9dcd187_31.action = .yes ∧ qualification check_8182a9dcd187_31 e = .yes :=
  review_iff check_8182a9dcd187_31 e
example : tests check_8182a9dcd187_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第二十一条（节选）　对工业固体废物、医疗废物及其他危险废物必须按照国家规定单独收集、运输和处置，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9cd7a1ce2d4c_21 : Rule :=
  ⟨"对工业固体废物、医疗废物及其他危险废物", "本分句依上下文确定的适用主体", "", "按照国家规定单独收集、运输和处置", .duty⟩
theorem rule_9cd7a1ce2d4c_21 (e : Evidence) :
    review check_9cd7a1ce2d4c_21 e = outcome check_9cd7a1ce2d4c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9cd7a1ce2d4c_21.context = .yes ∧ e.party check_9cd7a1ce2d4c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9cd7a1ce2d4c_21.action = .yes ∧ qualification check_9cd7a1ce2d4c_21 e = .yes :=
  review_iff check_9cd7a1ce2d4c_21 e
example : tests check_9cd7a1ce2d4c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第二十三条（节选）　生产经营单位委托其他具有专业资质的单位从事前款规定的危险作业的，应当在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理责任。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aada10e7d458_23 : Rule :=
  ⟨"生产经营单位委托其他具有专业资质的单位从事前款规定的危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理责任", .duty⟩
theorem rule_aada10e7d458_23 (e : Evidence) :
    review check_aada10e7d458_23 e = outcome check_aada10e7d458_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_23.context = .yes ∧ e.party check_aada10e7d458_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_23.action = .yes ∧ qualification check_aada10e7d458_23 e = .yes :=
  review_iff check_aada10e7d458_23 e
example : tests check_aada10e7d458_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十三条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8ce4bcdbcd26_23 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_8ce4bcdbcd26_23 (e : Evidence) :
    review check_8ce4bcdbcd26_23 e = outcome check_8ce4bcdbcd26_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ce4bcdbcd26_23.context = .yes ∧ e.party check_8ce4bcdbcd26_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ce4bcdbcd26_23.action = .yes ∧ qualification check_8ce4bcdbcd26_23 e = .yes :=
  review_iff check_8ce4bcdbcd26_23 e
example : tests check_8ce4bcdbcd26_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第四条（节选）　全社会应当加强吸烟（含电子烟，下同）危害健康的宣传教育，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2ebef7767791_4 : Rule :=
  ⟨"全社会", "本分句依上下文确定的适用主体", "", "加强吸烟（含电子烟，下同）危害健康的宣传教育", .duty⟩
theorem rule_2ebef7767791_4 (e : Evidence) :
    review check_2ebef7767791_4 e = outcome check_2ebef7767791_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ebef7767791_4.context = .yes ∧ e.party check_2ebef7767791_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ebef7767791_4.action = .yes ∧ qualification check_2ebef7767791_4 e = .yes :=
  review_iff check_2ebef7767791_4 e
example : tests check_2ebef7767791_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十六条（节选）　事故调查组在查明事故情况以后，如果对事故的分析和对事故责任者的处理意见不一致时，安全生产监督管理部门在听取各方面意见的基础上，有权作出结论和提出处理意见；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b9e4bea41df_26 : Rule :=
  ⟨"事故调查组在查明事故情况以后，如果对事故的分析和对事故责任者的处理意见不一致时，安全生产监督管理部门在听取各方面意见的基础上，", "本分句依上下文确定的适用主体", "", "作出结论和提出处理意见", .right⟩
theorem rule_1b9e4bea41df_26 (e : Evidence) :
    review check_1b9e4bea41df_26 e = outcome check_1b9e4bea41df_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b9e4bea41df_26.context = .yes ∧ e.party check_1b9e4bea41df_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b9e4bea41df_26.action = .yes ∧ qualification check_1b9e4bea41df_26 e = .yes :=
  review_iff check_1b9e4bea41df_26 e
example : tests check_1b9e4bea41df_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十三条（节选）　招标代理机构应当依法经营，平等竞争，在招标人委托的范围内办理招标事宜，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6f4ef5f0be3e_23 : Rule :=
  ⟨"本条适用范围与共同条件", "招标代理机构", "依法", "经营，平等竞争，在招标人委托的范围内办理招标事宜", .duty⟩
theorem rule_6f4ef5f0be3e_23 (e : Evidence) :
    review check_6f4ef5f0be3e_23 e = outcome check_6f4ef5f0be3e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f4ef5f0be3e_23.context = .yes ∧ e.party check_6f4ef5f0be3e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f4ef5f0be3e_23.action = .yes ∧ qualification check_6f4ef5f0be3e_23 e = .yes :=
  review_iff check_6f4ef5f0be3e_23 e
example : tests check_6f4ef5f0be3e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第六条（节选）　在林区内及林区边缘500米内禁止烧荒、烧草、烧秸杆、野炊等野外用火行为，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_92b41408f060_6 : Rule :=
  ⟨"在林区内及林区边缘500米内", "本分句依上下文确定的适用主体", "", "烧荒、烧草、烧秸杆、野炊等野外用火行为", .ban⟩
theorem rule_92b41408f060_6 (e : Evidence) :
    review check_92b41408f060_6 e = outcome check_92b41408f060_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_92b41408f060_6.context = .yes ∧ e.party check_92b41408f060_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92b41408f060_6.action = .yes ∧ qualification check_92b41408f060_6 e = .yes :=
  review_iff check_92b41408f060_6 e
example : tests check_92b41408f060_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第六条（节选）　发现消防安全违法行为，有权劝阻、举报和投诉。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0292a1a33743_6 : Rule :=
  ⟨"发现消防安全违法行为，", "本分句依上下文确定的适用主体", "", "劝阻、举报和投诉", .right⟩
theorem rule_0292a1a33743_6 (e : Evidence) :
    review check_0292a1a33743_6 e = outcome check_0292a1a33743_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_6.context = .yes ∧ e.party check_0292a1a33743_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_6.action = .yes ∧ qualification check_0292a1a33743_6 e = .yes :=
  review_iff check_0292a1a33743_6 e
example : tests check_0292a1a33743_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第十九条（节选）　建设工程按照国家工程建设消防技术标准需要进行消防设计的，建设单位应当依法委托具有相应资质的单位进行消防设计、施工和工程监理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0292a1a33743_19 : Rule :=
  ⟨"建设工程按照国家工程建设消防技术标准需要进行消防设计的", "建设单位", "依法", "委托具有相应资质的单位进行消防设计、施工和工程监理", .duty⟩
theorem rule_0292a1a33743_19 (e : Evidence) :
    review check_0292a1a33743_19 e = outcome check_0292a1a33743_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_19.context = .yes ∧ e.party check_0292a1a33743_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_19.action = .yes ∧ qualification check_0292a1a33743_19 e = .yes :=
  review_iff check_0292a1a33743_19 e
example : tests check_0292a1a33743_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二十一条（节选）　禁止生产、销售、运输、储存、使用毒鼠强等剧毒杀鼠剂。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9b9720f8ac2b_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产、销售、运输、储存、使用毒鼠强等剧毒杀鼠剂", .ban⟩
theorem rule_9b9720f8ac2b_21 (e : Evidence) :
    review check_9b9720f8ac2b_21 e = outcome check_9b9720f8ac2b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b9720f8ac2b_21.context = .yes ∧ e.party check_9b9720f8ac2b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b9720f8ac2b_21.action = .yes ∧ qualification check_9b9720f8ac2b_21 e = .yes :=
  review_iff check_9b9720f8ac2b_21 e
example : tests check_9b9720f8ac2b_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第十九条（节选）　血防地区各级人民政府及其有关主管部门对因防汛、抗洪抢险必须接触疫水的人员（含部队人员），
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3a961b5359b9_19 : Rule :=
  ⟨"血防地区各级人民政府及其有关主管部门对因防汛、抗洪抢险", "本分句依上下文确定的适用主体", "", "接触疫水的人员（含部队人员）", .duty⟩
theorem rule_3a961b5359b9_19 (e : Evidence) :
    review check_3a961b5359b9_19 e = outcome check_3a961b5359b9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a961b5359b9_19.context = .yes ∧ e.party check_3a961b5359b9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a961b5359b9_19.action = .yes ∧ qualification check_3a961b5359b9_19 e = .yes :=
  review_iff check_3a961b5359b9_19 e
example : tests check_3a961b5359b9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十九条（节选）　对没有合法依据的行政事业性收费，本级人民政府及其有关工作部门应当予以制止，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5c25e84629db_19 : Rule :=
  ⟨"对没有合法依据的行政事业性收费", "本级人民政府及其有关工作部门", "", "予以制止", .duty⟩
theorem rule_5c25e84629db_19 (e : Evidence) :
    review check_5c25e84629db_19 e = outcome check_5c25e84629db_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c25e84629db_19.context = .yes ∧ e.party check_5c25e84629db_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c25e84629db_19.action = .yes ∧ qualification check_5c25e84629db_19 e = .yes :=
  review_iff check_5c25e84629db_19 e
example : tests check_5c25e84629db_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第十六条（节选）　客运经营者应当按照规定的线路、停靠站点和公布的班次及时间、车辆型号、载客限额提供旅客运输服务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6c94a8a8a5c2_16 : Rule :=
  ⟨"本条适用范围与共同条件", "客运经营者", "", "按照规定的线路、停靠站点和公布的班次及时间、车辆型号、载客限额提供旅客运输服务", .duty⟩
theorem rule_6c94a8a8a5c2_16 (e : Evidence) :
    review check_6c94a8a8a5c2_16 e = outcome check_6c94a8a8a5c2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c94a8a8a5c2_16.context = .yes ∧ e.party check_6c94a8a8a5c2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c94a8a8a5c2_16.action = .yes ∧ qualification check_6c94a8a8a5c2_16 e = .yes :=
  review_iff check_6c94a8a8a5c2_16 e
example : tests check_6c94a8a8a5c2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第十八条（节选）　用人单位一方的协商代表由企业联合会、企业家协会、商会或者行业协会等用人单位代表组织选派，也可以由本区域、本行业内用人单位通过民主推举或者授权委托等方式产生；
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a22c73038ed0_18 : Rule :=
  ⟨"用人单位一方的协商代表由企业联合会、企业家协会、商会或者行业协会等用人单位代表组织选派，也", "本分句依上下文确定的适用主体", "", "由本区域、本行业内用人单位通过民主推举或者授权委托等方式产生", .choice⟩
theorem rule_a22c73038ed0_18 (e : Evidence) :
    review check_a22c73038ed0_18 e = outcome check_a22c73038ed0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22c73038ed0_18.context = .yes ∧ e.party check_a22c73038ed0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22c73038ed0_18.action = .yes ∧ qualification check_a22c73038ed0_18 e = .yes :=
  review_iff check_a22c73038ed0_18 e
example : tests check_a22c73038ed0_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第二十七条（节选）　县级以上人民政府及其文化主管部门应当对非物质文化遗产代表性项目保护规划的实施和濒危项目保护情况进行监督检查，对监督检查中发现的问题，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2bdfbe7f95fd_27 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其文化主管部门", "", "对非物质文化遗产代表性项目保护规划的实施和濒危项目保护情况进行监督检查，对监督检查中发现的问题", .duty⟩
theorem rule_2bdfbe7f95fd_27 (e : Evidence) :
    review check_2bdfbe7f95fd_27 e = outcome check_2bdfbe7f95fd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bdfbe7f95fd_27.context = .yes ∧ e.party check_2bdfbe7f95fd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bdfbe7f95fd_27.action = .yes ∧ qualification check_2bdfbe7f95fd_27 e = .yes :=
  review_iff check_2bdfbe7f95fd_27 e
example : tests check_2bdfbe7f95fd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第四条（节选）　任何单位和个人不得以任何方式窃电，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a86c08691218_4 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "以任何方式窃电", .ban⟩
theorem rule_a86c08691218_4 (e : Evidence) :
    review check_a86c08691218_4 e = outcome check_a86c08691218_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a86c08691218_4.context = .yes ∧ e.party check_a86c08691218_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a86c08691218_4.action = .yes ∧ qualification check_a86c08691218_4 e = .yes :=
  review_iff check_a86c08691218_4 e
example : tests check_a86c08691218_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十九条（节选）　有关单位、社会组织及其工作人员在预防未成年人犯罪工作中知悉的未成年人隐私、个人信息等，应当依法予以保密，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cfc90dae5a2f_19 : Rule :=
  ⟨"有关单位、社会组织及其工作人员在预防未成年人犯罪工作中知悉的未成年人隐私、个人信息等，", "本分句依上下文确定的适用主体", "依法", "予以保密", .duty⟩
theorem rule_cfc90dae5a2f_19 (e : Evidence) :
    review check_cfc90dae5a2f_19 e = outcome check_cfc90dae5a2f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc90dae5a2f_19.context = .yes ∧ e.party check_cfc90dae5a2f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc90dae5a2f_19.action = .yes ∧ qualification check_cfc90dae5a2f_19 e = .yes :=
  review_iff check_cfc90dae5a2f_19 e
example : tests check_cfc90dae5a2f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
