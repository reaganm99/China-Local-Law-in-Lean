import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第五条（节选）　建设国家生态文明高地，应当坚持党的领导，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a6481f2fc140_5 : Rule :=
  ⟨"建设国家生态文明高地，", "本分句依上下文确定的适用主体", "", "坚持党的领导", .duty⟩
theorem rule_a6481f2fc140_5 (e : Evidence) :
    review check_a6481f2fc140_5 e = outcome check_a6481f2fc140_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6481f2fc140_5.context = .yes ∧ e.party check_a6481f2fc140_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6481f2fc140_5.action = .yes ∧ qualification check_a6481f2fc140_5 e = .yes :=
  review_iff check_a6481f2fc140_5 e
example : tests check_a6481f2fc140_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十条（节选）　不得举办无历史传统惯例、不适应新时代社会发展进步要求的宗教活动，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_72b689561d53_40 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "举办无历史传统惯例、不适应新时代社会发展进步要求的宗教活动", .ban⟩
theorem rule_72b689561d53_40 (e : Evidence) :
    review check_72b689561d53_40 e = outcome check_72b689561d53_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b689561d53_40.context = .yes ∧ e.party check_72b689561d53_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b689561d53_40.action = .yes ∧ qualification check_72b689561d53_40 e = .yes :=
  review_iff check_72b689561d53_40 e
example : tests check_72b689561d53_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十三条（节选）　宗教团体、宗教院校、宗教活动场所各项收入应当存入单位银行结算账户，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_72b689561d53_53 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所各项收入", "本分句依上下文确定的适用主体", "", "存入单位银行结算账户", .duty⟩
theorem rule_72b689561d53_53 (e : Evidence) :
    review check_72b689561d53_53 e = outcome check_72b689561d53_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b689561d53_53.context = .yes ∧ e.party check_72b689561d53_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b689561d53_53.action = .yes ∧ qualification check_72b689561d53_53 e = .yes :=
  review_iff check_72b689561d53_53 e
example : tests check_72b689561d53_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当为未成年人提供安全的家庭生活环境，对未成年人进行交通出行和防欺凌、防诈骗、防拐卖、防性侵、防溺水、防火灾、防触电等方面的安全知识教育，防止未成年人受到伤害。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4bf38e4a815f_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "为未成年人提供安全的家庭生活环境，对未成年人进行交通出行和防欺凌、防诈骗、防拐卖、防性侵、防溺水、防火灾、防触电等方面的安全知识教育，防止未成年人受到伤害", .duty⟩
theorem rule_4bf38e4a815f_15 (e : Evidence) :
    review check_4bf38e4a815f_15 e = outcome check_4bf38e4a815f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bf38e4a815f_15.context = .yes ∧ e.party check_4bf38e4a815f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bf38e4a815f_15.action = .yes ∧ qualification check_4bf38e4a815f_15 e = .yes :=
  review_iff check_4bf38e4a815f_15 e
example : tests check_4bf38e4a815f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第四十六条（节选）　未成年人的父母或者其他监护人应当教育引导未成年人合理使用手机等电子产品，通过在智能终端产品上安装未成年人网络保护软件、选择适合未成年人的服务模式和管理功能等方式，合理安排未成年人使用网络的时间。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4bf38e4a815f_46 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "教育引导未成年人合理使用手机等电子产品，通过在智能终端产品上安装未成年人网络保护软件、选择适合未成年人的服务模式和管理功能等方式，合理安排未成年人使用网络的时间", .duty⟩
theorem rule_4bf38e4a815f_46 (e : Evidence) :
    review check_4bf38e4a815f_46 e = outcome check_4bf38e4a815f_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bf38e4a815f_46.context = .yes ∧ e.party check_4bf38e4a815f_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bf38e4a815f_46.action = .yes ∧ qualification check_4bf38e4a815f_46 e = .yes :=
  review_iff check_4bf38e4a815f_46 e
example : tests check_4bf38e4a815f_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十九条（节选）　属于集体和个人所有的对国家和社会具有保存价值的或者保密的档案，禁止出卖或者赠送给外国人和外国组织。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2baa97a9bbce_39 : Rule :=
  ⟨"属于集体和个人所有的对国家和社会具有保存价值的或者保密的档案，", "本分句依上下文确定的适用主体", "", "出卖或者赠送给外国人和外国组织", .ban⟩
theorem rule_2baa97a9bbce_39 (e : Evidence) :
    review check_2baa97a9bbce_39 e = outcome check_2baa97a9bbce_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2baa97a9bbce_39.context = .yes ∧ e.party check_2baa97a9bbce_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2baa97a9bbce_39.action = .yes ∧ qualification check_2baa97a9bbce_39 e = .yes :=
  review_iff check_2baa97a9bbce_39 e
example : tests check_2baa97a9bbce_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三十五条（节选）　国家规定或者经营者承诺实行包退、包换、包修的商品，经营者在出售时应当开箱检验，正确调试，介绍使用维护事项、“三包”方式及修理单位，提供有效发票和“三包”凭证。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eb986fca3ed3_35 : Rule :=
  ⟨"国家规定或者经营者承诺实行包退、包换、包修的商品，经营者在出售时", "本分句依上下文确定的适用主体", "", "开箱检验，正确调试，介绍使用维护事项、“三包”方式及修理单位，提供有效发票和“三包”凭证", .duty⟩
theorem rule_eb986fca3ed3_35 (e : Evidence) :
    review check_eb986fca3ed3_35 e = outcome check_eb986fca3ed3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb986fca3ed3_35.context = .yes ∧ e.party check_eb986fca3ed3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb986fca3ed3_35.action = .yes ∧ qualification check_eb986fca3ed3_35 e = .yes :=
  review_iff check_eb986fca3ed3_35 e
example : tests check_eb986fca3ed3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二十八条（节选）　禁止捕杀、伤害国家或者自治区重点保护水生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aa2f8c3a4e9c_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "捕杀、伤害国家或者自治区重点保护水生野生动物", .ban⟩
theorem rule_aa2f8c3a4e9c_28 (e : Evidence) :
    review check_aa2f8c3a4e9c_28 e = outcome check_aa2f8c3a4e9c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa2f8c3a4e9c_28.context = .yes ∧ e.party check_aa2f8c3a4e9c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa2f8c3a4e9c_28.action = .yes ∧ qualification check_aa2f8c3a4e9c_28 e = .yes :=
  review_iff check_aa2f8c3a4e9c_28 e
example : tests check_aa2f8c3a4e9c_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十九条（节选）　在限期内未能结束的，经自治区劳动行政主管部门批准可以延期90日。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6dd67b2d6b66_49 : Rule :=
  ⟨"在限期内未能结束的，经自治区劳动行政主管部门批准", "本分句依上下文确定的适用主体", "", "延期90日", .choice⟩
theorem rule_6dd67b2d6b66_49 (e : Evidence) :
    review check_6dd67b2d6b66_49 e = outcome check_6dd67b2d6b66_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd67b2d6b66_49.context = .yes ∧ e.party check_6dd67b2d6b66_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd67b2d6b66_49.action = .yes ∧ qualification check_6dd67b2d6b66_49 e = .yes :=
  review_iff check_6dd67b2d6b66_49 e
example : tests check_6dd67b2d6b66_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第四十八条（节选）　该国家工作人员的任免机关或者监察机关应当依法及时作出决定，并将结果书面抄送县级以上人民政府统计机构。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e43192586c54_48 : Rule :=
  ⟨"本条适用范围与共同条件", "该国家工作人员的任免机关或者监察机关", "", "依法及时作出决定，并将结果书面抄送县级以上人民政府统计机构", .duty⟩
theorem rule_e43192586c54_48 (e : Evidence) :
    review check_e43192586c54_48 e = outcome check_e43192586c54_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_e43192586c54_48.context = .yes ∧ e.party check_e43192586c54_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e43192586c54_48.action = .yes ∧ qualification check_e43192586c54_48 e = .yes :=
  review_iff check_e43192586c54_48 e
example : tests check_e43192586c54_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第十条（节选）　中等职业学校优秀毕业生，由学校推荐，经市(地)教育行政部门审核，自治区教育行政部门批准，可以免试进入相关高等职业学校的相关专业学习。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_35d7427320a8_10 : Rule :=
  ⟨"中等职业学校优秀毕业生，由学校推荐，经市(地)教育行政部门审核，自治区教育行政部门批准，", "本分句依上下文确定的适用主体", "", "免试进入相关高等职业学校的相关专业学习", .choice⟩
theorem rule_35d7427320a8_10 (e : Evidence) :
    review check_35d7427320a8_10 e = outcome check_35d7427320a8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_35d7427320a8_10.context = .yes ∧ e.party check_35d7427320a8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35d7427320a8_10.action = .yes ∧ qualification check_35d7427320a8_10 e = .yes :=
  review_iff check_35d7427320a8_10 e
example : tests check_35d7427320a8_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十七条（节选）　因地质勘探、科学考察、工程测绘等活动确需离开固定公路线在草原上行驶的，应当事先向所在地县级人民政府草原行政主管部门报告行驶区域和行驶路线，并按照报告的行驶区域和行驶路线在草原上行驶。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8d22e6f31869_37 : Rule :=
  ⟨"因地质勘探、科学考察、工程测绘等活动确需离开固定公路线在草原上行驶的，", "本分句依上下文确定的适用主体", "", "事先向所在地县级人民政府草原行政主管部门报告行驶区域和行驶路线，并按照报告的行驶区域和行驶路线在草原上行驶", .duty⟩
theorem rule_8d22e6f31869_37 (e : Evidence) :
    review check_8d22e6f31869_37 e = outcome check_8d22e6f31869_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d22e6f31869_37.context = .yes ∧ e.party check_8d22e6f31869_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d22e6f31869_37.action = .yes ∧ qualification check_8d22e6f31869_37 e = .yes :=
  review_iff check_8d22e6f31869_37 e
example : tests check_8d22e6f31869_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第八条（节选）　各市（地）、县级以上人民政府的林业行政主管部门，应当设立与工作任务相适应的管理机构或专管人员，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87584af74f84_8 : Rule :=
  ⟨"各市（地）、县级以上人民政府的林业行政主管部门，", "本分句依上下文确定的适用主体", "", "设立与工作任务相适应的管理机构或专管人员", .duty⟩
theorem rule_87584af74f84_8 (e : Evidence) :
    review check_87584af74f84_8 e = outcome check_87584af74f84_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_87584af74f84_8.context = .yes ∧ e.party check_87584af74f84_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87584af74f84_8.action = .yes ∧ qualification check_87584af74f84_8 e = .yes :=
  review_iff check_87584af74f84_8 e
example : tests check_87584af74f84_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十一条（节选）　禁止污染野生动物生存环境；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87584af74f84_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "污染野生动物生存环境", .ban⟩
theorem rule_87584af74f84_11 (e : Evidence) :
    review check_87584af74f84_11 e = outcome check_87584af74f84_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_87584af74f84_11.context = .yes ∧ e.party check_87584af74f84_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87584af74f84_11.action = .yes ∧ qualification check_87584af74f84_11 e = .yes :=
  review_iff check_87584af74f84_11 e
example : tests check_87584af74f84_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十八条（节选）　公安机关、人民检察院、人民法院办理未成年人刑事案件，应当根据未成年人的生理、心理特点，结合其平常表现、家庭情况、犯罪原因、悔罪态度等开展法治教育，预防未成年人重新犯罪。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7d1c1323c52_28 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人刑事案件，", "本分句依上下文确定的适用主体", "", "根据未成年人的生理、心理特点，结合其平常表现、家庭情况、犯罪原因、悔罪态度等开展法治教育，预防未成年人重新犯罪", .duty⟩
theorem rule_b7d1c1323c52_28 (e : Evidence) :
    review check_b7d1c1323c52_28 e = outcome check_b7d1c1323c52_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_28.context = .yes ∧ e.party check_b7d1c1323c52_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_28.action = .yes ∧ qualification check_b7d1c1323c52_28 e = .yes :=
  review_iff check_b7d1c1323c52_28 e
example : tests check_b7d1c1323c52_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十四条（节选）　未成年人的父母或者其他监护人和学校、村（居）民委员会对接受社区矫正、刑满释放和解除矫正的未成年人，应当采取有效的帮教措施，协助司法行政部门以及有关部门做好安置帮教工作。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7d1c1323c52_34 : Rule :=
  ⟨"未成年人的父母或者其他监护人和学校、村（居）民委员会对接受社区矫正、刑满释放和解除矫正的未成年人，", "本分句依上下文确定的适用主体", "", "采取有效的帮教措施，协助司法行政部门以及有关部门做好安置帮教工作", .duty⟩
theorem rule_b7d1c1323c52_34 (e : Evidence) :
    review check_b7d1c1323c52_34 e = outcome check_b7d1c1323c52_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_34.context = .yes ∧ e.party check_b7d1c1323c52_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_34.action = .yes ∧ qualification check_b7d1c1323c52_34 e = .yes :=
  review_iff check_b7d1c1323c52_34 e
example : tests check_b7d1c1323c52_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三十八条（节选）　公安机关负责指导有关单位开展重点防控工作，进行监督检查，对治安薄弱环节和突出问题提出整改意见，相关单位应当按期完成整改。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_80f33d97f99c_38 : Rule :=
  ⟨"公安机关负责指导有关单位开展重点防控工作，进行监督检查，对治安薄弱环节和突出问题提出整改意见", "相关单位", "", "按期完成整改", .duty⟩
theorem rule_80f33d97f99c_38 (e : Evidence) :
    review check_80f33d97f99c_38 e = outcome check_80f33d97f99c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f33d97f99c_38.context = .yes ∧ e.party check_80f33d97f99c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f33d97f99c_38.action = .yes ∧ qualification check_80f33d97f99c_38 e = .yes :=
  review_iff check_80f33d97f99c_38 e
example : tests check_80f33d97f99c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十四条（节选）　歌舞娱乐场所的边界噪声不得超过国家规定的环境噪声排放标准，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b62d991f8e76_24 : Rule :=
  ⟨"歌舞娱乐场所的边界噪声", "本分句依上下文确定的适用主体", "", "超过国家规定的环境噪声排放标准", .ban⟩
theorem rule_b62d991f8e76_24 (e : Evidence) :
    review check_b62d991f8e76_24 e = outcome check_b62d991f8e76_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b62d991f8e76_24.context = .yes ∧ e.party check_b62d991f8e76_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b62d991f8e76_24.action = .yes ∧ qualification check_b62d991f8e76_24 e = .yes :=
  review_iff check_b62d991f8e76_24 e
example : tests check_b62d991f8e76_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二十二条（节选）　禁止向湿地引进和放生外来物种；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78fb7a790ec8_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向湿地引进和放生外来物种", .ban⟩
theorem rule_78fb7a790ec8_22 (e : Evidence) :
    review check_78fb7a790ec8_22 e = outcome check_78fb7a790ec8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_78fb7a790ec8_22.context = .yes ∧ e.party check_78fb7a790ec8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78fb7a790ec8_22.action = .yes ∧ qualification check_78fb7a790ec8_22 e = .yes :=
  review_iff check_78fb7a790ec8_22 e
example : tests check_78fb7a790ec8_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第五十二条（节选）　对当事人不能自行移动车辆的，交通警察应当将车辆移至不妨碍交通的地点。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd73cbb174f5_52 : Rule :=
  ⟨"对当事人不能自行移动车辆的，交通警察", "本分句依上下文确定的适用主体", "", "将车辆移至不妨碍交通的地点", .duty⟩
theorem rule_cd73cbb174f5_52 (e : Evidence) :
    review check_cd73cbb174f5_52 e = outcome check_cd73cbb174f5_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_52.context = .yes ∧ e.party check_cd73cbb174f5_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_52.action = .yes ∧ qualification check_cd73cbb174f5_52 e = .yes :=
  review_iff check_cd73cbb174f5_52 e
example : tests check_cd73cbb174f5_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第五十七条（节选）　交通警察在执行职务时应当穿着制式服装，佩戴人民警察标志，做到举止端庄、警容严整，使用规范文明执法用语。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd73cbb174f5_57 : Rule :=
  ⟨"交通警察在执行职务时", "本分句依上下文确定的适用主体", "", "穿着制式服装，佩戴人民警察标志，做到举止端庄、警容严整，使用规范文明执法用语", .duty⟩
theorem rule_cd73cbb174f5_57 (e : Evidence) :
    review check_cd73cbb174f5_57 e = outcome check_cd73cbb174f5_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_57.context = .yes ∧ e.party check_cd73cbb174f5_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_57.action = .yes ∧ qualification check_cd73cbb174f5_57 e = .yes :=
  review_iff check_cd73cbb174f5_57 e
example : tests check_cd73cbb174f5_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第六十三条（节选）　公安机关交通管理部门作出罚款处罚决定，应当向被处罚人出具由自治区财政部门统一印制的罚没票据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd73cbb174f5_63 : Rule :=
  ⟨"公安机关交通管理部门作出罚款处罚决定，", "本分句依上下文确定的适用主体", "", "向被处罚人出具由自治区财政部门统一印制的罚没票据", .duty⟩
theorem rule_cd73cbb174f5_63 (e : Evidence) :
    review check_cd73cbb174f5_63 e = outcome check_cd73cbb174f5_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_63.context = .yes ∧ e.party check_cd73cbb174f5_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_63.action = .yes ∧ qualification check_cd73cbb174f5_63 e = .yes :=
  review_iff check_cd73cbb174f5_63 e
example : tests check_cd73cbb174f5_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第六十一条（节选）　对快递企业，邮政管理机构还可以责令停业整顿直至吊销其快递业务经营许可证。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d2d1d5d9e34_61 : Rule :=
  ⟨"对快递企业，邮政管理机构还", "本分句依上下文确定的适用主体", "", "责令停业整顿直至吊销其快递业务经营许可证", .choice⟩
theorem rule_0d2d1d5d9e34_61 (e : Evidence) :
    review check_0d2d1d5d9e34_61 e = outcome check_0d2d1d5d9e34_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d1d5d9e34_61.context = .yes ∧ e.party check_0d2d1d5d9e34_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d1d5d9e34_61.action = .yes ∧ qualification check_0d2d1d5d9e34_61 e = .yes :=
  review_iff check_0d2d1d5d9e34_61 e
example : tests check_0d2d1d5d9e34_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
