import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第六十六条（节选）　尚未构成犯罪的，除依照本条例第五十七条、第五十八条、第五十九条、第六十条、第六十一条、第六十二条的规定追究法律责任外，林业和草原主管部门可以责令责任人补种树木，恢复植被。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_53829ec33b70_66 : Rule :=
  ⟨"尚未构成犯罪的，除依照本条例第五十七条、第五十八条、第五十九条、第六十条、第六十一条、第六十二条的规定追究法律责任外", "林业和草原主管部门", "", "责令责任人补种树木，恢复植被", .choice⟩
theorem rule_53829ec33b70_66 (e : Evidence) :
    review check_53829ec33b70_66 e = outcome check_53829ec33b70_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_66.context = .yes ∧ e.party check_53829ec33b70_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_66.action = .yes ∧ qualification check_53829ec33b70_66 e = .yes :=
  review_iff check_53829ec33b70_66 e
example : tests check_53829ec33b70_66 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第十条（节选）　未经医师执业注册，不得从事中医医疗活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d4b8ae194634_10 : Rule :=
  ⟨"未经医师执业注册，", "本分句依上下文确定的适用主体", "", "从事中医医疗活动", .ban⟩
theorem rule_d4b8ae194634_10 (e : Evidence) :
    review check_d4b8ae194634_10 e = outcome check_d4b8ae194634_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b8ae194634_10.context = .yes ∧ e.party check_d4b8ae194634_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b8ae194634_10.action = .yes ∧ qualification check_d4b8ae194634_10 e = .yes :=
  review_iff check_d4b8ae194634_10 e
example : tests check_d4b8ae194634_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
原文节选
第十二条（节选）　应当采取多种方式经常听取省人大代表和人民群众对履职的意见，自觉接受监督。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2301ab315eea_12 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "采取多种方式经常听取省人大代表和人民群众对履职的意见，自觉接受监督", .duty⟩
theorem rule_2301ab315eea_12 (e : Evidence) :
    review check_2301ab315eea_12 e = outcome check_2301ab315eea_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2301ab315eea_12.context = .yes ∧ e.party check_2301ab315eea_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2301ab315eea_12.action = .yes ∧ qualification check_2301ab315eea_12 e = .yes :=
  review_iff check_2301ab315eea_12 e
example : tests check_2301ab315eea_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第五十二条（节选）　任何个人和组织不得窃取或者以其他非法方式获取个人信息，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c9b994ca9f88_52 : Rule :=
  ⟨"本条适用范围与共同条件", "任何个人和组织", "", "窃取或者以其他非法方式获取个人信息", .ban⟩
theorem rule_c9b994ca9f88_52 (e : Evidence) :
    review check_c9b994ca9f88_52 e = outcome check_c9b994ca9f88_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9b994ca9f88_52.context = .yes ∧ e.party check_c9b994ca9f88_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9b994ca9f88_52.action = .yes ∧ qualification check_c9b994ca9f88_52 e = .yes :=
  review_iff check_c9b994ca9f88_52 e
example : tests check_c9b994ca9f88_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第五十三条（节选）　对网信部门和有关部门依法实施的监督检查，应当予以配合；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c9b994ca9f88_53 : Rule :=
  ⟨"对网信部门和有关部门依法实施的监督检查，", "本分句依上下文确定的适用主体", "", "予以配合", .duty⟩
theorem rule_c9b994ca9f88_53 (e : Evidence) :
    review check_c9b994ca9f88_53 e = outcome check_c9b994ca9f88_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9b994ca9f88_53.context = .yes ∧ e.party check_c9b994ca9f88_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9b994ca9f88_53.action = .yes ∧ qualification check_c9b994ca9f88_53 e = .yes :=
  review_iff check_c9b994ca9f88_53 e
example : tests check_c9b994ca9f88_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第四条（节选）　未建立集体经济组织的村，可以由村民委员会行使集体资产的管理职能。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_42084d06dd79_4 : Rule :=
  ⟨"未建立集体经济组织的村，", "本分句依上下文确定的适用主体", "", "由村民委员会行使集体资产的管理职能", .choice⟩
theorem rule_42084d06dd79_4 (e : Evidence) :
    review check_42084d06dd79_4 e = outcome check_42084d06dd79_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_42084d06dd79_4.context = .yes ∧ e.party check_42084d06dd79_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42084d06dd79_4.action = .yes ∧ qualification check_42084d06dd79_4 e = .yes :=
  review_iff check_42084d06dd79_4 e
example : tests check_42084d06dd79_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第八条（节选）　农村集体经济组织所有的集体资产受法律保护，禁止任何单位和个人侵占、哄抢、挪用、私分、损坏、挥霍浪费或者非法查封、扣押、冻结、没收、平调农村集体资产，以及非法用农村集体资产进行担保。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_42084d06dd79_8 : Rule :=
  ⟨"农村集体经济组织所有的集体资产受法律保护，", "本分句依上下文确定的适用主体", "", "任何单位和个人侵占、哄抢、挪用、私分、损坏、挥霍浪费或者非法查封、扣押、冻结、没收、平调农村集体资产，以及非法用农村集体资产进行担保", .ban⟩
theorem rule_42084d06dd79_8 (e : Evidence) :
    review check_42084d06dd79_8 e = outcome check_42084d06dd79_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_42084d06dd79_8.context = .yes ∧ e.party check_42084d06dd79_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42084d06dd79_8.action = .yes ∧ qualification check_42084d06dd79_8 e = .yes :=
  review_iff check_42084d06dd79_8 e
example : tests check_42084d06dd79_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第四十五条（节选）　制止无效的，应当报告公安机关依法处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fe38963de0b1_45 : Rule :=
  ⟨"制止无效的，", "本分句依上下文确定的适用主体", "", "报告公安机关依法处理", .duty⟩
theorem rule_fe38963de0b1_45 (e : Evidence) :
    review check_fe38963de0b1_45 e = outcome check_fe38963de0b1_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe38963de0b1_45.context = .yes ∧ e.party check_fe38963de0b1_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe38963de0b1_45.action = .yes ∧ qualification check_fe38963de0b1_45 e = .yes :=
  review_iff check_fe38963de0b1_45 e
example : tests check_fe38963de0b1_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第二十二条（节选）　间歇性精神病患者，应当进行选民登记。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8cc259167bfe_22 : Rule :=
  ⟨"间歇性精神病患者，", "本分句依上下文确定的适用主体", "", "进行选民登记", .duty⟩
theorem rule_8cc259167bfe_22 (e : Evidence) :
    review check_8cc259167bfe_22 e = outcome check_8cc259167bfe_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc259167bfe_22.context = .yes ∧ e.party check_8cc259167bfe_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc259167bfe_22.action = .yes ∧ qualification check_8cc259167bfe_22 e = .yes :=
  review_iff check_8cc259167bfe_22 e
example : tests check_8cc259167bfe_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十六条（节选）　对于无民事行为能力和限制民事行为能力的受害人应当安排适合其年龄、智力、心理的照顾。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5afa12e380ba_36 : Rule :=
  ⟨"对于无民事行为能力和限制民事行为能力的受害人", "本分句依上下文确定的适用主体", "", "安排适合其年龄、智力、心理的照顾", .duty⟩
theorem rule_5afa12e380ba_36 (e : Evidence) :
    review check_5afa12e380ba_36 e = outcome check_5afa12e380ba_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5afa12e380ba_36.context = .yes ∧ e.party check_5afa12e380ba_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5afa12e380ba_36.action = .yes ∧ qualification check_5afa12e380ba_36 e = .yes :=
  review_iff check_5afa12e380ba_36 e
example : tests check_5afa12e380ba_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第二十九条（节选）　严禁通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行防治污染设施等逃避监管的方式排放污染物，防止造成地下水污染。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_128de23a49b2_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行防治污染设施等逃避监管的方式排放污染物，防止造成地下水污染", .ban⟩
theorem rule_128de23a49b2_29 (e : Evidence) :
    review check_128de23a49b2_29 e = outcome check_128de23a49b2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_128de23a49b2_29.context = .yes ∧ e.party check_128de23a49b2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_128de23a49b2_29.action = .yes ∧ qualification check_128de23a49b2_29 e = .yes :=
  review_iff check_128de23a49b2_29 e
example : tests check_128de23a49b2_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三十三条（节选）　探矿权人提交评审、认定的地质勘查成果资料，任何单位和个人都有妥善保管和保密义务，不得擅自向外借阅、复制、倒卖和用于提供咨询服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_edd9a7f1d50c_33 : Rule :=
  ⟨"探矿权人提交评审、认定的地质勘查成果资料，任何单位和个人都有妥善保管和保密义务，", "本分句依上下文确定的适用主体", "", "擅自向外借阅、复制、倒卖和用于提供咨询服务", .ban⟩
theorem rule_edd9a7f1d50c_33 (e : Evidence) :
    review check_edd9a7f1d50c_33 e = outcome check_edd9a7f1d50c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_edd9a7f1d50c_33.context = .yes ∧ e.party check_edd9a7f1d50c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edd9a7f1d50c_33.action = .yes ∧ qualification check_edd9a7f1d50c_33 e = .yes :=
  review_iff check_edd9a7f1d50c_33 e
example : tests check_edd9a7f1d50c_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十六条（节选）　村民在乡、村庄规划区内自己原有的宅基地上建设住宅，不得超出原有宅基地四至范围，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0713ee63705a_56 : Rule :=
  ⟨"村民在乡、村庄规划区内自己原有的宅基地上建设住宅，", "本分句依上下文确定的适用主体", "", "超出原有宅基地四至范围", .ban⟩
theorem rule_0713ee63705a_56 (e : Evidence) :
    review check_0713ee63705a_56 e = outcome check_0713ee63705a_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_0713ee63705a_56.context = .yes ∧ e.party check_0713ee63705a_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0713ee63705a_56.action = .yes ∧ qualification check_0713ee63705a_56 e = .yes :=
  review_iff check_0713ee63705a_56 e
example : tests check_0713ee63705a_56 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第六十八条（节选）　因修改修建性详细规划、建设工程设计方案的总平面图给利害关系人合法权益造成损失的，应当依法给予补偿。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0713ee63705a_68 : Rule :=
  ⟨"因修改修建性详细规划、建设工程设计方案的总平面图给利害关系人合法权益造成损失的，", "本分句依上下文确定的适用主体", "", "依法给予补偿", .duty⟩
theorem rule_0713ee63705a_68 (e : Evidence) :
    review check_0713ee63705a_68 e = outcome check_0713ee63705a_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_0713ee63705a_68.context = .yes ∧ e.party check_0713ee63705a_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0713ee63705a_68.action = .yes ∧ qualification check_0713ee63705a_68 e = .yes :=
  review_iff check_0713ee63705a_68 e
example : tests check_0713ee63705a_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第十二条（节选）　基本农田保护区经依法划定后，任何单位和个人不得改变或者占用，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_701435618c7e_12 : Rule :=
  ⟨"基本农田保护区经依法划定后", "任何单位和个人", "", "改变或者占用", .ban⟩
theorem rule_701435618c7e_12 (e : Evidence) :
    review check_701435618c7e_12 e = outcome check_701435618c7e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_701435618c7e_12.context = .yes ∧ e.party check_701435618c7e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_701435618c7e_12.action = .yes ∧ qualification check_701435618c7e_12 e = .yes :=
  review_iff check_701435618c7e_12 e
example : tests check_701435618c7e_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十条（节选）　公安机关对符合刑事和解条件的刑事案件和可以调解的治安案件，
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e8c1c5396bf2_40 : Rule :=
  ⟨"公安机关对符合刑事和解条件的刑事案件和", "本分句依上下文确定的适用主体", "", "调解的治安案件", .choice⟩
theorem rule_e8c1c5396bf2_40 (e : Evidence) :
    review check_e8c1c5396bf2_40 e = outcome check_e8c1c5396bf2_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8c1c5396bf2_40.context = .yes ∧ e.party check_e8c1c5396bf2_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8c1c5396bf2_40.action = .yes ∧ qualification check_e8c1c5396bf2_40 e = .yes :=
  review_iff check_e8c1c5396bf2_40 e
example : tests check_e8c1c5396bf2_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第二十四条（节选）　在集体经济组织中，以家庭为单位分配的财产，妇女享有同男性同等的占有、使用、收益和处分的权利，其他家庭成员不得以任何理由加以限制或者剥夺。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_efb3addc320f_24 : Rule :=
  ⟨"在集体经济组织中，以家庭为单位分配的财产，妇女享有同男性同等的占有、使用、收益和处分的权利，其他家庭成员", "本分句依上下文确定的适用主体", "", "以任何理由加以限制或者剥夺", .ban⟩
theorem rule_efb3addc320f_24 (e : Evidence) :
    review check_efb3addc320f_24 e = outcome check_efb3addc320f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_efb3addc320f_24.context = .yes ∧ e.party check_efb3addc320f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efb3addc320f_24.action = .yes ∧ qualification check_efb3addc320f_24 e = .yes :=
  review_iff check_efb3addc320f_24 e
example : tests check_efb3addc320f_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第三十条（节选）　县级以上人民政府劳动行政部门与同级工会及企业方面代表应当共同建立劳动关系三方协商机制，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3679e52960b_30 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府劳动行政部门与同级工会及企业方面代表", "", "共同建立劳动关系三方协商机制", .duty⟩
theorem rule_a3679e52960b_30 (e : Evidence) :
    review check_a3679e52960b_30 e = outcome check_a3679e52960b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3679e52960b_30.context = .yes ∧ e.party check_a3679e52960b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3679e52960b_30.action = .yes ∧ qualification check_a3679e52960b_30 e = .yes :=
  review_iff check_a3679e52960b_30 e
example : tests check_a3679e52960b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第五十一条（节选）　残疾人持《中华人民共和国残疾人证》可以免费进入公园、动物园、植物园、博物馆、纪念馆、科技馆、美术馆、图书馆、展览馆、体育场（馆）、文化体育活动中心等公共文化、体育场所和旅游景区。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cfdf99c13294_51 : Rule :=
  ⟨"残疾人持《中华人民共和国残疾人证》", "本分句依上下文确定的适用主体", "", "免费进入公园、动物园、植物园、博物馆、纪念馆、科技馆、美术馆、图书馆、展览馆、体育场（馆）、文化体育活动中心等公共文化、体育场所和旅游景区", .choice⟩
theorem rule_cfdf99c13294_51 (e : Evidence) :
    review check_cfdf99c13294_51 e = outcome check_cfdf99c13294_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdf99c13294_51.context = .yes ∧ e.party check_cfdf99c13294_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdf99c13294_51.action = .yes ∧ qualification check_cfdf99c13294_51 e = .yes :=
  review_iff check_cfdf99c13294_51 e
example : tests check_cfdf99c13294_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第十五条（节选）　劳动行政主管部门应加强监督，必要时可以委托专门机构进行检测、检验。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c27ae4528192_15 : Rule :=
  ⟨"劳动行政主管部门应加强监督，必要时", "本分句依上下文确定的适用主体", "", "委托专门机构进行检测、检验", .choice⟩
theorem rule_c27ae4528192_15 (e : Evidence) :
    review check_c27ae4528192_15 e = outcome check_c27ae4528192_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c27ae4528192_15.context = .yes ∧ e.party check_c27ae4528192_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c27ae4528192_15.action = .yes ∧ qualification check_c27ae4528192_15 e = .yes :=
  review_iff check_c27ae4528192_15 e
example : tests check_c27ae4528192_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十六条（节选）　遇有交通管制、交通阻塞等情形时，在交通警察指挥下，其他车辆可以借用公交专用车道通行。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_50416c5d08e1_26 : Rule :=
  ⟨"遇有交通管制、交通阻塞等情形时，在交通警察指挥下，其他车辆", "本分句依上下文确定的适用主体", "", "借用公交专用车道通行", .choice⟩
theorem rule_50416c5d08e1_26 (e : Evidence) :
    review check_50416c5d08e1_26 e = outcome check_50416c5d08e1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_26.context = .yes ∧ e.party check_50416c5d08e1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_26.action = .yes ∧ qualification check_50416c5d08e1_26 e = .yes :=
  review_iff check_50416c5d08e1_26 e
example : tests check_50416c5d08e1_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十一条（节选）　对发生人身伤亡交通事故负有同等以上责任尚不构成犯罪的机动车驾驶人，交通事故发生地公安机关交通管理部门依法处理后，应当组织其进行为期两日的道路交通安全法律、法规和相关知识的学习。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_50416c5d08e1_51 : Rule :=
  ⟨"对发生人身伤亡交通事故负有同等以上责任尚不构成犯罪的机动车驾驶人，交通事故发生地公安机关交通管理部门依法处理后，", "本分句依上下文确定的适用主体", "", "组织其进行为期两日的道路交通安全法律、法规和相关知识的学习", .duty⟩
theorem rule_50416c5d08e1_51 (e : Evidence) :
    review check_50416c5d08e1_51 e = outcome check_50416c5d08e1_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_51.context = .yes ∧ e.party check_50416c5d08e1_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_51.action = .yes ∧ qualification check_50416c5d08e1_51 e = .yes :=
  review_iff check_50416c5d08e1_51 e
example : tests check_50416c5d08e1_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第三十八条（节选）　有条件的景区应当配备专门的医疗和救援人员。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2d6edecef1c_38 : Rule :=
  ⟨"有条件的景区", "本分句依上下文确定的适用主体", "", "配备专门的医疗和救援人员", .duty⟩
theorem rule_a2d6edecef1c_38 (e : Evidence) :
    review check_a2d6edecef1c_38 e = outcome check_a2d6edecef1c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2d6edecef1c_38.context = .yes ∧ e.party check_a2d6edecef1c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2d6edecef1c_38.action = .yes ∧ qualification check_a2d6edecef1c_38 e = .yes :=
  review_iff check_a2d6edecef1c_38 e
example : tests check_a2d6edecef1c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第二十六条（节选）　依法行使监督管理职权的部门及其工作人员不得干涉机动车所有人或者使用人选择排放检验机构和维修单位，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a72f1bb9e6b2_26 : Rule :=
  ⟨"本条适用范围与共同条件", "依法行使监督管理职权的部门及其工作人员", "", "干涉机动车所有人或者使用人选择排放检验机构和维修单位", .ban⟩
theorem rule_a72f1bb9e6b2_26 (e : Evidence) :
    review check_a72f1bb9e6b2_26 e = outcome check_a72f1bb9e6b2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a72f1bb9e6b2_26.context = .yes ∧ e.party check_a72f1bb9e6b2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a72f1bb9e6b2_26.action = .yes ∧ qualification check_a72f1bb9e6b2_26 e = .yes :=
  review_iff check_a72f1bb9e6b2_26 e
example : tests check_a72f1bb9e6b2_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十九条（节选）　同一候选人如果高职务未能当选，应当把高职务得票计入低职务得票中。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_861609c9625e_29 : Rule :=
  ⟨"同一候选人如果高职务未能当选，", "本分句依上下文确定的适用主体", "", "把高职务得票计入低职务得票中", .duty⟩
theorem rule_861609c9625e_29 (e : Evidence) :
    review check_861609c9625e_29 e = outcome check_861609c9625e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_861609c9625e_29.context = .yes ∧ e.party check_861609c9625e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861609c9625e_29.action = .yes ∧ qualification check_861609c9625e_29 e = .yes :=
  review_iff check_861609c9625e_29 e
example : tests check_861609c9625e_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第三十四条（节选）　禁止任何单位和个人采用技术手段进行胎儿性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78aeaaba71f9_34 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人采用技术手段进行胎儿性别鉴定", .ban⟩
theorem rule_78aeaaba71f9_34 (e : Evidence) :
    review check_78aeaaba71f9_34 e = outcome check_78aeaaba71f9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_78aeaaba71f9_34.context = .yes ∧ e.party check_78aeaaba71f9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78aeaaba71f9_34.action = .yes ∧ qualification check_78aeaaba71f9_34 e = .yes :=
  review_iff check_78aeaaba71f9_34 e
example : tests check_78aeaaba71f9_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第十九条（节选）　法律援助机构收到人民法院、人民检察院、公安机关通知后，对可能被判处无期徒刑、死刑的人，以及死刑复核案件的被告人，应当指派具有三年以上刑事辩护执业经历的律师担任辩护人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78fa0e06bc4f_19 : Rule :=
  ⟨"法律援助机构收到人民法院、人民检察院、公安机关通知后，对可能被判处无期徒刑、死刑的人，以及死刑复核案件的被告人，", "本分句依上下文确定的适用主体", "", "指派具有三年以上刑事辩护执业经历的律师担任辩护人", .duty⟩
theorem rule_78fa0e06bc4f_19 (e : Evidence) :
    review check_78fa0e06bc4f_19 e = outcome check_78fa0e06bc4f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_78fa0e06bc4f_19.context = .yes ∧ e.party check_78fa0e06bc4f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78fa0e06bc4f_19.action = .yes ∧ qualification check_78fa0e06bc4f_19 e = .yes :=
  review_iff check_78fa0e06bc4f_19 e
example : tests check_78fa0e06bc4f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第三十七条（节选）　受援人应当协助、配合法律援助人员开展法律援助工作，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78fa0e06bc4f_37 : Rule :=
  ⟨"受援人", "本分句依上下文确定的适用主体", "", "协助、配合法律援助人员开展法律援助工作", .duty⟩
theorem rule_78fa0e06bc4f_37 (e : Evidence) :
    review check_78fa0e06bc4f_37 e = outcome check_78fa0e06bc4f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_78fa0e06bc4f_37.context = .yes ∧ e.party check_78fa0e06bc4f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78fa0e06bc4f_37.action = .yes ∧ qualification check_78fa0e06bc4f_37 e = .yes :=
  review_iff check_78fa0e06bc4f_37 e
example : tests check_78fa0e06bc4f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第四十一条（节选）　任何单位和个人不得损毁或者擅自移动永久性测量标志，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd176c1254da_41 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "损毁或者擅自移动永久性测量标志", .ban⟩
theorem rule_cd176c1254da_41 (e : Evidence) :
    review check_cd176c1254da_41 e = outcome check_cd176c1254da_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd176c1254da_41.context = .yes ∧ e.party check_cd176c1254da_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd176c1254da_41.action = .yes ∧ qualification check_cd176c1254da_41 e = .yes :=
  review_iff check_cd176c1254da_41 e
example : tests check_cd176c1254da_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第三十五条（节选）　禁止养殖、销售未经国家批准的外来水生物种。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_02a90266dee8_35 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "养殖、销售未经国家批准的外来水生物种", .ban⟩
theorem rule_02a90266dee8_35 (e : Evidence) :
    review check_02a90266dee8_35 e = outcome check_02a90266dee8_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_02a90266dee8_35.context = .yes ∧ e.party check_02a90266dee8_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02a90266dee8_35.action = .yes ∧ qualification check_02a90266dee8_35 e = .yes :=
  review_iff check_02a90266dee8_35 e
example : tests check_02a90266dee8_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十四条（节选）　禁止违反全省港口布局规划设置港口；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eec7fa385f1c_14 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反全省港口布局规划设置港口", .ban⟩
theorem rule_eec7fa385f1c_14 (e : Evidence) :
    review check_eec7fa385f1c_14 e = outcome check_eec7fa385f1c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_eec7fa385f1c_14.context = .yes ∧ e.party check_eec7fa385f1c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eec7fa385f1c_14.action = .yes ∧ qualification check_eec7fa385f1c_14 e = .yes :=
  review_iff check_eec7fa385f1c_14 e
example : tests check_eec7fa385f1c_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第六十一条（节选）　禁止在港口水域内从事养殖、种植活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eec7fa385f1c_61 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在港口水域内从事养殖、种植活动", .ban⟩
theorem rule_eec7fa385f1c_61 (e : Evidence) :
    review check_eec7fa385f1c_61 e = outcome check_eec7fa385f1c_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_eec7fa385f1c_61.context = .yes ∧ e.party check_eec7fa385f1c_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eec7fa385f1c_61.action = .yes ∧ qualification check_eec7fa385f1c_61 e = .yes :=
  review_iff check_eec7fa385f1c_61 e
example : tests check_eec7fa385f1c_61 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第五十二条（节选）　未完成整治任务的，纳入以地区为单位的文明创建负面清单管理，不得参加以地区为单位的平安建设等评比表彰活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4797477adf6c_52 : Rule :=
  ⟨"未完成整治任务的，纳入以地区为单位的文明创建负面清单管理，", "本分句依上下文确定的适用主体", "", "参加以地区为单位的平安建设等评比表彰活动", .ban⟩
theorem rule_4797477adf6c_52 (e : Evidence) :
    review check_4797477adf6c_52 e = outcome check_4797477adf6c_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_52.context = .yes ∧ e.party check_4797477adf6c_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_52.action = .yes ∧ qualification check_4797477adf6c_52 e = .yes :=
  review_iff check_4797477adf6c_52 e
example : tests check_4797477adf6c_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第三十三条（节选）　禁止生产经营假、劣和销售超过质量保证期的农作物种子。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_072129e34398_33 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产经营假、劣和销售超过质量保证期的农作物种子", .ban⟩
theorem rule_072129e34398_33 (e : Evidence) :
    review check_072129e34398_33 e = outcome check_072129e34398_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_072129e34398_33.context = .yes ∧ e.party check_072129e34398_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_072129e34398_33.action = .yes ∧ qualification check_072129e34398_33 e = .yes :=
  review_iff check_072129e34398_33 e
example : tests check_072129e34398_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第三十八条（节选）　禁止生产经营假、劣林木种子。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_072129e34398_38 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产经营假、劣林木种子", .ban⟩
theorem rule_072129e34398_38 (e : Evidence) :
    review check_072129e34398_38 e = outcome check_072129e34398_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_072129e34398_38.context = .yes ∧ e.party check_072129e34398_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_072129e34398_38.action = .yes ∧ qualification check_072129e34398_38 e = .yes :=
  review_iff check_072129e34398_38 e
example : tests check_072129e34398_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第四十二条（节选）　任免机关或者监察机关依法作出处分决定的，应当将处理结果反馈提出建议的统计机构。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_874a5b5acecb_42 : Rule :=
  ⟨"任免机关或者监察机关依法作出处分决定的，", "本分句依上下文确定的适用主体", "", "将处理结果反馈提出建议的统计机构", .duty⟩
theorem rule_874a5b5acecb_42 (e : Evidence) :
    review check_874a5b5acecb_42 e = outcome check_874a5b5acecb_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_874a5b5acecb_42.context = .yes ∧ e.party check_874a5b5acecb_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_874a5b5acecb_42.action = .yes ∧ qualification check_874a5b5acecb_42 e = .yes :=
  review_iff check_874a5b5acecb_42 e
example : tests check_874a5b5acecb_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十九条（节选）　不得利用异物增大商品的量值或者以其它方法改变商品量值，损害用户、消费者的利益。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e319d6a5d829_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用异物增大商品的量值或者以其它方法改变商品量值，损害用户、消费者的利益", .ban⟩
theorem rule_e319d6a5d829_29 (e : Evidence) :
    review check_e319d6a5d829_29 e = outcome check_e319d6a5d829_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e319d6a5d829_29.context = .yes ∧ e.party check_e319d6a5d829_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e319d6a5d829_29.action = .yes ∧ qualification check_e319d6a5d829_29 e = .yes :=
  review_iff check_e319d6a5d829_29 e
example : tests check_e319d6a5d829_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第十七条（节选）　稽察特派员发现被稽察单位的行为有可能危及建设项目工程安全、造成国有资产损失或者侵害国有资产所有者权益以及认为需要立即报告的紧急情况，应当经稽察特派员办公室及时向省人民政府专项报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a0af615bae36_17 : Rule :=
  ⟨"稽察特派员发现被稽察单位的行为有可能危及建设项目工程安全、造成国有资产损失或者侵害国有资产所有者权益以及认为需要立即报告的紧急情况，", "本分句依上下文确定的适用主体", "", "经稽察特派员办公室及时向省人民政府专项报告", .duty⟩
theorem rule_a0af615bae36_17 (e : Evidence) :
    review check_a0af615bae36_17 e = outcome check_a0af615bae36_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0af615bae36_17.context = .yes ∧ e.party check_a0af615bae36_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0af615bae36_17.action = .yes ∧ qualification check_a0af615bae36_17 e = .yes :=
  review_iff check_a0af615bae36_17 e
example : tests check_a0af615bae36_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第二十四条（节选）　长城面临突发严重危险但是暂时不能进行彻底修缮时，长城所在地县级以上人民政府及其文物主管部门应当对长城采取具有可逆性的临时加固措施，避免险情扩大，并及时补办审批手续。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef59704e481b_24 : Rule :=
  ⟨"长城面临突发严重危险但是暂时不能进行彻底修缮时", "长城所在地县级以上人民政府及其文物主管部门", "", "对长城采取具有可逆性的临时加固措施，避免险情扩大，并及时补办审批手续", .duty⟩
theorem rule_ef59704e481b_24 (e : Evidence) :
    review check_ef59704e481b_24 e = outcome check_ef59704e481b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef59704e481b_24.context = .yes ∧ e.party check_ef59704e481b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef59704e481b_24.action = .yes ∧ qualification check_ef59704e481b_24 e = .yes :=
  review_iff check_ef59704e481b_24 e
example : tests check_ef59704e481b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第三十三条（节选）　临震应急期一般为十日，必要时可以延长十日。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_61f683a2d737_33 : Rule :=
  ⟨"临震应急期一般为十日，必要时", "本分句依上下文确定的适用主体", "", "延长十日", .choice⟩
theorem rule_61f683a2d737_33 (e : Evidence) :
    review check_61f683a2d737_33 e = outcome check_61f683a2d737_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_61f683a2d737_33.context = .yes ∧ e.party check_61f683a2d737_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61f683a2d737_33.action = .yes ∧ qualification check_61f683a2d737_33 e = .yes :=
  review_iff check_61f683a2d737_33 e
example : tests check_61f683a2d737_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第三十二条（节选）　任何单位和个人不得圈占摄影、摄像位置，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f177ee929501_32 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "圈占摄影、摄像位置", .ban⟩
theorem rule_f177ee929501_32 (e : Evidence) :
    review check_f177ee929501_32 e = outcome check_f177ee929501_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f177ee929501_32.context = .yes ∧ e.party check_f177ee929501_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f177ee929501_32.action = .yes ∧ qualification check_f177ee929501_32 e = .yes :=
  review_iff check_f177ee929501_32 e
example : tests check_f177ee929501_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第四十四条（节选）　企业事业单位应当制定突发环境事件应急预案，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_907bf1a50a3d_44 : Rule :=
  ⟨"本条适用范围与共同条件", "企业事业单位", "", "制定突发环境事件应急预案", .duty⟩
theorem rule_907bf1a50a3d_44 (e : Evidence) :
    review check_907bf1a50a3d_44 e = outcome check_907bf1a50a3d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_907bf1a50a3d_44.context = .yes ∧ e.party check_907bf1a50a3d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_907bf1a50a3d_44.action = .yes ∧ qualification check_907bf1a50a3d_44 e = .yes :=
  review_iff check_907bf1a50a3d_44 e
example : tests check_907bf1a50a3d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
