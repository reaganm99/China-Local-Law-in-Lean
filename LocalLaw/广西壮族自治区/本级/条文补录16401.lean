import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十四条（节选）　产业用地规模按“总量控制，只增不减”的原则实施严格控制，禁止利用产业用地进行房地产开发。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c0adb6b0108b_54 : Rule :=
  ⟨"产业用地规模按“总量控制，只增不减”的原则实施严格控制，", "本分句依上下文确定的适用主体", "", "利用产业用地进行房地产开发", .ban⟩
theorem rule_c0adb6b0108b_54 (e : Evidence) :
    review check_c0adb6b0108b_54 e = outcome check_c0adb6b0108b_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_54.context = .yes ∧ e.party check_c0adb6b0108b_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_54.action = .yes ∧ qualification check_c0adb6b0108b_54 e = .yes :=
  review_iff check_c0adb6b0108b_54 e
example : tests check_c0adb6b0108b_54 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当加强专利应用工作,支持符合国家和自治区产业政策、技术水平高、市场前景好的专利技术项目，对拥有专利技术的项目在同等条件下优先实施;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eff5ff5e8164_13 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "加强专利应用工作,支持符合国家和自治区产业政策、技术水平高、市场前景好的专利技术项目，对拥有专利技术的项目在同等条件下优先实施", .duty⟩
theorem rule_eff5ff5e8164_13 (e : Evidence) :
    review check_eff5ff5e8164_13 e = outcome check_eff5ff5e8164_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_eff5ff5e8164_13.context = .yes ∧ e.party check_eff5ff5e8164_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eff5ff5e8164_13.action = .yes ∧ qualification check_eff5ff5e8164_13 e = .yes :=
  review_iff check_eff5ff5e8164_13 e
example : tests check_eff5ff5e8164_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十四条（节选）　乡、民族乡、镇人民代表大会代表，如果被逮捕、受刑事审判，或者被采取法律规定的其他限制人身自由的措施，执行机关应当在十二小时内书面报告乡、民族乡、镇人民代表大会。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d4a1151fe19d_44 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表，如果被逮捕、受刑事审判，或者被采取法律规定的其他限制人身自由的措施", "执行机关", "", "在十二小时内书面报告乡、民族乡、镇人民代表大会", .duty⟩
theorem rule_d4a1151fe19d_44 (e : Evidence) :
    review check_d4a1151fe19d_44 e = outcome check_d4a1151fe19d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a1151fe19d_44.context = .yes ∧ e.party check_d4a1151fe19d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a1151fe19d_44.action = .yes ∧ qualification check_d4a1151fe19d_44 e = .yes :=
  review_iff check_d4a1151fe19d_44 e
example : tests check_d4a1151fe19d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十八条（节选）　乡村规划建设应当坚持节约集约用地，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0506156c8070_38 : Rule :=
  ⟨"本条适用范围与共同条件", "乡村规划建设", "", "坚持节约集约用地", .duty⟩
theorem rule_0506156c8070_38 (e : Evidence) :
    review check_0506156c8070_38 e = outcome check_0506156c8070_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0506156c8070_38.context = .yes ∧ e.party check_0506156c8070_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0506156c8070_38.action = .yes ∧ qualification check_0506156c8070_38 e = .yes :=
  review_iff check_0506156c8070_38 e
example : tests check_0506156c8070_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十五条（节选）　禁止违法多占宅基地，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0506156c8070_55 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违法多占宅基地", .ban⟩
theorem rule_0506156c8070_55 (e : Evidence) :
    review check_0506156c8070_55 e = outcome check_0506156c8070_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_0506156c8070_55.context = .yes ∧ e.party check_0506156c8070_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0506156c8070_55.action = .yes ∧ qualification check_0506156c8070_55 e = .yes :=
  review_iff check_0506156c8070_55 e
example : tests check_0506156c8070_55 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第十八条（节选）　食品、化妆品、农药、化肥以及国家和自治区规定要求标明所含主要成份和含量的其他产品，生产者应当在产品或者其包装上标明所含主要成份的名称和含量、生产日期和有效期，并附有中文使用说明书。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b689571f0aea_18 : Rule :=
  ⟨"食品、化妆品、农药、化肥以及国家和自治区规定要求标明所含主要成份和含量的其他产品，生产者", "本分句依上下文确定的适用主体", "", "在产品或者其包装上标明所含主要成份的名称和含量、生产日期和有效期，并附有中文使用说明书", .duty⟩
theorem rule_b689571f0aea_18 (e : Evidence) :
    review check_b689571f0aea_18 e = outcome check_b689571f0aea_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_18.context = .yes ∧ e.party check_b689571f0aea_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_18.action = .yes ∧ qualification check_b689571f0aea_18 e = .yes :=
  review_iff check_b689571f0aea_18 e
example : tests check_b689571f0aea_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二十一条（节选）　自治区选举的全国人民代表大会代表可以列席自治区人民代表大会会议；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b0c84ee8f95e_21 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区选举的全国人民代表大会代表", "", "列席自治区人民代表大会会议", .choice⟩
theorem rule_b0c84ee8f95e_21 (e : Evidence) :
    review check_b0c84ee8f95e_21 e = outcome check_b0c84ee8f95e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0c84ee8f95e_21.context = .yes ∧ e.party check_b0c84ee8f95e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0c84ee8f95e_21.action = .yes ∧ qualification check_b0c84ee8f95e_21 e = .yes :=
  review_iff check_b0c84ee8f95e_21 e
example : tests check_b0c84ee8f95e_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第三十一条（节选）　县级以上人民政府散装水泥主管部门在其法定权限内，可以委托散装水泥管理机构实施行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bb61ac1fccbc_31 : Rule :=
  ⟨"县级以上人民政府散装水泥主管部门在其法定权限内，", "本分句依上下文确定的适用主体", "", "委托散装水泥管理机构实施行政处罚", .choice⟩
theorem rule_bb61ac1fccbc_31 (e : Evidence) :
    review check_bb61ac1fccbc_31 e = outcome check_bb61ac1fccbc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb61ac1fccbc_31.context = .yes ∧ e.party check_bb61ac1fccbc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb61ac1fccbc_31.action = .yes ∧ qualification check_bb61ac1fccbc_31 e = .yes :=
  review_iff check_bb61ac1fccbc_31 e
example : tests check_bb61ac1fccbc_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第十一条（节选）　农机监理机构受理或者不予受理农业机械注册登记申请的，应当出具记载有接收申请材料目录和收文日期，以及受理或者不予受理日期的书面凭证，并加盖本机关专用印章。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db16ac8789e5_11 : Rule :=
  ⟨"农机监理机构受理或者不予受理农业机械注册登记申请的，", "本分句依上下文确定的适用主体", "", "出具记载有接收申请材料目录和收文日期，以及受理或者不予受理日期的书面凭证，并加盖本机关专用印章", .duty⟩
theorem rule_db16ac8789e5_11 (e : Evidence) :
    review check_db16ac8789e5_11 e = outcome check_db16ac8789e5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_11.context = .yes ∧ e.party check_db16ac8789e5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_11.action = .yes ∧ qualification check_db16ac8789e5_11 e = .yes :=
  review_iff check_db16ac8789e5_11 e
example : tests check_db16ac8789e5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第十七条（节选）　未经检验或者检验不合格的，不得继续使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db16ac8789e5_17 : Rule :=
  ⟨"未经检验或者检验不合格的，", "本分句依上下文确定的适用主体", "", "继续使用", .ban⟩
theorem rule_db16ac8789e5_17 (e : Evidence) :
    review check_db16ac8789e5_17 e = outcome check_db16ac8789e5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_17.context = .yes ∧ e.party check_db16ac8789e5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_17.action = .yes ∧ qualification check_db16ac8789e5_17 e = .yes :=
  review_iff check_db16ac8789e5_17 e
example : tests check_db16ac8789e5_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十二条（节选）　规模化供水工程应当规划建设应急水源或者备用水源。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a762b80d8c52_22 : Rule :=
  ⟨"规模化供水工程", "本分句依上下文确定的适用主体", "", "规划建设应急水源或者备用水源", .duty⟩
theorem rule_a762b80d8c52_22 (e : Evidence) :
    review check_a762b80d8c52_22 e = outcome check_a762b80d8c52_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_22.context = .yes ∧ e.party check_a762b80d8c52_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_22.action = .yes ∧ qualification check_a762b80d8c52_22 e = .yes :=
  review_iff check_a762b80d8c52_22 e
example : tests check_a762b80d8c52_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十二条（节选）　禁止损坏、擅自占用招呼站、便民候车亭等农村公路附属设施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b794883fe0ab_42 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "损坏、擅自占用招呼站、便民候车亭等农村公路附属设施", .ban⟩
theorem rule_b794883fe0ab_42 (e : Evidence) :
    review check_b794883fe0ab_42 e = outcome check_b794883fe0ab_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_42.context = .yes ∧ e.party check_b794883fe0ab_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_42.action = .yes ∧ qualification check_b794883fe0ab_42 e = .yes :=
  review_iff check_b794883fe0ab_42 e
example : tests check_b794883fe0ab_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十三条（节选）　对村道造成损坏的，应当按照损坏程度给予相应的补偿。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b794883fe0ab_43 : Rule :=
  ⟨"对村道造成损坏的，", "本分句依上下文确定的适用主体", "", "按照损坏程度给予相应的补偿", .duty⟩
theorem rule_b794883fe0ab_43 (e : Evidence) :
    review check_b794883fe0ab_43 e = outcome check_b794883fe0ab_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_43.context = .yes ∧ e.party check_b794883fe0ab_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_43.action = .yes ∧ qualification check_b794883fe0ab_43 e = .yes :=
  review_iff check_b794883fe0ab_43 e
example : tests check_b794883fe0ab_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第三十三条（节选）　依据本条例执行处罚，必须使用自治区财政部门统一印制的罚没票据，罚没款全部上缴同级财政。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7fdd8cbc6f7a_33 : Rule :=
  ⟨"依据本条例执行处罚，", "本分句依上下文确定的适用主体", "", "使用自治区财政部门统一印制的罚没票据，罚没款全部上缴同级财政", .duty⟩
theorem rule_7fdd8cbc6f7a_33 (e : Evidence) :
    review check_7fdd8cbc6f7a_33 e = outcome check_7fdd8cbc6f7a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fdd8cbc6f7a_33.context = .yes ∧ e.party check_7fdd8cbc6f7a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fdd8cbc6f7a_33.action = .yes ∧ qualification check_7fdd8cbc6f7a_33 e = .yes :=
  review_iff check_7fdd8cbc6f7a_33 e
example : tests check_7fdd8cbc6f7a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第七条（节选）　发生劳动人事争议，当事人双方可以协商解决；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee0877faad2f_7 : Rule :=
  ⟨"发生劳动人事争议，当事人双方", "本分句依上下文确定的适用主体", "", "协商解决", .choice⟩
theorem rule_ee0877faad2f_7 (e : Evidence) :
    review check_ee0877faad2f_7 e = outcome check_ee0877faad2f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_7.context = .yes ∧ e.party check_ee0877faad2f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_7.action = .yes ∧ qualification check_ee0877faad2f_7 e = .yes :=
  review_iff check_ee0877faad2f_7 e
example : tests check_ee0877faad2f_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十三条（节选）　劳动人事争议调解组织应当创新调解方式方法，加大调解力度，实现用人单位与劳动者互利共赢；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee0877faad2f_13 : Rule :=
  ⟨"本条适用范围与共同条件", "劳动人事争议调解组织", "", "创新调解方式方法，加大调解力度，实现用人单位与劳动者互利共赢", .duty⟩
theorem rule_ee0877faad2f_13 (e : Evidence) :
    review check_ee0877faad2f_13 e = outcome check_ee0877faad2f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_13.context = .yes ∧ e.party check_ee0877faad2f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_13.action = .yes ∧ qualification check_ee0877faad2f_13 e = .yes :=
  review_iff check_ee0877faad2f_13 e
example : tests check_ee0877faad2f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第八条（节选）　北海市人民政府在开展保护北海银滩工作中，可以依法相对集中实施行政许可和行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a758dd9a3a8e_8 : Rule :=
  ⟨"北海市人民政府在开展保护北海银滩工作中，", "本分句依上下文确定的适用主体", "", "依法相对集中实施行政许可和行政处罚", .choice⟩
theorem rule_a758dd9a3a8e_8 (e : Evidence) :
    review check_a758dd9a3a8e_8 e = outcome check_a758dd9a3a8e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a758dd9a3a8e_8.context = .yes ∧ e.party check_a758dd9a3a8e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a758dd9a3a8e_8.action = .yes ∧ qualification check_a758dd9a3a8e_8 e = .yes :=
  review_iff check_a758dd9a3a8e_8 e
example : tests check_a758dd9a3a8e_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十三条（节选）　有关行政主管部门将行政处罚权移交给城市管理综合执法部门后，其他行政管理和监督职责应当继续履行，对本部门审批或者主管的事项履行事中事后监督管理职责，并强化对城市管理综合执法部门涉及本部门划转事项的业务指导。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_168518b7c9d2_13 : Rule :=
  ⟨"有关行政主管部门将行政处罚权移交给城市管理综合执法部门后，其他行政管理和监督职责", "本分句依上下文确定的适用主体", "", "继续履行，对本部门审批或者主管的事项履行事中事后监督管理职责，并强化对城市管理综合执法部门涉及本部门划转事项的业务指导", .duty⟩
theorem rule_168518b7c9d2_13 (e : Evidence) :
    review check_168518b7c9d2_13 e = outcome check_168518b7c9d2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_168518b7c9d2_13.context = .yes ∧ e.party check_168518b7c9d2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_168518b7c9d2_13.action = .yes ∧ qualification check_168518b7c9d2_13 e = .yes :=
  review_iff check_168518b7c9d2_13 e
example : tests check_168518b7c9d2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第九条（节选）　自然人、法人和非法人组织从事与大数据发展相关的活动，应当遵守法律、法规，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78b8edc354ce_9 : Rule :=
  ⟨"自然人、法人和非法人组织从事与大数据发展相关的活动，", "本分句依上下文确定的适用主体", "", "遵守法律、法规", .duty⟩
theorem rule_78b8edc354ce_9 (e : Evidence) :
    review check_78b8edc354ce_9 e = outcome check_78b8edc354ce_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_9.context = .yes ∧ e.party check_78b8edc354ce_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_9.action = .yes ∧ qualification check_78b8edc354ce_9 e = .yes :=
  review_iff check_78b8edc354ce_9 e
example : tests check_78b8edc354ce_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十七条（节选）　在大数据发展工作中出现失误或者偏差，符合规定条件的，可以免除责任或者从轻、减轻处理。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78b8edc354ce_77 : Rule :=
  ⟨"在大数据发展工作中出现失误或者偏差，符合规定条件的，", "本分句依上下文确定的适用主体", "", "免除责任或者从轻、减轻处理", .choice⟩
theorem rule_78b8edc354ce_77 (e : Evidence) :
    review check_78b8edc354ce_77 e = outcome check_78b8edc354ce_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_77.context = .yes ∧ e.party check_78b8edc354ce_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_77.action = .yes ∧ qualification check_78b8edc354ce_77 e = .yes :=
  review_iff check_78b8edc354ce_77 e
example : tests check_78b8edc354ce_77 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十五条（节选）　未满十二周岁的未成年人游泳、乘坐游乐设施、客运索道和自动扶梯等具有危险性的活动，应当有成年人陪同。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8874921c0d76_15 : Rule :=
  ⟨"未满十二周岁的未成年人游泳、乘坐游乐设施、客运索道和自动扶梯等具有危险性的活动，", "本分句依上下文确定的适用主体", "", "有成年人陪同", .duty⟩
theorem rule_8874921c0d76_15 (e : Evidence) :
    review check_8874921c0d76_15 e = outcome check_8874921c0d76_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_15.context = .yes ∧ e.party check_8874921c0d76_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_15.action = .yes ∧ qualification check_8874921c0d76_15 e = .yes :=
  review_iff check_8874921c0d76_15 e
example : tests check_8874921c0d76_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十六条（节选）　禁止使用不合格的消防产品、国家明令淘汰的消防产品和防火性能不符合消防安全要求的建筑构件、建筑材料、室内装修装饰材料。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c72ecc48ed37_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用不合格的消防产品、国家明令淘汰的消防产品和防火性能不符合消防安全要求的建筑构件、建筑材料、室内装修装饰材料", .ban⟩
theorem rule_c72ecc48ed37_26 (e : Evidence) :
    review check_c72ecc48ed37_26 e = outcome check_c72ecc48ed37_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_26.context = .yes ∧ e.party check_c72ecc48ed37_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_26.action = .yes ∧ qualification check_c72ecc48ed37_26 e = .yes :=
  review_iff check_c72ecc48ed37_26 e
example : tests check_c72ecc48ed37_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六十三条（节选）　消防救援机构及应急管理、公安、住房和城乡建设、市场监督管理、城市管理综合执法等部门应当建立信息共享和执法协作机制，加强在消防设计审查验收、消防监督检查、火灾隐患排查治理、火灾事故调查、违法行为处罚、信息共享等方面的协作。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c72ecc48ed37_63 : Rule :=
  ⟨"本条适用范围与共同条件", "消防救援机构及应急管理、公安、住房和城乡建设、市场监督管理、城市管理综合执法等部门", "", "建立信息共享和执法协作机制，加强在消防设计审查验收、消防监督检查、火灾隐患排查治理、火灾事故调查、违法行为处罚、信息共享等方面的协作", .duty⟩
theorem rule_c72ecc48ed37_63 (e : Evidence) :
    review check_c72ecc48ed37_63 e = outcome check_c72ecc48ed37_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_63.context = .yes ∧ e.party check_c72ecc48ed37_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_63.action = .yes ∧ qualification check_c72ecc48ed37_63 e = .yes :=
  review_iff check_c72ecc48ed37_63 e
example : tests check_c72ecc48ed37_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二条（节选）　在本自治区行政区域内的水域、滩涂和国家指定由本自治区实施渔业管理的水域从事养殖和捕捞水生动物、水生植物或者利用其他水体从事养殖等渔业生产活动，以及从事与渔业资源增殖、保护活动有关的单位和个人，必须遵守本办法。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c58b2087891c_2 : Rule :=
  ⟨"在本自治区行政区域内的水域、滩涂和国家指定由本自治区实施渔业管理的水域从事养殖和捕捞水生动物、水生植物或者利用其他水体从事养殖等渔业生产活动，以及从事与渔业资源增殖、保护活动有关的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本办法", .duty⟩
theorem rule_c58b2087891c_2 (e : Evidence) :
    review check_c58b2087891c_2 e = outcome check_c58b2087891c_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_2.context = .yes ∧ e.party check_c58b2087891c_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_2.action = .yes ∧ qualification check_c58b2087891c_2 e = .yes :=
  review_iff check_c58b2087891c_2 e
example : tests check_c58b2087891c_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十条（节选）　巴马盘阳河流域县级人民政府在开展保护巴马盘阳河流域生态环境工作中，可以依法相对集中实施行政许可和行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_43f787d9297f_10 : Rule :=
  ⟨"巴马盘阳河流域县级人民政府在开展保护巴马盘阳河流域生态环境工作中，", "本分句依上下文确定的适用主体", "", "依法相对集中实施行政许可和行政处罚", .choice⟩
theorem rule_43f787d9297f_10 (e : Evidence) :
    review check_43f787d9297f_10 e = outcome check_43f787d9297f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_10.context = .yes ∧ e.party check_43f787d9297f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_10.action = .yes ∧ qualification check_43f787d9297f_10 e = .yes :=
  review_iff check_43f787d9297f_10 e
example : tests check_43f787d9297f_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二十条（节选）　河池市人民政府、巴马盘阳河流域县级人民政府有关主管部门应当负责组织河流断面水质的监测，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_43f787d9297f_20 : Rule :=
  ⟨"本条适用范围与共同条件", "河池市人民政府、巴马盘阳河流域县级人民政府有关主管部门", "", "负责组织河流断面水质的监测", .duty⟩
theorem rule_43f787d9297f_20 (e : Evidence) :
    review check_43f787d9297f_20 e = outcome check_43f787d9297f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_20.context = .yes ∧ e.party check_43f787d9297f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_20.action = .yes ∧ qualification check_43f787d9297f_20 e = .yes :=
  review_iff check_43f787d9297f_20 e
example : tests check_43f787d9297f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十六条（节选）　巴马盘阳河干流沿岸一百米内，巴马命河景区规划控制范围内，不得新建、扩建建筑物;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_43f787d9297f_56 : Rule :=
  ⟨"巴马盘阳河干流沿岸一百米内，巴马命河景区规划控制范围内，", "本分句依上下文确定的适用主体", "", "新建、扩建建筑物", .ban⟩
theorem rule_43f787d9297f_56 (e : Evidence) :
    review check_43f787d9297f_56 e = outcome check_43f787d9297f_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_56.context = .yes ∧ e.party check_43f787d9297f_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_56.action = .yes ∧ qualification check_43f787d9297f_56 e = .yes :=
  review_iff check_43f787d9297f_56 e
example : tests check_43f787d9297f_56 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十一条（节选）　旅游景区景点经营者应当完善旅游设施设备，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_641e3d33b94c_31 : Rule :=
  ⟨"本条适用范围与共同条件", "旅游景区景点经营者", "", "完善旅游设施设备", .duty⟩
theorem rule_641e3d33b94c_31 (e : Evidence) :
    review check_641e3d33b94c_31 e = outcome check_641e3d33b94c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_31.context = .yes ∧ e.party check_641e3d33b94c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_31.action = .yes ∧ qualification check_641e3d33b94c_31 e = .yes :=
  review_iff check_641e3d33b94c_31 e
example : tests check_641e3d33b94c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十六条（节选）　禁止使用无线电台（站）发送、接收与其台（站）用途无关的信号。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b91ffc9bf2c_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用无线电台（站）发送、接收与其台（站）用途无关的信号", .ban⟩
theorem rule_1b91ffc9bf2c_16 (e : Evidence) :
    review check_1b91ffc9bf2c_16 e = outcome check_1b91ffc9bf2c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_16.context = .yes ∧ e.party check_1b91ffc9bf2c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_16.action = .yes ∧ qualification check_1b91ffc9bf2c_16 e = .yes :=
  review_iff check_1b91ffc9bf2c_16 e
example : tests check_1b91ffc9bf2c_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十一条（节选）　林木种苗的生产地点和销售活动不受生产经营许可证载明的有效区域限制，但林木良种的终端销售地应当在品种审定的适宜生态区域内。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a1748d8fa2ae_21 : Rule :=
  ⟨"林木种苗的生产地点和销售活动不受生产经营许可证载明的有效区域限制，但林木良种的终端销售地", "本分句依上下文确定的适用主体", "", "在品种审定的适宜生态区域内", .duty⟩
theorem rule_a1748d8fa2ae_21 (e : Evidence) :
    review check_a1748d8fa2ae_21 e = outcome check_a1748d8fa2ae_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1748d8fa2ae_21.context = .yes ∧ e.party check_a1748d8fa2ae_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1748d8fa2ae_21.action = .yes ∧ qualification check_a1748d8fa2ae_21 e = .yes :=
  review_iff check_a1748d8fa2ae_21 e
example : tests check_a1748d8fa2ae_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第七条（节选）　梧州市人民政府在开展保护骑楼街区工作中，可以依法相对集中实施行政许可和行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_224adb9e9170_7 : Rule :=
  ⟨"梧州市人民政府在开展保护骑楼街区工作中，", "本分句依上下文确定的适用主体", "", "依法相对集中实施行政许可和行政处罚", .choice⟩
theorem rule_224adb9e9170_7 (e : Evidence) :
    review check_224adb9e9170_7 e = outcome check_224adb9e9170_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_224adb9e9170_7.context = .yes ∧ e.party check_224adb9e9170_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_224adb9e9170_7.action = .yes ∧ qualification check_224adb9e9170_7 e = .yes :=
  review_iff check_224adb9e9170_7 e
example : tests check_224adb9e9170_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十一条（节选）　实施人工影响天气作业的组织，必须具备自治区气象主管机构规定的条件，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9444dac13ef7_21 : Rule :=
  ⟨"实施人工影响天气作业的组织，", "本分句依上下文确定的适用主体", "", "具备自治区气象主管机构规定的条件", .duty⟩
theorem rule_9444dac13ef7_21 (e : Evidence) :
    review check_9444dac13ef7_21 e = outcome check_9444dac13ef7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9444dac13ef7_21.context = .yes ∧ e.party check_9444dac13ef7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9444dac13ef7_21.action = .yes ∧ qualification check_9444dac13ef7_21 e = .yes :=
  review_iff check_9444dac13ef7_21 e
example : tests check_9444dac13ef7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二十七条（节选）　禁止利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3d2ad24e5d8b_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物", .ban⟩
theorem rule_3d2ad24e5d8b_27 (e : Evidence) :
    review check_3d2ad24e5d8b_27 e = outcome check_3d2ad24e5d8b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d2ad24e5d8b_27.context = .yes ∧ e.party check_3d2ad24e5d8b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d2ad24e5d8b_27.action = .yes ∧ qualification check_3d2ad24e5d8b_27 e = .yes :=
  review_iff check_3d2ad24e5d8b_27 e
example : tests check_3d2ad24e5d8b_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第十八条（节选）　河道采砂投标人应当按照招标文件的要求编制并提交投标文件;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef0837f3a3ad_18 : Rule :=
  ⟨"河道采砂投标人", "本分句依上下文确定的适用主体", "", "按照招标文件的要求编制并提交投标文件", .duty⟩
theorem rule_ef0837f3a3ad_18 (e : Evidence) :
    review check_ef0837f3a3ad_18 e = outcome check_ef0837f3a3ad_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef0837f3a3ad_18.context = .yes ∧ e.party check_ef0837f3a3ad_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef0837f3a3ad_18.action = .yes ∧ qualification check_ef0837f3a3ad_18 e = .yes :=
  review_iff check_ef0837f3a3ad_18 e
example : tests check_ef0837f3a3ad_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十条（节选）　县级以上人民政府水行政主管部门应当设置河道采砂违法行为的举报电话;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef0837f3a3ad_30 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府水行政主管部门", "", "设置河道采砂违法行为的举报电话", .duty⟩
theorem rule_ef0837f3a3ad_30 (e : Evidence) :
    review check_ef0837f3a3ad_30 e = outcome check_ef0837f3a3ad_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef0837f3a3ad_30.context = .yes ∧ e.party check_ef0837f3a3ad_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef0837f3a3ad_30.action = .yes ∧ qualification check_ef0837f3a3ad_30 e = .yes :=
  review_iff check_ef0837f3a3ad_30 e
example : tests check_ef0837f3a3ad_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十四条（节选）　在湿地从事生产经营、观赏旅游、科学调查、研究观测、科普教育等活动，应当符合湿地保护规划，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_36065208b626_34 : Rule :=
  ⟨"在湿地从事生产经营、观赏旅游、科学调查、研究观测、科普教育等活动，", "本分句依上下文确定的适用主体", "", "符合湿地保护规划", .duty⟩
theorem rule_36065208b626_34 (e : Evidence) :
    review check_36065208b626_34 e = outcome check_36065208b626_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_36065208b626_34.context = .yes ∧ e.party check_36065208b626_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36065208b626_34.action = .yes ∧ qualification check_36065208b626_34 e = .yes :=
  review_iff check_36065208b626_34 e
example : tests check_36065208b626_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六条（节选）　漓江流域市、县人民政府在开展保护漓江流域生态环境工作中，可以依法相对集中实施行政许可和行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7f50d9566151_6 : Rule :=
  ⟨"漓江流域市、县人民政府在开展保护漓江流域生态环境工作中，", "本分句依上下文确定的适用主体", "", "依法相对集中实施行政许可和行政处罚", .choice⟩
theorem rule_7f50d9566151_6 (e : Evidence) :
    review check_7f50d9566151_6 e = outcome check_7f50d9566151_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_6.context = .yes ∧ e.party check_7f50d9566151_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_6.action = .yes ∧ qualification check_7f50d9566151_6 e = .yes :=
  review_iff check_7f50d9566151_6 e
example : tests check_7f50d9566151_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十九条（节选）　禁止在地质灾害隐患点、地质灾害易发区、水土流失易发区和漓江干流以及溶江、小溶江、甘棠江、潮田河等主要补水支流河段管理范围内开垦、打井、取土、开矿、采砂和采石。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7f50d9566151_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在地质灾害隐患点、地质灾害易发区、水土流失易发区和漓江干流以及溶江、小溶江、甘棠江、潮田河等主要补水支流河段管理范围内开垦、打井、取土、开矿、采砂和采石", .ban⟩
theorem rule_7f50d9566151_29 (e : Evidence) :
    review check_7f50d9566151_29 e = outcome check_7f50d9566151_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_29.context = .yes ∧ e.party check_7f50d9566151_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_29.action = .yes ∧ qualification check_7f50d9566151_29 e = .yes :=
  review_iff check_7f50d9566151_29 e
example : tests check_7f50d9566151_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十二条（节选）　确实不能设置双回路供电系统的，应当配置备用电源或者安装电梯应急平层装置。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aa9480b84d91_12 : Rule :=
  ⟨"确实不能设置双回路供电系统的，", "本分句依上下文确定的适用主体", "", "配置备用电源或者安装电梯应急平层装置", .duty⟩
theorem rule_aa9480b84d91_12 (e : Evidence) :
    review check_aa9480b84d91_12 e = outcome check_aa9480b84d91_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_12.context = .yes ∧ e.party check_aa9480b84d91_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_12.action = .yes ∧ qualification check_aa9480b84d91_12 e = .yes :=
  review_iff check_aa9480b84d91_12 e
example : tests check_aa9480b84d91_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十九条（节选）　对侵犯商业秘密的行为，除依照《中华人民共和国反不正当竞争法》的规定处理外，市场监督管理部门应当责令侵权人返还或者销毁载有商业秘密的图纸、软件或者其他有关载体，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ce6ed26cd901_29 : Rule :=
  ⟨"对侵犯商业秘密的行为，除依照《中华人民共和国反不正当竞争法》的规定处理外", "市场监督管理部门", "", "责令侵权人返还或者销毁载有商业秘密的图纸、软件或者其他有关载体", .duty⟩
theorem rule_ce6ed26cd901_29 (e : Evidence) :
    review check_ce6ed26cd901_29 e = outcome check_ce6ed26cd901_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce6ed26cd901_29.context = .yes ∧ e.party check_ce6ed26cd901_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce6ed26cd901_29.action = .yes ∧ qualification check_ce6ed26cd901_29 e = .yes :=
  review_iff check_ce6ed26cd901_29 e
example : tests check_ce6ed26cd901_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十五条（节选）　对探矿权人、采矿权人要求保密的申请登记资料、财务决算报表和勘查成果资料等，地质矿产主管部门应当予以保密。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_965f39e06827_35 : Rule :=
  ⟨"对探矿权人、采矿权人要求保密的申请登记资料、财务决算报表和勘查成果资料等", "地质矿产主管部门", "", "予以保密", .duty⟩
theorem rule_965f39e06827_35 (e : Evidence) :
    review check_965f39e06827_35 e = outcome check_965f39e06827_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_965f39e06827_35.context = .yes ∧ e.party check_965f39e06827_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_965f39e06827_35.action = .yes ∧ qualification check_965f39e06827_35 e = .yes :=
  review_iff check_965f39e06827_35 e
example : tests check_965f39e06827_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门应当创新监管理念、监管制度和监管方式，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c7b050c547da_32 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "创新监管理念、监管制度和监管方式", .duty⟩
theorem rule_c7b050c547da_32 (e : Evidence) :
    review check_c7b050c547da_32 e = outcome check_c7b050c547da_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_32.context = .yes ∧ e.party check_c7b050c547da_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_32.action = .yes ∧ qualification check_c7b050c547da_32 e = .yes :=
  review_iff check_c7b050c547da_32 e
example : tests check_c7b050c547da_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十六条（节选）　各机关、团体、企业事业单位及其他组织的负责人在履行本职岗位职责的同时应当履行维护社会治安秩序的职责。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64d571494e35_36 : Rule :=
  ⟨"各机关、团体、企业事业单位及其他组织的负责人在履行本职岗位职责的同时", "本分句依上下文确定的适用主体", "", "履行维护社会治安秩序的职责", .duty⟩
theorem rule_64d571494e35_36 (e : Evidence) :
    review check_64d571494e35_36 e = outcome check_64d571494e35_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_36.context = .yes ∧ e.party check_64d571494e35_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_36.action = .yes ∧ qualification check_64d571494e35_36 e = .yes :=
  review_iff check_64d571494e35_36 e
example : tests check_64d571494e35_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第七条（节选）　非经指定并公布的医疗保健机构以及其他任何单位和个人不得进行胎儿性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff5086ee6d4a_7 : Rule :=
  ⟨"本条适用范围与共同条件", "非经指定并公布的医疗保健机构以及其他任何单位和个人", "", "进行胎儿性别鉴定", .ban⟩
theorem rule_ff5086ee6d4a_7 (e : Evidence) :
    review check_ff5086ee6d4a_7 e = outcome check_ff5086ee6d4a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_7.context = .yes ∧ e.party check_ff5086ee6d4a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_7.action = .yes ∧ qualification check_ff5086ee6d4a_7 e = .yes :=
  review_iff check_ff5086ee6d4a_7 e
example : tests check_ff5086ee6d4a_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十八条（节选）　禁止组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff5086ee6d4a_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠", .ban⟩
theorem rule_ff5086ee6d4a_18 (e : Evidence) :
    review check_ff5086ee6d4a_18 e = outcome check_ff5086ee6d4a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_18.context = .yes ∧ e.party check_ff5086ee6d4a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_18.action = .yes ∧ qualification check_ff5086ee6d4a_18 e = .yes :=
  review_iff check_ff5086ee6d4a_18 e
example : tests check_ff5086ee6d4a_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十五条（节选）　发现流入非法渠道或者异常情况的，应当立即采取必要的控制措施，并报告公安机关和有关主管部门。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc4f32a08667_35 : Rule :=
  ⟨"发现流入非法渠道或者异常情况的，", "本分句依上下文确定的适用主体", "", "立即采取必要的控制措施，并报告公安机关和有关主管部门", .duty⟩
theorem rule_fc4f32a08667_35 (e : Evidence) :
    review check_fc4f32a08667_35 e = outcome check_fc4f32a08667_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_35.context = .yes ∧ e.party check_fc4f32a08667_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_35.action = .yes ∧ qualification check_fc4f32a08667_35 e = .yes :=
  review_iff check_fc4f32a08667_35 e
example : tests check_fc4f32a08667_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十七条（节选）　禁止在通航建筑物的引航道内和口门区外二百米范围内修建码头、设置装卸点、开设轮渡和倾倒各种物体。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d04208e346a6_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在通航建筑物的引航道内和口门区外二百米范围内修建码头、设置装卸点、开设轮渡和倾倒各种物体", .ban⟩
theorem rule_d04208e346a6_27 (e : Evidence) :
    review check_d04208e346a6_27 e = outcome check_d04208e346a6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_27.context = .yes ∧ e.party check_d04208e346a6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_27.action = .yes ∧ qualification check_d04208e346a6_27 e = .yes :=
  review_iff check_d04208e346a6_27 e
example : tests check_d04208e346a6_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十一条（节选）　未经检测或者检测阳性的，不得采集或者使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6bd0c9510954_21 : Rule :=
  ⟨"未经检测或者检测阳性的，", "本分句依上下文确定的适用主体", "", "采集或者使用", .ban⟩
theorem rule_6bd0c9510954_21 (e : Evidence) :
    review check_6bd0c9510954_21 e = outcome check_6bd0c9510954_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_21.context = .yes ∧ e.party check_6bd0c9510954_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_21.action = .yes ∧ qualification check_6bd0c9510954_21 e = .yes :=
  review_iff check_6bd0c9510954_21 e
example : tests check_6bd0c9510954_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十七条（节选）　取得健康合格证明直接为顾客服务的工作人员，工作时应当随身携带健康合格证明，接受县级以上人民政府卫生健康行政部门的检查。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6bd0c9510954_27 : Rule :=
  ⟨"取得健康合格证明直接为顾客服务的工作人员，工作时", "本分句依上下文确定的适用主体", "", "随身携带健康合格证明，接受县级以上人民政府卫生健康行政部门的检查", .duty⟩
theorem rule_6bd0c9510954_27 (e : Evidence) :
    review check_6bd0c9510954_27 e = outcome check_6bd0c9510954_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_27.context = .yes ∧ e.party check_6bd0c9510954_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_27.action = .yes ∧ qualification check_6bd0c9510954_27 e = .yes :=
  review_iff check_6bd0c9510954_27 e
example : tests check_6bd0c9510954_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十三条（节选）　本人为无行为能力人或者限制行为能力人的，应当告知其监护人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6bd0c9510954_33 : Rule :=
  ⟨"本人为无行为能力人或者限制行为能力人的，", "本分句依上下文确定的适用主体", "", "告知其监护人", .duty⟩
theorem rule_6bd0c9510954_33 (e : Evidence) :
    review check_6bd0c9510954_33 e = outcome check_6bd0c9510954_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_33.context = .yes ∧ e.party check_6bd0c9510954_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_33.action = .yes ∧ qualification check_6bd0c9510954_33 e = .yes :=
  review_iff check_6bd0c9510954_33 e
example : tests check_6bd0c9510954_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十五条（节选）　县级以上人民政府卫生健康行政部门应当定期汇总、分析数据，并向本级人民政府以及上一级卫生健康行政部门报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6bd0c9510954_35 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府卫生健康行政部门", "", "定期汇总、分析数据，并向本级人民政府以及上一级卫生健康行政部门报告", .duty⟩
theorem rule_6bd0c9510954_35 (e : Evidence) :
    review check_6bd0c9510954_35 e = outcome check_6bd0c9510954_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_35.context = .yes ∧ e.party check_6bd0c9510954_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_35.action = .yes ∧ qualification check_6bd0c9510954_35 e = .yes :=
  review_iff check_6bd0c9510954_35 e
example : tests check_6bd0c9510954_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十八条（节选）　使用未取得健康合格证明的人员从事直接为顾客服务的工作的，由县级以上人民政府卫生健康行政部门责令改正，给予警告，可以并处一千元以上一万元以下罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6bd0c9510954_48 : Rule :=
  ⟨"使用未取得健康合格证明的人员从事直接为顾客服务的工作的，由县级以上人民政府卫生健康行政部门责令改正，给予警告，", "本分句依上下文确定的适用主体", "", "并处一千元以上一万元以下罚款", .choice⟩
theorem rule_6bd0c9510954_48 (e : Evidence) :
    review check_6bd0c9510954_48 e = outcome check_6bd0c9510954_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_48.context = .yes ∧ e.party check_6bd0c9510954_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_48.action = .yes ∧ qualification check_6bd0c9510954_48 e = .yes :=
  review_iff check_6bd0c9510954_48 e
example : tests check_6bd0c9510954_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十九条（节选）　著作权行政管理部门在查处侵权行为行使行政处罚权的同时，可以责令侵权人向被侵权人赔偿损失。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_efda952372af_29 : Rule :=
  ⟨"著作权行政管理部门在查处侵权行为行使行政处罚权的同时，", "本分句依上下文确定的适用主体", "", "责令侵权人向被侵权人赔偿损失", .choice⟩
theorem rule_efda952372af_29 (e : Evidence) :
    review check_efda952372af_29 e = outcome check_efda952372af_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_efda952372af_29.context = .yes ∧ e.party check_efda952372af_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efda952372af_29.action = .yes ∧ qualification check_efda952372af_29 e = .yes :=
  review_iff check_efda952372af_29 e
example : tests check_efda952372af_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第十五条（节选）　检查人员应当遵守国家有关保密规定，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_39c6fad0c7ba_15 : Rule :=
  ⟨"本条适用范围与共同条件", "检查人员", "", "遵守国家有关保密规定", .duty⟩
theorem rule_39c6fad0c7ba_15 (e : Evidence) :
    review check_39c6fad0c7ba_15 e = outcome check_39c6fad0c7ba_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_39c6fad0c7ba_15.context = .yes ∧ e.party check_39c6fad0c7ba_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39c6fad0c7ba_15.action = .yes ∧ qualification check_39c6fad0c7ba_15 e = .yes :=
  review_iff check_39c6fad0c7ba_15 e
example : tests check_39c6fad0c7ba_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三十五条（节选）　本条例规定的行政处罚，除法律、行政法规另有规定以外，由移民管理机构或者公安机关依法决定，其中警告、五百元以下的罚款可以由公安派出所、边境检查站决定。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3235f4120e7_35 : Rule :=
  ⟨"本条例规定的行政处罚，除法律、行政法规另有规定以外，由移民管理机构或者公安机关依法决定，其中警告、五百元以下的罚款", "本分句依上下文确定的适用主体", "", "由公安派出所、边境检查站决定", .choice⟩
theorem rule_a3235f4120e7_35 (e : Evidence) :
    review check_a3235f4120e7_35 e = outcome check_a3235f4120e7_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_35.context = .yes ∧ e.party check_a3235f4120e7_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_35.action = .yes ∧ qualification check_a3235f4120e7_35 e = .yes :=
  review_iff check_a3235f4120e7_35 e
example : tests check_a3235f4120e7_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六条（节选）　公安机关交通管理部门及其交通警察应当依法履行职责，公开办事制度和程序，简化办事手续，方便人民群众，严格、公正、文明执法，保障道路交通有序、安全、畅通。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2ae4e0e4396f_6 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "", "依法履行职责，公开办事制度和程序，简化办事手续，方便人民群众，严格、公正、文明执法，保障道路交通有序、安全、畅通", .duty⟩
theorem rule_2ae4e0e4396f_6 (e : Evidence) :
    review check_2ae4e0e4396f_6 e = outcome check_2ae4e0e4396f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_6.context = .yes ∧ e.party check_2ae4e0e4396f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_6.action = .yes ∧ qualification check_2ae4e0e4396f_6 e = .yes :=
  review_iff check_2ae4e0e4396f_6 e
example : tests check_2ae4e0e4396f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十三条（节选）　超过规定最高时速百分之五十以上，所超时速每增加百分之十，加处200元罚款，但最高罚款数额不得超过2000元。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2ae4e0e4396f_73 : Rule :=
  ⟨"超过规定最高时速百分之五十以上，所超时速每增加百分之十，加处200元罚款，但最高罚款数额", "本分句依上下文确定的适用主体", "", "超过2000元", .ban⟩
theorem rule_2ae4e0e4396f_73 (e : Evidence) :
    review check_2ae4e0e4396f_73 e = outcome check_2ae4e0e4396f_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_73.context = .yes ∧ e.party check_2ae4e0e4396f_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_73.action = .yes ∧ qualification check_2ae4e0e4396f_73 e = .yes :=
  review_iff check_2ae4e0e4396f_73 e
example : tests check_2ae4e0e4396f_73 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十五条（节选）　逾期不改正的，责令停业整顿，可以并处一万元以上五万元以下罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_395b168e7eb3_45 : Rule :=
  ⟨"逾期不改正的，责令停业整顿，", "本分句依上下文确定的适用主体", "", "并处一万元以上五万元以下罚款", .choice⟩
theorem rule_395b168e7eb3_45 (e : Evidence) :
    review check_395b168e7eb3_45 e = outcome check_395b168e7eb3_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_45.context = .yes ∧ e.party check_395b168e7eb3_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_45.action = .yes ∧ qualification check_395b168e7eb3_45 e = .yes :=
  review_iff check_395b168e7eb3_45 e
example : tests check_395b168e7eb3_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十五条（节选）　未列入《中华人民共和国药典》的，经安全性评估可以申报纳入地方特色食品使用的中药材品种目录。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f0b12360e673_25 : Rule :=
  ⟨"未列入《中华人民共和国药典》的", "经安全性评估", "", "申报纳入地方特色食品使用的中药材品种目录", .choice⟩
theorem rule_f0b12360e673_25 (e : Evidence) :
    review check_f0b12360e673_25 e = outcome check_f0b12360e673_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_25.context = .yes ∧ e.party check_f0b12360e673_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_25.action = .yes ∧ qualification check_f0b12360e673_25 e = .yes :=
  review_iff check_f0b12360e673_25 e
example : tests check_f0b12360e673_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第四条（节选）　钟乳石资源属于国家所有，禁止任何组织或者个人侵占、破坏、擅自开采或者非法经营。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_411729dea105_4 : Rule :=
  ⟨"钟乳石资源属于国家所有，", "本分句依上下文确定的适用主体", "", "任何组织或者个人侵占、破坏、擅自开采或者非法经营", .ban⟩
theorem rule_411729dea105_4 (e : Evidence) :
    review check_411729dea105_4 e = outcome check_411729dea105_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_411729dea105_4.context = .yes ∧ e.party check_411729dea105_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411729dea105_4.action = .yes ∧ qualification check_411729dea105_4 e = .yes :=
  review_iff check_411729dea105_4 e
example : tests check_411729dea105_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十八条（节选）　铁路沿线各级人民政府应当根据需要启动应急协调机制，做好相关安全保障工作。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2defe9659d0d_18 : Rule :=
  ⟨"本条适用范围与共同条件", "铁路沿线各级人民政府", "", "根据需要启动应急协调机制，做好相关安全保障工作", .duty⟩
theorem rule_2defe9659d0d_18 (e : Evidence) :
    review check_2defe9659d0d_18 e = outcome check_2defe9659d0d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_18.context = .yes ∧ e.party check_2defe9659d0d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_18.action = .yes ∧ qualification check_2defe9659d0d_18 e = .yes :=
  review_iff check_2defe9659d0d_18 e
example : tests check_2defe9659d0d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十四条（节选）　学校、幼儿园、医院、影剧院、商场、酒店、体育场馆、候车（船、机）厅等人员密集场所建设工程的抗震设防要求，依照国务院或者自治区人民政府的有关规定需要进行地震安全性评价的，应当按照经审定的地震安全性评价报告确定；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1bc0869c33b6_24 : Rule :=
  ⟨"学校、幼儿园、医院、影剧院、商场、酒店、体育场馆、候车（船、机）厅等人员密集场所建设工程的抗震设防要求，依照国务院或者自治区人民政府的有关规定需要进行地震安全性评价的，", "本分句依上下文确定的适用主体", "", "按照经审定的地震安全性评价报告确定", .duty⟩
theorem rule_1bc0869c33b6_24 (e : Evidence) :
    review check_1bc0869c33b6_24 e = outcome check_1bc0869c33b6_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_24.context = .yes ∧ e.party check_1bc0869c33b6_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_24.action = .yes ∧ qualification check_1bc0869c33b6_24 e = .yes :=
  review_iff check_1bc0869c33b6_24 e
example : tests check_1bc0869c33b6_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十四条（节选）　对非物质文化遗产代表性项目实行生产性保护，应当保持非物质文化遗产的真实性、整体性和传承性，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f7666d3403b1_34 : Rule :=
  ⟨"对非物质文化遗产代表性项目实行生产性保护，", "本分句依上下文确定的适用主体", "", "保持非物质文化遗产的真实性、整体性和传承性", .duty⟩
theorem rule_f7666d3403b1_34 (e : Evidence) :
    review check_f7666d3403b1_34 e = outcome check_f7666d3403b1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_34.context = .yes ∧ e.party check_f7666d3403b1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_34.action = .yes ∧ qualification check_f7666d3403b1_34 e = .yes :=
  review_iff check_f7666d3403b1_34 e
example : tests check_f7666d3403b1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十三条（节选）　未成年人的父母或者其他监护人和学校、村（居）民委员会对刑满释放的未成年人，应当采取有效的帮教措施，协助司法机关以及有关部门做好安置帮教工作，帮助刑满释放的未成年人回归社会，防止重新犯罪。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7fb4ee274020_43 : Rule :=
  ⟨"未成年人的父母或者其他监护人和学校、村（居）民委员会对刑满释放的未成年人，", "本分句依上下文确定的适用主体", "", "采取有效的帮教措施，协助司法机关以及有关部门做好安置帮教工作，帮助刑满释放的未成年人回归社会，防止重新犯罪", .duty⟩
theorem rule_7fb4ee274020_43 (e : Evidence) :
    review check_7fb4ee274020_43 e = outcome check_7fb4ee274020_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_43.context = .yes ∧ e.party check_7fb4ee274020_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_43.action = .yes ∧ qualification check_7fb4ee274020_43 e = .yes :=
  review_iff check_7fb4ee274020_43 e
example : tests check_7fb4ee274020_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第六十三条（节选）　县级以上人民政府食品安全监督管理部门和其他有关部门对网络食品交易活动的监测记录资料，经调查核实后可以作为对违法网络食品生产经营者实施行政处罚或者采取行政强制措施的依据。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_17b6ffb4d880_63 : Rule :=
  ⟨"县级以上人民政府食品安全监督管理部门和其他有关部门对网络食品交易活动的监测记录资料，经调查核实后", "本分句依上下文确定的适用主体", "", "作为对违法网络食品生产经营者实施行政处罚或者采取行政强制措施的依据", .choice⟩
theorem rule_17b6ffb4d880_63 (e : Evidence) :
    review check_17b6ffb4d880_63 e = outcome check_17b6ffb4d880_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_17b6ffb4d880_63.context = .yes ∧ e.party check_17b6ffb4d880_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17b6ffb4d880_63.action = .yes ∧ qualification check_17b6ffb4d880_63 e = .yes :=
  review_iff check_17b6ffb4d880_63 e
example : tests check_17b6ffb4d880_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十六条（节选）　乡镇、街道市场监督管理机构在执法过程中可以作出警告、五百元以下罚款的决定。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5651f64cedf_46 : Rule :=
  ⟨"乡镇、街道市场监督管理机构在执法过程中", "本分句依上下文确定的适用主体", "", "作出警告、五百元以下罚款的决定", .choice⟩
theorem rule_a5651f64cedf_46 (e : Evidence) :
    review check_a5651f64cedf_46 e = outcome check_a5651f64cedf_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5651f64cedf_46.context = .yes ∧ e.party check_a5651f64cedf_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5651f64cedf_46.action = .yes ∧ qualification check_a5651f64cedf_46 e = .yes :=
  review_iff check_a5651f64cedf_46 e
example : tests check_a5651f64cedf_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
