import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四条（节选）　自贸试验区可以根据国家战略发展要求和国际国内产业发展趋势，对片区产业发展重点领域进行动态调整。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2f6b02d9abf_4 : Rule :=
  ⟨"自贸试验区", "本分句依上下文确定的适用主体", "", "根据国家战略发展要求和国际国内产业发展趋势，对片区产业发展重点领域进行动态调整", .choice⟩
theorem rule_d2f6b02d9abf_4 (e : Evidence) :
    review check_d2f6b02d9abf_4 e = outcome check_d2f6b02d9abf_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2f6b02d9abf_4.context = .yes ∧ e.party check_d2f6b02d9abf_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2f6b02d9abf_4.action = .yes ∧ qualification check_d2f6b02d9abf_4 e = .yes :=
  review_iff check_d2f6b02d9abf_4 e
example : tests check_d2f6b02d9abf_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二十条（节选）　代表对于确定的候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_42ec4a660a56_20 : Rule :=
  ⟨"代表对于确定的候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_42ec4a660a56_20 (e : Evidence) :
    review check_42ec4a660a56_20 e = outcome check_42ec4a660a56_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_42ec4a660a56_20.context = .yes ∧ e.party check_42ec4a660a56_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42ec4a660a56_20.action = .yes ∧ qualification check_42ec4a660a56_20 e = .yes :=
  review_iff check_42ec4a660a56_20 e
example : tests check_42ec4a660a56_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第十二条（节选）　禁止在农田捕捉青蛙等野生有益生物，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0da9261f43f9_12 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在农田捕捉青蛙等野生有益生物", .ban⟩
theorem rule_0da9261f43f9_12 (e : Evidence) :
    review check_0da9261f43f9_12 e = outcome check_0da9261f43f9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0da9261f43f9_12.context = .yes ∧ e.party check_0da9261f43f9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0da9261f43f9_12.action = .yes ∧ qualification check_0da9261f43f9_12 e = .yes :=
  review_iff check_0da9261f43f9_12 e
example : tests check_0da9261f43f9_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第三十五条（节选）　受伤害学生、学生父母或者其他监护人可以参加学生人身伤害事故的调查，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9d2f422ff47c_35 : Rule :=
  ⟨"受伤害学生、学生父母或者其他监护人", "本分句依上下文确定的适用主体", "", "参加学生人身伤害事故的调查", .choice⟩
theorem rule_9d2f422ff47c_35 (e : Evidence) :
    review check_9d2f422ff47c_35 e = outcome check_9d2f422ff47c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2f422ff47c_35.context = .yes ∧ e.party check_9d2f422ff47c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2f422ff47c_35.action = .yes ∧ qualification check_9d2f422ff47c_35 e = .yes :=
  review_iff check_9d2f422ff47c_35 e
example : tests check_9d2f422ff47c_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二十四条（节选）　前款单位应当将其产生的危险废物交由具备危险废物经营资质的单位处置。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc4674586c53_24 : Rule :=
  ⟨"本条适用范围与共同条件", "前款单位", "", "将其产生的危险废物交由具备危险废物经营资质的单位处置", .duty⟩
theorem rule_fc4674586c53_24 (e : Evidence) :
    review check_fc4674586c53_24 e = outcome check_fc4674586c53_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4674586c53_24.context = .yes ∧ e.party check_fc4674586c53_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4674586c53_24.action = .yes ∧ qualification check_fc4674586c53_24 e = .yes :=
  review_iff check_fc4674586c53_24 e
example : tests check_fc4674586c53_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十二条（节选）　根据居民意见，也可以由每个居民小组选举代表二至三人选举产生。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6751b24836d2_12 : Rule :=
  ⟨"根据居民意见，也", "本分句依上下文确定的适用主体", "", "由每个居民小组选举代表二至三人选举产生", .choice⟩
theorem rule_6751b24836d2_12 (e : Evidence) :
    review check_6751b24836d2_12 e = outcome check_6751b24836d2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6751b24836d2_12.context = .yes ∧ e.party check_6751b24836d2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6751b24836d2_12.action = .yes ∧ qualification check_6751b24836d2_12 e = .yes :=
  review_iff check_6751b24836d2_12 e
example : tests check_6751b24836d2_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十三条（节选）　居民委员会主任、副主任和委员的当选人少于应选人名额时，可以在没有当选的正式候选人中另行选举，以得票多的当选，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6751b24836d2_13 : Rule :=
  ⟨"居民委员会主任、副主任和委员的当选人少于应选人名额时，", "本分句依上下文确定的适用主体", "", "在没有当选的正式候选人中另行选举，以得票多的当选", .choice⟩
theorem rule_6751b24836d2_13 (e : Evidence) :
    review check_6751b24836d2_13 e = outcome check_6751b24836d2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6751b24836d2_13.context = .yes ∧ e.party check_6751b24836d2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6751b24836d2_13.action = .yes ∧ qualification check_6751b24836d2_13 e = .yes :=
  review_iff check_6751b24836d2_13 e
example : tests check_6751b24836d2_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第十三条（节选）　对教龄满三十年的退休中小学教师，应当适当提高退休金，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_971b2ff5f8e6_13 : Rule :=
  ⟨"对教龄满三十年的退休中小学教师，", "本分句依上下文确定的适用主体", "", "适当提高退休金", .duty⟩
theorem rule_971b2ff5f8e6_13 (e : Evidence) :
    review check_971b2ff5f8e6_13 e = outcome check_971b2ff5f8e6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_971b2ff5f8e6_13.context = .yes ∧ e.party check_971b2ff5f8e6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_971b2ff5f8e6_13.action = .yes ∧ qualification check_971b2ff5f8e6_13 e = .yes :=
  review_iff check_971b2ff5f8e6_13 e
example : tests check_971b2ff5f8e6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第二十四条（节选）　互联网信息服务提供者应当建立信息巡查制度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_796b1feae33f_24 : Rule :=
  ⟨"互联网信息服务提供者", "本分句依上下文确定的适用主体", "", "建立信息巡查制度", .duty⟩
theorem rule_796b1feae33f_24 (e : Evidence) :
    review check_796b1feae33f_24 e = outcome check_796b1feae33f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_796b1feae33f_24.context = .yes ∧ e.party check_796b1feae33f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_796b1feae33f_24.action = .yes ∧ qualification check_796b1feae33f_24 e = .yes :=
  review_iff check_796b1feae33f_24 e
example : tests check_796b1feae33f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十七条（节选）　不可移动文物的使用单位，必须遵守不改变文物原状的原则，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_62f449e0197c_17 : Rule :=
  ⟨"不可移动文物的使用单位，", "本分句依上下文确定的适用主体", "", "遵守不改变文物原状的原则", .duty⟩
theorem rule_62f449e0197c_17 (e : Evidence) :
    review check_62f449e0197c_17 e = outcome check_62f449e0197c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_62f449e0197c_17.context = .yes ∧ e.party check_62f449e0197c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62f449e0197c_17.action = .yes ∧ qualification check_62f449e0197c_17 e = .yes :=
  review_iff check_62f449e0197c_17 e
example : tests check_62f449e0197c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第十一条（节选）　消费者有权通过平等协商确定交易条件，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9719d3949c56_11 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "通过平等协商确定交易条件", .right⟩
theorem rule_9719d3949c56_11 (e : Evidence) :
    review check_9719d3949c56_11 e = outcome check_9719d3949c56_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9719d3949c56_11.context = .yes ∧ e.party check_9719d3949c56_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9719d3949c56_11.action = .yes ∧ qualification check_9719d3949c56_11 e = .yes :=
  review_iff check_9719d3949c56_11 e
example : tests check_9719d3949c56_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十九条（节选）　金融产品经营者应当以通俗易懂的语言，及时、真实、准确、全面地向金融消费者披露可能影响其决策的信息，充分提示风险，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9719d3949c56_39 : Rule :=
  ⟨"本条适用范围与共同条件", "金融产品经营者", "", "以通俗易懂的语言，及时、真实、准确、全面地向金融消费者披露可能影响其决策的信息，充分提示风险", .duty⟩
theorem rule_9719d3949c56_39 (e : Evidence) :
    review check_9719d3949c56_39 e = outcome check_9719d3949c56_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_9719d3949c56_39.context = .yes ∧ e.party check_9719d3949c56_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9719d3949c56_39.action = .yes ∧ qualification check_9719d3949c56_39 e = .yes :=
  review_iff check_9719d3949c56_39 e
example : tests check_9719d3949c56_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第七条（节选）　渔政检查人员执行渔业渔政主管部门及其所属渔政监督管理机构交付的任务，有权对渔获物、渔业证件、渔船、渔具、捕鱼方法以及渔用配合饲料、渔用药品进行监督检查。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_120c656d809b_7 : Rule :=
  ⟨"渔政检查人员执行渔业渔政主管部门及其所属渔政监督管理机构交付的任务，", "本分句依上下文确定的适用主体", "", "对渔获物、渔业证件、渔船、渔具、捕鱼方法以及渔用配合饲料、渔用药品进行监督检查", .right⟩
theorem rule_120c656d809b_7 (e : Evidence) :
    review check_120c656d809b_7 e = outcome check_120c656d809b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_120c656d809b_7.context = .yes ∧ e.party check_120c656d809b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_120c656d809b_7.action = .yes ∧ qualification check_120c656d809b_7 e = .yes :=
  review_iff check_120c656d809b_7 e
example : tests check_120c656d809b_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第十条（节选）　各级人民政府对具有代表性的各种类型的自然生态系统区域，珍稀、濒危的野生动植物自然分布区域，重要的水源涵养区域，具有重大科学文化价值的地质构造、著名溶洞和化石分布区、天坑、温泉等自然遗迹，以及人文遗迹、古树名木，应当采取措施予以保护，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_42e9a6b7bb1e_10 : Rule :=
  ⟨"各级人民政府对具有代表性的各种类型的自然生态系统区域，珍稀、濒危的野生动植物自然分布区域，重要的水源涵养区域，具有重大科学文化价值的地质构造、著名溶洞和化石分布区、天坑、温泉等自然遗迹，以及人文遗迹、古树名木，", "本分句依上下文确定的适用主体", "", "采取措施予以保护", .duty⟩
theorem rule_42e9a6b7bb1e_10 (e : Evidence) :
    review check_42e9a6b7bb1e_10 e = outcome check_42e9a6b7bb1e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_42e9a6b7bb1e_10.context = .yes ∧ e.party check_42e9a6b7bb1e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42e9a6b7bb1e_10.action = .yes ∧ qualification check_42e9a6b7bb1e_10 e = .yes :=
  review_iff check_42e9a6b7bb1e_10 e
example : tests check_42e9a6b7bb1e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第十一条（节选）　探矿权人可以在划定的勘查作业区内对符合规定的矿床进行边探边采，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f909db27834b_11 : Rule :=
  ⟨"探矿权人", "本分句依上下文确定的适用主体", "", "在划定的勘查作业区内对符合规定的矿床进行边探边采", .choice⟩
theorem rule_f909db27834b_11 (e : Evidence) :
    review check_f909db27834b_11 e = outcome check_f909db27834b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f909db27834b_11.context = .yes ∧ e.party check_f909db27834b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f909db27834b_11.action = .yes ∧ qualification check_f909db27834b_11 e = .yes :=
  review_iff check_f909db27834b_11 e
example : tests check_f909db27834b_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第十二条（节选）　社会保险基金之间不得相互挤占和调剂，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6201debd981a_12 : Rule :=
  ⟨"社会保险基金之间", "本分句依上下文确定的适用主体", "", "相互挤占和调剂", .ban⟩
theorem rule_6201debd981a_12 (e : Evidence) :
    review check_6201debd981a_12 e = outcome check_6201debd981a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6201debd981a_12.context = .yes ∧ e.party check_6201debd981a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6201debd981a_12.action = .yes ∧ qualification check_6201debd981a_12 e = .yes :=
  review_iff check_6201debd981a_12 e
example : tests check_6201debd981a_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第三十一条（节选）　信用主体享有查询和复制自身社会信用信息的权利，有权知晓与其相关的社会信用信息的征集、使用等情况，以及其信用报告载明的信息来源和变动理由。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_891491d45673_31 : Rule :=
  ⟨"信用主体享有查询和复制自身社会信用信息的权利，", "本分句依上下文确定的适用主体", "", "知晓与其相关的社会信用信息的征集、使用等情况，以及其信用报告载明的信息来源和变动理由", .right⟩
theorem rule_891491d45673_31 (e : Evidence) :
    review check_891491d45673_31 e = outcome check_891491d45673_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_891491d45673_31.context = .yes ∧ e.party check_891491d45673_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_891491d45673_31.action = .yes ∧ qualification check_891491d45673_31 e = .yes :=
  review_iff check_891491d45673_31 e
example : tests check_891491d45673_31 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
