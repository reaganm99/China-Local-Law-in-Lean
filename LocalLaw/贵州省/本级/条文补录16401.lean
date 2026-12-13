import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第三十八条（节选）　禁止在校园内、校门口恢复或者建造祠堂、庙宇、坟茔和进行迷信、宗教活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3325c4dc336_38 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在校园内、校门口恢复或者建造祠堂、庙宇、坟茔和进行迷信、宗教活动", .ban⟩
theorem rule_a3325c4dc336_38 (e : Evidence) :
    review check_a3325c4dc336_38 e = outcome check_a3325c4dc336_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3325c4dc336_38.context = .yes ∧ e.party check_a3325c4dc336_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3325c4dc336_38.action = .yes ∧ qualification check_a3325c4dc336_38 e = .yes :=
  review_iff check_a3325c4dc336_38 e
example : tests check_a3325c4dc336_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第十七条（节选）　交通运输主管部门及其综合行政执法机构实施行政处罚，应当合法、全面、客观、公正、及时调查取证。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b9bc408a4d77_17 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构实施行政处罚，", "本分句依上下文确定的适用主体", "", "合法、全面、客观、公正、及时调查取证", .duty⟩
theorem rule_b9bc408a4d77_17 (e : Evidence) :
    review check_b9bc408a4d77_17 e = outcome check_b9bc408a4d77_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9bc408a4d77_17.context = .yes ∧ e.party check_b9bc408a4d77_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9bc408a4d77_17.action = .yes ∧ qualification check_b9bc408a4d77_17 e = .yes :=
  review_iff check_b9bc408a4d77_17 e
example : tests check_b9bc408a4d77_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三十三条（节选）　办理代表建议，应当做到办前沟通，深入了解代表提出建议的背景和要求；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_50fde4d989b9_33 : Rule :=
  ⟨"办理代表建议，", "本分句依上下文确定的适用主体", "", "做到办前沟通，深入了解代表提出建议的背景和要求", .duty⟩
theorem rule_50fde4d989b9_33 (e : Evidence) :
    review check_50fde4d989b9_33 e = outcome check_50fde4d989b9_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_50fde4d989b9_33.context = .yes ∧ e.party check_50fde4d989b9_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50fde4d989b9_33.action = .yes ∧ qualification check_50fde4d989b9_33 e = .yes :=
  review_iff check_50fde4d989b9_33 e
example : tests check_50fde4d989b9_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十四条（节选）　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，全体会议同意，可以暂不交付表决，交专门委员会进一步审议，提出审议报告。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e9648ee3ad4_24 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交专门委员会进一步审议，提出审议报告", .choice⟩
theorem rule_8e9648ee3ad4_24 (e : Evidence) :
    review check_8e9648ee3ad4_24 e = outcome check_8e9648ee3ad4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e9648ee3ad4_24.context = .yes ∧ e.party check_8e9648ee3ad4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e9648ee3ad4_24.action = .yes ∧ qualification check_8e9648ee3ad4_24 e = .yes :=
  review_iff check_8e9648ee3ad4_24 e
example : tests check_8e9648ee3ad4_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第六十五条（节选）　省人民代表大会对属于其职权范围内的事项，认为必要的时候，可以组织关于特定问题的调查委员会，对有关事项进行调查。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_98c09cfc92aa_65 : Rule :=
  ⟨"省人民代表大会对属于其职权范围内的事项，认为必要的时候，", "本分句依上下文确定的适用主体", "", "组织关于特定问题的调查委员会，对有关事项进行调查", .choice⟩
theorem rule_98c09cfc92aa_65 (e : Evidence) :
    review check_98c09cfc92aa_65 e = outcome check_98c09cfc92aa_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_98c09cfc92aa_65.context = .yes ∧ e.party check_98c09cfc92aa_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98c09cfc92aa_65.action = .yes ∧ qualification check_98c09cfc92aa_65 e = .yes :=
  review_iff check_98c09cfc92aa_65 e
example : tests check_98c09cfc92aa_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第十三条（节选）　协商代表应当保守在工资集体协商过程中知悉的商业秘密，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b1ba96c0783_13 : Rule :=
  ⟨"本条适用范围与共同条件", "协商代表", "", "保守在工资集体协商过程中知悉的商业秘密", .duty⟩
theorem rule_4b1ba96c0783_13 (e : Evidence) :
    review check_4b1ba96c0783_13 e = outcome check_4b1ba96c0783_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b1ba96c0783_13.context = .yes ∧ e.party check_4b1ba96c0783_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b1ba96c0783_13.action = .yes ∧ qualification check_4b1ba96c0783_13 e = .yes :=
  review_iff check_4b1ba96c0783_13 e
example : tests check_4b1ba96c0783_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四十一条（节选）　对危急重症的，应当畅通绿色通道。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0eed7c43ff5b_41 : Rule :=
  ⟨"对危急重症的，", "本分句依上下文确定的适用主体", "", "畅通绿色通道", .duty⟩
theorem rule_0eed7c43ff5b_41 (e : Evidence) :
    review check_0eed7c43ff5b_41 e = outcome check_0eed7c43ff5b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_0eed7c43ff5b_41.context = .yes ∧ e.party check_0eed7c43ff5b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0eed7c43ff5b_41.action = .yes ∧ qualification check_0eed7c43ff5b_41 e = .yes :=
  review_iff check_0eed7c43ff5b_41 e
example : tests check_0eed7c43ff5b_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十六条（节选）　不得将农业机械交给无驾驶证或者操作证的人员驾驶或者操作。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ab3ae86e2ad9_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将农业机械交给无驾驶证或者操作证的人员驾驶或者操作", .ban⟩
theorem rule_ab3ae86e2ad9_16 (e : Evidence) :
    review check_ab3ae86e2ad9_16 e = outcome check_ab3ae86e2ad9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab3ae86e2ad9_16.context = .yes ∧ e.party check_ab3ae86e2ad9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab3ae86e2ad9_16.action = .yes ∧ qualification check_ab3ae86e2ad9_16 e = .yes :=
  review_iff check_ab3ae86e2ad9_16 e
example : tests check_ab3ae86e2ad9_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十六条（节选）　禁止在二十二时至次日八时期间，在噪声敏感建筑物集中区域及其附近的街道、广场、公园，使用大音量音响、抽打陀螺、甩响鞭等方式进行文化娱乐、体育健身活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b581e6e7ef0b_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在二十二时至次日八时期间，在噪声敏感建筑物集中区域及其附近的街道、广场、公园，使用大音量音响、抽打陀螺、甩响鞭等方式进行文化娱乐、体育健身活动", .ban⟩
theorem rule_b581e6e7ef0b_26 (e : Evidence) :
    review check_b581e6e7ef0b_26 e = outcome check_b581e6e7ef0b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b581e6e7ef0b_26.context = .yes ∧ e.party check_b581e6e7ef0b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b581e6e7ef0b_26.action = .yes ∧ qualification check_b581e6e7ef0b_26 e = .yes :=
  review_iff check_b581e6e7ef0b_26 e
example : tests check_b581e6e7ef0b_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第三十六条（节选）　发展改革等项目审批部门不得批准相关文件。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af8aece8f9ad_36 : Rule :=
  ⟨"本条适用范围与共同条件", "发展改革等项目审批部门", "", "批准相关文件", .ban⟩
theorem rule_af8aece8f9ad_36 (e : Evidence) :
    review check_af8aece8f9ad_36 e = outcome check_af8aece8f9ad_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_af8aece8f9ad_36.context = .yes ∧ e.party check_af8aece8f9ad_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af8aece8f9ad_36.action = .yes ∧ qualification check_af8aece8f9ad_36 e = .yes :=
  review_iff check_af8aece8f9ad_36 e
example : tests check_af8aece8f9ad_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第七十二条（节选）　经验收仍不具备安全生产条件的，由作出处罚决定的部门依法报请县级以上人民政府按照国务院规定的权限决定关闭，有关部门应当依法吊销其有关证照。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_440172a91365_72 : Rule :=
  ⟨"经验收仍不具备安全生产条件的，由作出处罚决定的部门依法报请县级以上人民政府按照国务院规定的权限决定关闭", "有关部门", "", "依法吊销其有关证照", .duty⟩
theorem rule_440172a91365_72 (e : Evidence) :
    review check_440172a91365_72 e = outcome check_440172a91365_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_72.context = .yes ∧ e.party check_440172a91365_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_72.action = .yes ∧ qualification check_440172a91365_72 e = .yes :=
  review_iff check_440172a91365_72 e
example : tests check_440172a91365_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第五条（节选）　不得涂写刻画；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e270f298d61e_5 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "涂写刻画", .ban⟩
theorem rule_e270f298d61e_5 (e : Evidence) :
    review check_e270f298d61e_5 e = outcome check_e270f298d61e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e270f298d61e_5.context = .yes ∧ e.party check_e270f298d61e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e270f298d61e_5.action = .yes ∧ qualification check_e270f298d61e_5 e = .yes :=
  review_iff check_e270f298d61e_5 e
example : tests check_e270f298d61e_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二条（节选）　本省行政区域内的企业、事业单位、社会团体、民办非企业单位、基金会、律师事务所、会计师事务所等组织和有雇工的个体工商户（以下称用人单位）应当依法参加工伤保险，按照国家规定的费率为本单位全部职工或者雇工（以下称职工）缴纳工伤保险费。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7494040a8b7c_2 : Rule :=
  ⟨"本省行政区域内的企业、事业单位、社会团体、民办非企业单位、基金会、律师事务所、会计师事务所等组织和有雇工的个体工商户（以下称用人单位）", "本分句依上下文确定的适用主体", "", "依法参加工伤保险，按照国家规定的费率为本单位全部职工或者雇工（以下称职工）缴纳工伤保险费", .duty⟩
theorem rule_7494040a8b7c_2 (e : Evidence) :
    review check_7494040a8b7c_2 e = outcome check_7494040a8b7c_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_7494040a8b7c_2.context = .yes ∧ e.party check_7494040a8b7c_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7494040a8b7c_2.action = .yes ∧ qualification check_7494040a8b7c_2 e = .yes :=
  review_iff check_7494040a8b7c_2 e
example : tests check_7494040a8b7c_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第十三条（节选）　各级人民政府及其相关部门承诺的范围可以涉及与特许经营项目有关的土地使用、提供相关基础设施、给予必要的补贴以及控制不必要的重复性竞争项目建设。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68dfe638cb55_13 : Rule :=
  ⟨"各级人民政府及其相关部门承诺的范围", "本分句依上下文确定的适用主体", "", "涉及与特许经营项目有关的土地使用、提供相关基础设施、给予必要的补贴以及控制不必要的重复性竞争项目建设", .choice⟩
theorem rule_68dfe638cb55_13 (e : Evidence) :
    review check_68dfe638cb55_13 e = outcome check_68dfe638cb55_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dfe638cb55_13.context = .yes ∧ e.party check_68dfe638cb55_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dfe638cb55_13.action = .yes ∧ qualification check_68dfe638cb55_13 e = .yes :=
  review_iff check_68dfe638cb55_13 e
example : tests check_68dfe638cb55_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十二条（节选）　禁止任何单位和个人侵占广播电视台（站）的频段、频率，干扰、影响广播电视信号的发射、传送。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_375899f30040_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人侵占广播电视台（站）的频段、频率，干扰、影响广播电视信号的发射、传送", .ban⟩
theorem rule_375899f30040_22 (e : Evidence) :
    review check_375899f30040_22 e = outcome check_375899f30040_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_375899f30040_22.context = .yes ∧ e.party check_375899f30040_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375899f30040_22.action = .yes ∧ qualification check_375899f30040_22 e = .yes :=
  review_iff check_375899f30040_22 e
example : tests check_375899f30040_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第十四条（节选）　列入有条件共享类或者不予共享类的政府数据，应当有法律、行政法规或者国家有关规定作为依据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_edf5d9e01731_14 : Rule :=
  ⟨"列入有条件共享类或者不予共享类的政府数据，", "本分句依上下文确定的适用主体", "", "有法律、行政法规或者国家有关规定作为依据", .duty⟩
theorem rule_edf5d9e01731_14 (e : Evidence) :
    review check_edf5d9e01731_14 e = outcome check_edf5d9e01731_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_edf5d9e01731_14.context = .yes ∧ e.party check_edf5d9e01731_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edf5d9e01731_14.action = .yes ∧ qualification check_edf5d9e01731_14 e = .yes :=
  review_iff check_edf5d9e01731_14 e
example : tests check_edf5d9e01731_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第十四条（节选）　不可移动文物的所有人、使用人或者管理人发生改变的，应当重新签订。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_75e862d2e613_14 : Rule :=
  ⟨"不可移动文物的所有人、使用人或者管理人发生改变的，", "本分句依上下文确定的适用主体", "", "重新签订", .duty⟩
theorem rule_75e862d2e613_14 (e : Evidence) :
    review check_75e862d2e613_14 e = outcome check_75e862d2e613_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_75e862d2e613_14.context = .yes ∧ e.party check_75e862d2e613_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75e862d2e613_14.action = .yes ∧ qualification check_75e862d2e613_14 e = .yes :=
  review_iff check_75e862d2e613_14 e
example : tests check_75e862d2e613_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第十六条（节选）　变更已经批准的修缮方案，必须报原审批的部门批准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_75e862d2e613_16 : Rule :=
  ⟨"变更已经批准的修缮方案，", "本分句依上下文确定的适用主体", "", "报原审批的部门批准", .duty⟩
theorem rule_75e862d2e613_16 (e : Evidence) :
    review check_75e862d2e613_16 e = outcome check_75e862d2e613_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_75e862d2e613_16.context = .yes ∧ e.party check_75e862d2e613_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75e862d2e613_16.action = .yes ∧ qualification check_75e862d2e613_16 e = .yes :=
  review_iff check_75e862d2e613_16 e
example : tests check_75e862d2e613_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第二十一条（节选）　核心区内禁止设置、使用无线电台（站），
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_930d5c4b7697_21 : Rule :=
  ⟨"核心区内", "本分句依上下文确定的适用主体", "", "设置、使用无线电台（站）", .ban⟩
theorem rule_930d5c4b7697_21 (e : Evidence) :
    review check_930d5c4b7697_21 e = outcome check_930d5c4b7697_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_930d5c4b7697_21.context = .yes ∧ e.party check_930d5c4b7697_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930d5c4b7697_21.action = .yes ∧ qualification check_930d5c4b7697_21 e = .yes :=
  review_iff check_930d5c4b7697_21 e
example : tests check_930d5c4b7697_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三条（节选）　未成年人保护工作，应当坚持党委领导、政府主导、部门联动、学校和家庭尽责、社会协同、公众参与、法治保障。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_89d8fa268aac_3 : Rule :=
  ⟨"未成年人保护工作，", "本分句依上下文确定的适用主体", "", "坚持党委领导、政府主导、部门联动、学校和家庭尽责、社会协同、公众参与、法治保障", .duty⟩
theorem rule_89d8fa268aac_3 (e : Evidence) :
    review check_89d8fa268aac_3 e = outcome check_89d8fa268aac_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_3.context = .yes ∧ e.party check_89d8fa268aac_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_3.action = .yes ∧ qualification check_89d8fa268aac_3 e = .yes :=
  review_iff check_89d8fa268aac_3 e
example : tests check_89d8fa268aac_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第七条（节选）　未成年人的检举、控告或者报告，涉及多个单位职责的，由首先接到的单位会同其他单位共同处理，不得相互推诿。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_89d8fa268aac_7 : Rule :=
  ⟨"未成年人的检举、控告或者报告，涉及多个单位职责的，由首先接到的单位会同其他单位共同处理，", "本分句依上下文确定的适用主体", "", "相互推诿", .ban⟩
theorem rule_89d8fa268aac_7 (e : Evidence) :
    review check_89d8fa268aac_7 e = outcome check_89d8fa268aac_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_7.context = .yes ∧ e.party check_89d8fa268aac_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_7.action = .yes ∧ qualification check_89d8fa268aac_7 e = .yes :=
  review_iff check_89d8fa268aac_7 e
example : tests check_89d8fa268aac_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第四十九条（节选）　未成年人的父母或者其他监护人应当关注并及时发现、制止和矫正未成年人不当网络行为。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_89d8fa268aac_49 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "关注并及时发现、制止和矫正未成年人不当网络行为", .duty⟩
theorem rule_89d8fa268aac_49 (e : Evidence) :
    review check_89d8fa268aac_49 e = outcome check_89d8fa268aac_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_49.context = .yes ∧ e.party check_89d8fa268aac_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_49.action = .yes ∧ qualification check_89d8fa268aac_49 e = .yes :=
  review_iff check_89d8fa268aac_49 e
example : tests check_89d8fa268aac_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十二条（节选）　对食品药品安全、产品质量、烟酒销售、彩票销售、文化宣传、网络信息传播以及其他领域侵害未成年人合法权益，涉及公共利益的，人民检察院有权提起公益诉讼。
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_89d8fa268aac_62 : Rule :=
  ⟨"对食品药品安全、产品质量、烟酒销售、彩票销售、文化宣传、网络信息传播以及其他领域侵害未成年人合法权益，涉及公共利益的", "人民检察院", "", "提起公益诉讼", .right⟩
theorem rule_89d8fa268aac_62 (e : Evidence) :
    review check_89d8fa268aac_62 e = outcome check_89d8fa268aac_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_62.context = .yes ∧ e.party check_89d8fa268aac_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_62.action = .yes ∧ qualification check_89d8fa268aac_62 e = .yes :=
  review_iff check_89d8fa268aac_62 e
example : tests check_89d8fa268aac_62 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第十四条（节选）　禁止非医学需要的胎儿性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2cdefc8ea881_14 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_2cdefc8ea881_14 (e : Evidence) :
    review check_2cdefc8ea881_14 e = outcome check_2cdefc8ea881_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cdefc8ea881_14.context = .yes ∧ e.party check_2cdefc8ea881_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cdefc8ea881_14.action = .yes ∧ qualification check_2cdefc8ea881_14 e = .yes :=
  review_iff check_2cdefc8ea881_14 e
example : tests check_2cdefc8ea881_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第六十条（节选）　大型企业向中小民营经济组织采购货物、工程、服务等，应当合理约定付款期限并及时支付账款，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8717252db81a_60 : Rule :=
  ⟨"大型企业向中小民营经济组织采购货物、工程、服务等，", "本分句依上下文确定的适用主体", "", "合理约定付款期限并及时支付账款", .duty⟩
theorem rule_8717252db81a_60 (e : Evidence) :
    review check_8717252db81a_60 e = outcome check_8717252db81a_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_8717252db81a_60.context = .yes ∧ e.party check_8717252db81a_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8717252db81a_60.action = .yes ∧ qualification check_8717252db81a_60 e = .yes :=
  review_iff check_8717252db81a_60 e
example : tests check_8717252db81a_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第十一条（节选）　不得进入气象台站实施影响气象探测工作的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f284913e1242_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "进入气象台站实施影响气象探测工作的活动", .ban⟩
theorem rule_f284913e1242_11 (e : Evidence) :
    review check_f284913e1242_11 e = outcome check_f284913e1242_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f284913e1242_11.context = .yes ∧ e.party check_f284913e1242_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f284913e1242_11.action = .yes ∧ qualification check_f284913e1242_11 e = .yes :=
  review_iff check_f284913e1242_11 e
example : tests check_f284913e1242_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第二十七条（节选）　给献血者健康造成损害的，应当依法赔偿；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc22918bcd9f_27 : Rule :=
  ⟨"给献血者健康造成损害的，", "本分句依上下文确定的适用主体", "", "依法赔偿", .duty⟩
theorem rule_fc22918bcd9f_27 (e : Evidence) :
    review check_fc22918bcd9f_27 e = outcome check_fc22918bcd9f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc22918bcd9f_27.context = .yes ∧ e.party check_fc22918bcd9f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc22918bcd9f_27.action = .yes ∧ qualification check_fc22918bcd9f_27 e = .yes :=
  review_iff check_fc22918bcd9f_27 e
example : tests check_fc22918bcd9f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第二十三条（节选）　用于贸易结算的电话计时计费系统装置、大型衡器、出租车计程计价器、燃油加油机等列入《中华人民共和国强制检定的工作计量器具目录》的强制检定计量器具，必须按照周期检定合格，方能使用。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ecb8dece76b6_23 : Rule :=
  ⟨"用于贸易结算的电话计时计费系统装置、大型衡器、出租车计程计价器、燃油加油机等列入《中华人民共和国强制检定的工作计量器具目录》的强制检定计量器具，", "本分句依上下文确定的适用主体", "", "按照周期检定合格，方能使用", .duty⟩
theorem rule_ecb8dece76b6_23 (e : Evidence) :
    review check_ecb8dece76b6_23 e = outcome check_ecb8dece76b6_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecb8dece76b6_23.context = .yes ∧ e.party check_ecb8dece76b6_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecb8dece76b6_23.action = .yes ∧ qualification check_ecb8dece76b6_23 e = .yes :=
  review_iff check_ecb8dece76b6_23 e
example : tests check_ecb8dece76b6_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第十九条（节选）　规划部门审批城市道路沿线的大型建筑以及其他重大建设项目，应当就是否影响交通安全组织相关部门进行论证。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_38af5d638033_19 : Rule :=
  ⟨"规划部门审批城市道路沿线的大型建筑以及其他重大建设项目，", "本分句依上下文确定的适用主体", "", "就是否影响交通安全组织相关部门进行论证", .duty⟩
theorem rule_38af5d638033_19 (e : Evidence) :
    review check_38af5d638033_19 e = outcome check_38af5d638033_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_19.context = .yes ∧ e.party check_38af5d638033_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_19.action = .yes ∧ qualification check_38af5d638033_19 e = .yes :=
  review_iff check_38af5d638033_19 e
example : tests check_38af5d638033_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第三十条（节选）　机动车遇前方交通阻塞、车辆停车排队等候或者缓慢行驶时，应当停车等候或者依次行驶，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_38af5d638033_30 : Rule :=
  ⟨"机动车遇前方交通阻塞、车辆停车排队等候或者缓慢行驶时，", "本分句依上下文确定的适用主体", "", "停车等候或者依次行驶", .duty⟩
theorem rule_38af5d638033_30 (e : Evidence) :
    review check_38af5d638033_30 e = outcome check_38af5d638033_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_30.context = .yes ∧ e.party check_38af5d638033_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_30.action = .yes ∧ qualification check_38af5d638033_30 e = .yes :=
  review_iff check_38af5d638033_30 e
example : tests check_38af5d638033_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十五条（节选）　禁止食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5c89c2fbe26_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物", .ban⟩
theorem rule_e5c89c2fbe26_25 (e : Evidence) :
    review check_e5c89c2fbe26_25 e = outcome check_e5c89c2fbe26_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5c89c2fbe26_25.context = .yes ∧ e.party check_e5c89c2fbe26_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5c89c2fbe26_25.action = .yes ∧ qualification check_e5c89c2fbe26_25 e = .yes :=
  review_iff check_e5c89c2fbe26_25 e
example : tests check_e5c89c2fbe26_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第三十四条（节选）　禁止在风景名胜区内擅自设置、张贴商业广告，占道或者乱设摊点，举办大型游乐等活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5398ec2875e1_34 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在风景名胜区内擅自设置、张贴商业广告，占道或者乱设摊点，举办大型游乐等活动", .ban⟩
theorem rule_5398ec2875e1_34 (e : Evidence) :
    review check_5398ec2875e1_34 e = outcome check_5398ec2875e1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5398ec2875e1_34.context = .yes ∧ e.party check_5398ec2875e1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5398ec2875e1_34.action = .yes ∧ qualification check_5398ec2875e1_34 e = .yes :=
  review_iff check_5398ec2875e1_34 e
example : tests check_5398ec2875e1_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十四条（节选）　实施高新技术产业发展项目和高新技术企业新建的用于高新技术产业的生产经营用房，可以免缴城市基础设施配套费。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bb0aaecca007_14 : Rule :=
  ⟨"实施高新技术产业发展项目和高新技术企业新建的用于高新技术产业的生产经营用房，", "本分句依上下文确定的适用主体", "", "免缴城市基础设施配套费", .choice⟩
theorem rule_bb0aaecca007_14 (e : Evidence) :
    review check_bb0aaecca007_14 e = outcome check_bb0aaecca007_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb0aaecca007_14.context = .yes ∧ e.party check_bb0aaecca007_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb0aaecca007_14.action = .yes ∧ qualification check_bb0aaecca007_14 e = .yes :=
  review_iff check_bb0aaecca007_14 e
example : tests check_bb0aaecca007_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十条（节选）　禁止损坏、擅自移动、涂改、遮挡高速公路附属设施或者利用高速公路附属设施架设管道、悬挂物品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_286b61528f3a_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "损坏、擅自移动、涂改、遮挡高速公路附属设施或者利用高速公路附属设施架设管道、悬挂物品", .ban⟩
theorem rule_286b61528f3a_30 (e : Evidence) :
    review check_286b61528f3a_30 e = outcome check_286b61528f3a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_286b61528f3a_30.context = .yes ∧ e.party check_286b61528f3a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_286b61528f3a_30.action = .yes ∧ qualification check_286b61528f3a_30 e = .yes :=
  review_iff check_286b61528f3a_30 e
example : tests check_286b61528f3a_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
