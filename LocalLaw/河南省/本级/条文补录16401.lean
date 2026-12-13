import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十九条（节选）　价格监督检查机构实施罚没款处罚，必须使用省财政部门统一印制的罚没票据，罚没款上缴财政。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_36cc2c82e290_29 : Rule :=
  ⟨"价格监督检查机构实施罚没款处罚，", "本分句依上下文确定的适用主体", "", "使用省财政部门统一印制的罚没票据，罚没款上缴财政", .duty⟩
theorem rule_36cc2c82e290_29 (e : Evidence) :
    review check_36cc2c82e290_29 e = outcome check_36cc2c82e290_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cc2c82e290_29.context = .yes ∧ e.party check_36cc2c82e290_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cc2c82e290_29.action = .yes ∧ qualification check_36cc2c82e290_29 e = .yes :=
  review_iff check_36cc2c82e290_29 e
example : tests check_36cc2c82e290_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二十二条（节选）　承装、承修、承试供用电设施的单位，应当取得《承装（修、试）电力设施许可证》。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_257d9f1ff3e6_22 : Rule :=
  ⟨"承装、承修、承试供用电设施的单位，", "本分句依上下文确定的适用主体", "", "取得《承装（修、试）电力设施许可证》", .duty⟩
theorem rule_257d9f1ff3e6_22 (e : Evidence) :
    review check_257d9f1ff3e6_22 e = outcome check_257d9f1ff3e6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_257d9f1ff3e6_22.context = .yes ∧ e.party check_257d9f1ff3e6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_257d9f1ff3e6_22.action = .yes ∧ qualification check_257d9f1ff3e6_22 e = .yes :=
  review_iff check_257d9f1ff3e6_22 e
example : tests check_257d9f1ff3e6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第七条（节选）　农民专业合作社从事生产经营活动，应当遵守法律、法规，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d6005b5c16f_7 : Rule :=
  ⟨"农民专业合作社从事生产经营活动，", "本分句依上下文确定的适用主体", "", "遵守法律、法规", .duty⟩
theorem rule_7d6005b5c16f_7 (e : Evidence) :
    review check_7d6005b5c16f_7 e = outcome check_7d6005b5c16f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d6005b5c16f_7.context = .yes ∧ e.party check_7d6005b5c16f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d6005b5c16f_7.action = .yes ∧ qualification check_7d6005b5c16f_7 e = .yes :=
  review_iff check_7d6005b5c16f_7 e
example : tests check_7d6005b5c16f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十八条（节选）　不得以对该社或者其他成员的债权，充抵出资；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d6005b5c16f_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "以对该社或者其他成员的债权，充抵出资", .ban⟩
theorem rule_7d6005b5c16f_18 (e : Evidence) :
    review check_7d6005b5c16f_18 e = outcome check_7d6005b5c16f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d6005b5c16f_18.context = .yes ∧ e.party check_7d6005b5c16f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d6005b5c16f_18.action = .yes ∧ qualification check_7d6005b5c16f_18 e = .yes :=
  review_iff check_7d6005b5c16f_18 e
example : tests check_7d6005b5c16f_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第十三条（节选）　准保护区流入二级保护区的水质应当保证满足二级保护区水质标准要求。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c4887704ab6_13 : Rule :=
  ⟨"准保护区流入二级保护区的水质", "本分句依上下文确定的适用主体", "", "保证满足二级保护区水质标准要求", .duty⟩
theorem rule_8c4887704ab6_13 (e : Evidence) :
    review check_8c4887704ab6_13 e = outcome check_8c4887704ab6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c4887704ab6_13.context = .yes ∧ e.party check_8c4887704ab6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c4887704ab6_13.action = .yes ∧ qualification check_8c4887704ab6_13 e = .yes :=
  review_iff check_8c4887704ab6_13 e
example : tests check_8c4887704ab6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十七条（节选）　未经省城市规划行政主管部门和省文物行政主管部门依法审查同意，历史文化名城所在地不得擅自拓宽保护规划范围内的道路或者进行旧城改造，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_053fc9e6f8cb_17 : Rule :=
  ⟨"未经省城市规划行政主管部门和省文物行政主管部门依法审查同意，历史文化名城所在地", "本分句依上下文确定的适用主体", "", "擅自拓宽保护规划范围内的道路或者进行旧城改造", .ban⟩
theorem rule_053fc9e6f8cb_17 (e : Evidence) :
    review check_053fc9e6f8cb_17 e = outcome check_053fc9e6f8cb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_053fc9e6f8cb_17.context = .yes ∧ e.party check_053fc9e6f8cb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_053fc9e6f8cb_17.action = .yes ∧ qualification check_053fc9e6f8cb_17 e = .yes :=
  review_iff check_053fc9e6f8cb_17 e
example : tests check_053fc9e6f8cb_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第二十二条（节选）　对历史文化名城的环境造成严重污染、危及文物安全或者破坏历史文化名城风貌和景观的单位，当地人民政府应当依法责令其限期治理、关闭或者搬迁。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_053fc9e6f8cb_22 : Rule :=
  ⟨"对历史文化名城的环境造成严重污染、危及文物安全或者破坏历史文化名城风貌和景观的单位", "当地人民政府", "", "依法责令其限期治理、关闭或者搬迁", .duty⟩
theorem rule_053fc9e6f8cb_22 (e : Evidence) :
    review check_053fc9e6f8cb_22 e = outcome check_053fc9e6f8cb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_053fc9e6f8cb_22.context = .yes ∧ e.party check_053fc9e6f8cb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_053fc9e6f8cb_22.action = .yes ∧ qualification check_053fc9e6f8cb_22 e = .yes :=
  review_iff check_053fc9e6f8cb_22 e
example : tests check_053fc9e6f8cb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第十四条（节选）　在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域，禁止建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_044d9136fc0b_14 : Rule :=
  ⟨"在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域，", "本分句依上下文确定的适用主体", "", "建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场", .ban⟩
theorem rule_044d9136fc0b_14 (e : Evidence) :
    review check_044d9136fc0b_14 e = outcome check_044d9136fc0b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_044d9136fc0b_14.context = .yes ∧ e.party check_044d9136fc0b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_044d9136fc0b_14.action = .yes ∧ qualification check_044d9136fc0b_14 e = .yes :=
  review_iff check_044d9136fc0b_14 e
example : tests check_044d9136fc0b_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十一条（节选）　禁止在地方铁路沿线两侧路基地界范围内进行集市贸易。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0a94fb1f6351_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在地方铁路沿线两侧路基地界范围内进行集市贸易", .ban⟩
theorem rule_0a94fb1f6351_31 (e : Evidence) :
    review check_0a94fb1f6351_31 e = outcome check_0a94fb1f6351_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a94fb1f6351_31.context = .yes ∧ e.party check_0a94fb1f6351_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a94fb1f6351_31.action = .yes ∧ qualification check_0a94fb1f6351_31 e = .yes :=
  review_iff check_0a94fb1f6351_31 e
example : tests check_0a94fb1f6351_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第三十四条（节选）　本条例规定的罚款必须在规定的期限内缴纳；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f35c2731f1ab_34 : Rule :=
  ⟨"本条例规定的罚款", "本分句依上下文确定的适用主体", "", "在规定的期限内缴纳", .duty⟩
theorem rule_f35c2731f1ab_34 (e : Evidence) :
    review check_f35c2731f1ab_34 e = outcome check_f35c2731f1ab_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f35c2731f1ab_34.context = .yes ∧ e.party check_f35c2731f1ab_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f35c2731f1ab_34.action = .yes ∧ qualification check_f35c2731f1ab_34 e = .yes :=
  review_iff check_f35c2731f1ab_34 e
example : tests check_f35c2731f1ab_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十六条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8ac7202f8442_56 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "投资、承包经营宗教活动场所或者大型露天宗教造像", .ban⟩
theorem rule_8ac7202f8442_56 (e : Evidence) :
    review check_8ac7202f8442_56 e = outcome check_8ac7202f8442_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ac7202f8442_56.context = .yes ∧ e.party check_8ac7202f8442_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ac7202f8442_56.action = .yes ∧ qualification check_8ac7202f8442_56 e = .yes :=
  review_iff check_8ac7202f8442_56 e
example : tests check_8ac7202f8442_56 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第八条（节选）　不设区的市、市辖区、县、乡、民族乡、镇人民代表大会换届选举经费，省、设区的市财政应当给予补助。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e172c3ca7463_8 : Rule :=
  ⟨"不设区的市、市辖区、县、乡、民族乡、镇人民代表大会换届选举经费，省、设区的市财政", "本分句依上下文确定的适用主体", "", "给予补助", .duty⟩
theorem rule_e172c3ca7463_8 (e : Evidence) :
    review check_e172c3ca7463_8 e = outcome check_e172c3ca7463_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e172c3ca7463_8.context = .yes ∧ e.party check_e172c3ca7463_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e172c3ca7463_8.action = .yes ∧ qualification check_e172c3ca7463_8 e = .yes :=
  review_iff check_e172c3ca7463_8 e
example : tests check_e172c3ca7463_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十五条（节选）　各级农业技术推广机构，应当坚持为当地农业生产服务的原则，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_961dcc051eac_15 : Rule :=
  ⟨"各级农业技术推广机构，", "本分句依上下文确定的适用主体", "", "坚持为当地农业生产服务的原则", .duty⟩
theorem rule_961dcc051eac_15 (e : Evidence) :
    review check_961dcc051eac_15 e = outcome check_961dcc051eac_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_961dcc051eac_15.context = .yes ∧ e.party check_961dcc051eac_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_961dcc051eac_15.action = .yes ∧ qualification check_961dcc051eac_15 e = .yes :=
  review_iff check_961dcc051eac_15 e
example : tests check_961dcc051eac_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二十四条（节选）　禁止溺、弃、残害女婴，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cdbfca7e26ee_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "溺、弃、残害女婴", .ban⟩
theorem rule_cdbfca7e26ee_24 (e : Evidence) :
    review check_cdbfca7e26ee_24 e = outcome check_cdbfca7e26ee_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdbfca7e26ee_24.context = .yes ∧ e.party check_cdbfca7e26ee_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdbfca7e26ee_24.action = .yes ∧ qualification check_cdbfca7e26ee_24 e = .yes :=
  review_iff check_cdbfca7e26ee_24 e
example : tests check_cdbfca7e26ee_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三十七条（节选）　项目设计采取公开招标方式的，对达到招标文件规定要求的未中标方案，招标人应当在招标公告中载明是否给予经济补偿及补偿数额；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_25a91bd07b24_37 : Rule :=
  ⟨"项目设计采取公开招标方式的，对达到招标文件规定要求的未中标方案，招标人", "本分句依上下文确定的适用主体", "", "在招标公告中载明是否给予经济补偿及补偿数额", .duty⟩
theorem rule_25a91bd07b24_37 (e : Evidence) :
    review check_25a91bd07b24_37 e = outcome check_25a91bd07b24_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a91bd07b24_37.context = .yes ∧ e.party check_25a91bd07b24_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a91bd07b24_37.action = .yes ∧ qualification check_25a91bd07b24_37 e = .yes :=
  review_iff check_25a91bd07b24_37 e
example : tests check_25a91bd07b24_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十三条（节选）　禁止堆积、倾倒工业废渣、生活垃圾；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e509b97f3bfb_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "堆积、倾倒工业废渣、生活垃圾", .ban⟩
theorem rule_e509b97f3bfb_13 (e : Evidence) :
    review check_e509b97f3bfb_13 e = outcome check_e509b97f3bfb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e509b97f3bfb_13.context = .yes ∧ e.party check_e509b97f3bfb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e509b97f3bfb_13.action = .yes ∧ qualification check_e509b97f3bfb_13 e = .yes :=
  review_iff check_e509b97f3bfb_13 e
example : tests check_e509b97f3bfb_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十条（节选）　破产企业工会及其下属单位的工会经费和财产不属于破产财产，应当由上一级工会与企业工会共同清理并作必要扣除后移交上一级工会。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7ed7c9915be5_40 : Rule :=
  ⟨"破产企业工会及其下属单位的工会经费和财产不属于破产财产，", "本分句依上下文确定的适用主体", "", "由上一级工会与企业工会共同清理并作必要扣除后移交上一级工会", .duty⟩
theorem rule_7ed7c9915be5_40 (e : Evidence) :
    review check_7ed7c9915be5_40 e = outcome check_7ed7c9915be5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ed7c9915be5_40.context = .yes ∧ e.party check_7ed7c9915be5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ed7c9915be5_40.action = .yes ∧ qualification check_7ed7c9915be5_40 e = .yes :=
  review_iff check_7ed7c9915be5_40 e
example : tests check_7ed7c9915be5_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第二十一条（节选）　社会保险行政部门在工伤认定调查中，对于难以自行取证的涉及劳动关系确认、道路交通事故信息、事故经过还原等关键事实，可依法向人民法院、公安机关等相关单位调查取证，相关单位应当予以配合。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c347c7af640_21 : Rule :=
  ⟨"社会保险行政部门在工伤认定调查中，对于难以自行取证的涉及劳动关系确认、道路交通事故信息、事故经过还原等关键事实，可依法向人民法院、公安机关等相关单位调查取证", "相关单位", "", "予以配合", .duty⟩
theorem rule_8c347c7af640_21 (e : Evidence) :
    review check_8c347c7af640_21 e = outcome check_8c347c7af640_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c347c7af640_21.context = .yes ∧ e.party check_8c347c7af640_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c347c7af640_21.action = .yes ∧ qualification check_8c347c7af640_21 e = .yes :=
  review_iff check_8c347c7af640_21 e
example : tests check_8c347c7af640_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三十八条（节选）　县级以上人民政府应当加大科技投入，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1674a4dea68b_38 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加大科技投入", .duty⟩
theorem rule_1674a4dea68b_38 (e : Evidence) :
    review check_1674a4dea68b_38 e = outcome check_1674a4dea68b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1674a4dea68b_38.context = .yes ∧ e.party check_1674a4dea68b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1674a4dea68b_38.action = .yes ∧ qualification check_1674a4dea68b_38 e = .yes :=
  review_iff check_1674a4dea68b_38 e
example : tests check_1674a4dea68b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当对未成年人的交通出行、户外活动给予安全指导和保护，避免未成年人发生交通事故、溺水、走失、动物伤害及其他意外伤害事故。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fdb00678f43a_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "对未成年人的交通出行、户外活动给予安全指导和保护，避免未成年人发生交通事故、溺水、走失、动物伤害及其他意外伤害事故", .duty⟩
theorem rule_fdb00678f43a_11 (e : Evidence) :
    review check_fdb00678f43a_11 e = outcome check_fdb00678f43a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_11.context = .yes ∧ e.party check_fdb00678f43a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_11.action = .yes ∧ qualification check_fdb00678f43a_11 e = .yes :=
  review_iff check_fdb00678f43a_11 e
example : tests check_fdb00678f43a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十八条（节选）　未经未成年人父母或者其他监护人同意，不得向未成年人提供医疗美容服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fdb00678f43a_28 : Rule :=
  ⟨"未经未成年人父母或者其他监护人同意，", "本分句依上下文确定的适用主体", "", "向未成年人提供医疗美容服务", .ban⟩
theorem rule_fdb00678f43a_28 (e : Evidence) :
    review check_fdb00678f43a_28 e = outcome check_fdb00678f43a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_28.context = .yes ∧ e.party check_fdb00678f43a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_28.action = .yes ∧ qualification check_fdb00678f43a_28 e = .yes :=
  review_iff check_fdb00678f43a_28 e
example : tests check_fdb00678f43a_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第五条（节选）　各级人民政府要把林地保护管理和植树造林作为重要职责，全面规划、加强保护、严格管理，禁止乱占、滥用和其他破坏林地的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d27e3fa95473_5 : Rule :=
  ⟨"各级人民政府要把林地保护管理和植树造林作为重要职责，全面规划、加强保护、严格管理，", "本分句依上下文确定的适用主体", "", "乱占、滥用和其他破坏林地的行为", .ban⟩
theorem rule_d27e3fa95473_5 (e : Evidence) :
    review check_d27e3fa95473_5 e = outcome check_d27e3fa95473_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d27e3fa95473_5.context = .yes ∧ e.party check_d27e3fa95473_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d27e3fa95473_5.action = .yes ∧ qualification check_d27e3fa95473_5 e = .yes :=
  review_iff check_d27e3fa95473_5 e
example : tests check_d27e3fa95473_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第二十一条（节选）　未成林造林地、幼林地和封山育林区，应当实行封闭管理，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d27e3fa95473_21 : Rule :=
  ⟨"未成林造林地、幼林地和封山育林区，", "本分句依上下文确定的适用主体", "", "实行封闭管理", .duty⟩
theorem rule_d27e3fa95473_21 (e : Evidence) :
    review check_d27e3fa95473_21 e = outcome check_d27e3fa95473_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d27e3fa95473_21.context = .yes ∧ e.party check_d27e3fa95473_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d27e3fa95473_21.action = .yes ∧ qualification check_d27e3fa95473_21 e = .yes :=
  review_iff check_d27e3fa95473_21 e
example : tests check_d27e3fa95473_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第二十四条（节选）　森林防火紧要期内，禁止在林区及其边缘一百米范围内野外用火；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af5eaa2da33e_24 : Rule :=
  ⟨"森林防火紧要期内，", "本分句依上下文确定的适用主体", "", "在林区及其边缘一百米范围内野外用火", .ban⟩
theorem rule_af5eaa2da33e_24 (e : Evidence) :
    review check_af5eaa2da33e_24 e = outcome check_af5eaa2da33e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5eaa2da33e_24.context = .yes ∧ e.party check_af5eaa2da33e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5eaa2da33e_24.action = .yes ∧ qualification check_af5eaa2da33e_24 e = .yes :=
  review_iff check_af5eaa2da33e_24 e
example : tests check_af5eaa2da33e_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十六条（节选）　禁止将骨灰装棺土葬。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64bafba1d763_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将骨灰装棺土葬", .ban⟩
theorem rule_64bafba1d763_16 (e : Evidence) :
    review check_64bafba1d763_16 e = outcome check_64bafba1d763_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bafba1d763_16.context = .yes ∧ e.party check_64bafba1d763_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bafba1d763_16.action = .yes ∧ qualification check_64bafba1d763_16 e = .yes :=
  review_iff check_64bafba1d763_16 e
example : tests check_64bafba1d763_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十五条（节选）　任何单位和个人不得损毁或者擅自移动永久性测量标志和正在使用中的临时性测量标志，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8d56befcd458_15 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "损毁或者擅自移动永久性测量标志和正在使用中的临时性测量标志", .ban⟩
theorem rule_8d56befcd458_15 (e : Evidence) :
    review check_8d56befcd458_15 e = outcome check_8d56befcd458_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d56befcd458_15.context = .yes ∧ e.party check_8d56befcd458_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d56befcd458_15.action = .yes ∧ qualification check_8d56befcd458_15 e = .yes :=
  review_iff check_8d56befcd458_15 e
example : tests check_8d56befcd458_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第三十九条（节选）　县级以上人民政府湿地主管部门，可以在其法定权限内，依法委托具备《中华人民共和国行政处罚法》规定条件的湿地管理机构实施行政处罚；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_759913f3cad4_39 : Rule :=
  ⟨"县级以上人民政府湿地主管部门，", "本分句依上下文确定的适用主体", "", "在其法定权限内，依法委托具备《中华人民共和国行政处罚法》规定条件的湿地管理机构实施行政处罚", .choice⟩
theorem rule_759913f3cad4_39 (e : Evidence) :
    review check_759913f3cad4_39 e = outcome check_759913f3cad4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_759913f3cad4_39.context = .yes ∧ e.party check_759913f3cad4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_759913f3cad4_39.action = .yes ∧ qualification check_759913f3cad4_39 e = .yes :=
  review_iff check_759913f3cad4_39 e
example : tests check_759913f3cad4_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二十三条（节选）　禁止利用自动售货机或者其他自动售货形式，销售或者变相销售烟草制品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c80d7d012819_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用自动售货机或者其他自动售货形式，销售或者变相销售烟草制品", .ban⟩
theorem rule_c80d7d012819_23 (e : Evidence) :
    review check_c80d7d012819_23 e = outcome check_c80d7d012819_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80d7d012819_23.context = .yes ∧ e.party check_c80d7d012819_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80d7d012819_23.action = .yes ∧ qualification check_c80d7d012819_23 e = .yes :=
  review_iff check_c80d7d012819_23 e
example : tests check_c80d7d012819_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第五十九条（节选）　物业的使用和维护应当遵守国家有关市容环境卫生、环境保护、房屋管理、消防管理、治安管理、人防管理等法律、法规、业主公约或者管理规约的规定，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f97e84ca3def_59 : Rule :=
  ⟨"物业的使用和维护", "本分句依上下文确定的适用主体", "", "遵守国家有关市容环境卫生、环境保护、房屋管理、消防管理、治安管理、人防管理等法律、法规、业主公约或者管理规约的规定", .duty⟩
theorem rule_f97e84ca3def_59 (e : Evidence) :
    review check_f97e84ca3def_59 e = outcome check_f97e84ca3def_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97e84ca3def_59.context = .yes ∧ e.party check_f97e84ca3def_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97e84ca3def_59.action = .yes ∧ qualification check_f97e84ca3def_59 e = .yes :=
  review_iff check_f97e84ca3def_59 e
example : tests check_f97e84ca3def_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第二十条（节选）　不得冒用他人名义献血。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0b11df94ac09_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "冒用他人名义献血", .ban⟩
theorem rule_0b11df94ac09_20 (e : Evidence) :
    review check_0b11df94ac09_20 e = outcome check_0b11df94ac09_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b11df94ac09_20.context = .yes ∧ e.party check_0b11df94ac09_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b11df94ac09_20.action = .yes ∧ qualification check_0b11df94ac09_20 e = .yes :=
  review_iff check_0b11df94ac09_20 e
example : tests check_0b11df94ac09_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第六十一条（节选）　县级以上人民政府及其有关部门在行政许可、行政检查、行政处罚、行政裁决、行政强制、资质审核、政府采购、招标投标、公共资源交易、国有土地使用权出让、项目审批、财政性资金安排、招商引资、劳动用工等行政管理工作中应当使用社会信用信息。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d26d6050f7b1_61 : Rule :=
  ⟨"县级以上人民政府及其有关部门在行政许可、行政检查、行政处罚、行政裁决、行政强制、资质审核、政府采购、招标投标、公共资源交易、国有土地使用权出让、项目审批、财政性资金安排、招商引资、劳动用工等行政管理工作中", "本分句依上下文确定的适用主体", "", "使用社会信用信息", .duty⟩
theorem rule_d26d6050f7b1_61 (e : Evidence) :
    review check_d26d6050f7b1_61 e = outcome check_d26d6050f7b1_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_d26d6050f7b1_61.context = .yes ∧ e.party check_d26d6050f7b1_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d26d6050f7b1_61.action = .yes ∧ qualification check_d26d6050f7b1_61 e = .yes :=
  review_iff check_d26d6050f7b1_61 e
example : tests check_d26d6050f7b1_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第四条（节选）　查禁赌博应当贯彻社会治安综合治理的方针，坚持严格执法和教育与处罚相结合的原则。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c0869e07a9b_4 : Rule :=
  ⟨"查禁赌博", "本分句依上下文确定的适用主体", "", "贯彻社会治安综合治理的方针，坚持严格执法和教育与处罚相结合的原则", .duty⟩
theorem rule_0c0869e07a9b_4 (e : Evidence) :
    review check_0c0869e07a9b_4 e = outcome check_0c0869e07a9b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c0869e07a9b_4.context = .yes ∧ e.party check_0c0869e07a9b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c0869e07a9b_4.action = .yes ∧ qualification check_0c0869e07a9b_4 e = .yes :=
  review_iff check_0c0869e07a9b_4 e
example : tests check_0c0869e07a9b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第八条（节选）　赌博构成犯罪的，各级公安机关、检察机关、审判机关应当严格履行各自的职责，依法追究刑事责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c0869e07a9b_8 : Rule :=
  ⟨"赌博构成犯罪的", "各级公安机关、检察机关、审判机关", "", "严格履行各自的职责，依法追究刑事责任", .duty⟩
theorem rule_0c0869e07a9b_8 (e : Evidence) :
    review check_0c0869e07a9b_8 e = outcome check_0c0869e07a9b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c0869e07a9b_8.context = .yes ∧ e.party check_0c0869e07a9b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c0869e07a9b_8.action = .yes ∧ qualification check_0c0869e07a9b_8 e = .yes :=
  review_iff check_0c0869e07a9b_8 e
example : tests check_0c0869e07a9b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第一条（节选）　为了保持出生人口性别结构平衡，禁止非医学需要的胎儿性别鉴定和选择性别人工终止妊娠，根据《中华人民共和国人口与计划生育法》《中华人民共和国母婴保健法》等法律、法规，结合本省实际，制定本条例。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_009fc2d4fca4_1 : Rule :=
  ⟨"为了保持出生人口性别结构平衡，", "本分句依上下文确定的适用主体", "", "非医学需要的胎儿性别鉴定和选择性别人工终止妊娠，根据《中华人民共和国人口与计划生育法》《中华人民共和国母婴保健法》等法律、法规，结合本省实际，制定本条例", .ban⟩
theorem rule_009fc2d4fca4_1 (e : Evidence) :
    review check_009fc2d4fca4_1 e = outcome check_009fc2d4fca4_1.mode true ↔ e.sameEvent = true ∧
    e.applies check_009fc2d4fca4_1.context = .yes ∧ e.party check_009fc2d4fca4_1.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_009fc2d4fca4_1.action = .yes ∧ qualification check_009fc2d4fca4_1 e = .yes :=
  review_iff check_009fc2d4fca4_1 e
example : tests check_009fc2d4fca4_1 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第四十六条（节选）　该公职人员的任免机关、单位应当依法及时作出决定，并将结果书面通知县级以上人民政府统计机构；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_13b32714f667_46 : Rule :=
  ⟨"本条适用范围与共同条件", "该公职人员的任免机关、单位", "", "依法及时作出决定，并将结果书面通知县级以上人民政府统计机构", .duty⟩
theorem rule_13b32714f667_46 (e : Evidence) :
    review check_13b32714f667_46 e = outcome check_13b32714f667_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_13b32714f667_46.context = .yes ∧ e.party check_13b32714f667_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13b32714f667_46.action = .yes ∧ qualification check_13b32714f667_46 e = .yes :=
  review_iff check_13b32714f667_46 e
example : tests check_13b32714f667_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十八条（节选）　机动车遇有前方车辆排队等候或者行驶缓慢时，应当停车等候或者依次行驶，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3964195a0ce9_28 : Rule :=
  ⟨"机动车遇有前方车辆排队等候或者行驶缓慢时，", "本分句依上下文确定的适用主体", "", "停车等候或者依次行驶", .duty⟩
theorem rule_3964195a0ce9_28 (e : Evidence) :
    review check_3964195a0ce9_28 e = outcome check_3964195a0ce9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3964195a0ce9_28.context = .yes ∧ e.party check_3964195a0ce9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3964195a0ce9_28.action = .yes ∧ qualification check_3964195a0ce9_28 e = .yes :=
  review_iff check_3964195a0ce9_28 e
example : tests check_3964195a0ce9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第三十八条（节选）　县级以上人民政府食品药品监督管理、质量监督部门实施监督检查时，应当出示行政执法证件，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3d89c95c867_38 : Rule :=
  ⟨"县级以上人民政府食品药品监督管理、质量监督部门实施监督检查时，", "本分句依上下文确定的适用主体", "", "出示行政执法证件", .duty⟩
theorem rule_a3d89c95c867_38 (e : Evidence) :
    review check_a3d89c95c867_38 e = outcome check_a3d89c95c867_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3d89c95c867_38.context = .yes ∧ e.party check_a3d89c95c867_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3d89c95c867_38.action = .yes ∧ qualification check_a3d89c95c867_38 e = .yes :=
  review_iff check_a3d89c95c867_38 e
example : tests check_a3d89c95c867_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第十条（节选）　高速公路建设单位或者设计单位在设计高速公路时应当勘查现场，听取有关单位和群众的意见建议，充分考虑后续铁路、公路、航道、水利、供电、供水、输油、供气、通信等基础设施建设以及交通安全管理和周边群众通行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_36a9e4726305_10 : Rule :=
  ⟨"高速公路建设单位或者设计单位在设计高速公路时", "本分句依上下文确定的适用主体", "", "勘查现场，听取有关单位和群众的意见建议，充分考虑后续铁路、公路、航道、水利、供电、供水、输油、供气、通信等基础设施建设以及交通安全管理和周边群众通行", .duty⟩
theorem rule_36a9e4726305_10 (e : Evidence) :
    review check_36a9e4726305_10 e = outcome check_36a9e4726305_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_36a9e4726305_10.context = .yes ∧ e.party check_36a9e4726305_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36a9e4726305_10.action = .yes ∧ qualification check_36a9e4726305_10 e = .yes :=
  review_iff check_36a9e4726305_10 e
example : tests check_36a9e4726305_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十三条（节选）　禁止履带车辆在黄河堤上通行。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c05832e41427_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "履带车辆在黄河堤上通行", .ban⟩
theorem rule_c05832e41427_13 (e : Evidence) :
    review check_c05832e41427_13 e = outcome check_c05832e41427_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c05832e41427_13.context = .yes ∧ e.party check_c05832e41427_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c05832e41427_13.action = .yes ∧ qualification check_c05832e41427_13 e = .yes :=
  review_iff check_c05832e41427_13 e
example : tests check_c05832e41427_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第二十条（节选）　禁止非管理人员操作黄河涵闸闸门，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c05832e41427_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "非管理人员操作黄河涵闸闸门", .ban⟩
theorem rule_c05832e41427_20 (e : Evidence) :
    review check_c05832e41427_20 e = outcome check_c05832e41427_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c05832e41427_20.context = .yes ∧ e.party check_c05832e41427_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c05832e41427_20.action = .yes ∧ qualification check_c05832e41427_20 e = .yes :=
  review_iff check_c05832e41427_20 e
example : tests check_c05832e41427_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第二十九条（节选）　公安、交通运输等有关部门应当保证防汛车辆优先通行，制止无关人员和非防汛车辆在防汛抢险地段通行，必要时按照防汛指挥机构的决定，依法实施陆地和水面交通管制。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ae42efeacc0d_29 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、交通运输等有关部门", "", "保证防汛车辆优先通行，制止无关人员和非防汛车辆在防汛抢险地段通行，必要时按照防汛指挥机构的决定，依法实施陆地和水面交通管制", .duty⟩
theorem rule_ae42efeacc0d_29 (e : Evidence) :
    review check_ae42efeacc0d_29 e = outcome check_ae42efeacc0d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae42efeacc0d_29.context = .yes ∧ e.party check_ae42efeacc0d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae42efeacc0d_29.action = .yes ∧ qualification check_ae42efeacc0d_29 e = .yes :=
  review_iff check_ae42efeacc0d_29 e
example : tests check_ae42efeacc0d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十七条（节选）　一年内未实施转化的科技成果，可以由成果完成人或者团队通过与单位协商自行转化。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_031ee4911312_27 : Rule :=
  ⟨"一年内未实施转化的科技成果，", "本分句依上下文确定的适用主体", "", "由成果完成人或者团队通过与单位协商自行转化", .choice⟩
theorem rule_031ee4911312_27 (e : Evidence) :
    review check_031ee4911312_27 e = outcome check_031ee4911312_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_031ee4911312_27.context = .yes ∧ e.party check_031ee4911312_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031ee4911312_27.action = .yes ∧ qualification check_031ee4911312_27 e = .yes :=
  review_iff check_031ee4911312_27 e
example : tests check_031ee4911312_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
