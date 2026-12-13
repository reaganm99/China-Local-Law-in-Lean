import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第十五条（节选）　依照前款规定恢复链接或者服务的，电子商务平台经营者可以要求平台内经营者提供担保。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_710ef395e3dc_15 : Rule :=
  ⟨"依照前款规定恢复链接或者服务的", "电子商务平台经营者", "", "要求平台内经营者提供担保", .choice⟩
theorem rule_710ef395e3dc_15 (e : Evidence) :
    review check_710ef395e3dc_15 e = outcome check_710ef395e3dc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_710ef395e3dc_15.context = .yes ∧ e.party check_710ef395e3dc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_710ef395e3dc_15.action = .yes ∧ qualification check_710ef395e3dc_15 e = .yes :=
  review_iff check_710ef395e3dc_15 e
example : tests check_710ef395e3dc_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第二十七条（节选）　市政工程施工、举办大型公共活动、重大节日活动、实施交通管制等影响公共汽车电车线路运营的，公安等有关行政管理部门应当以书面形式及时通知交通行政主管部门，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ac70a1a9a5c4_27 : Rule :=
  ⟨"市政工程施工、举办大型公共活动、重大节日活动、实施交通管制等影响公共汽车电车线路运营的", "公安等有关行政管理部门", "", "以书面形式及时通知交通行政主管部门", .duty⟩
theorem rule_ac70a1a9a5c4_27 (e : Evidence) :
    review check_ac70a1a9a5c4_27 e = outcome check_ac70a1a9a5c4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac70a1a9a5c4_27.context = .yes ∧ e.party check_ac70a1a9a5c4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac70a1a9a5c4_27.action = .yes ∧ qualification check_ac70a1a9a5c4_27 e = .yes :=
  review_iff check_ac70a1a9a5c4_27 e
example : tests check_ac70a1a9a5c4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第二十三条（节选）　养犬人应当妥善管理和饲养犬只，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c559b71113f0_23 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "妥善管理和饲养犬只", .duty⟩
theorem rule_c559b71113f0_23 (e : Evidence) :
    review check_c559b71113f0_23 e = outcome check_c559b71113f0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c559b71113f0_23.context = .yes ∧ e.party check_c559b71113f0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c559b71113f0_23.action = .yes ∧ qualification check_c559b71113f0_23 e = .yes :=
  review_iff check_c559b71113f0_23 e
example : tests check_c559b71113f0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第九条（节选）　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c864b564e634_9 : Rule :=
  ⟨"在市人民代表大会闭会期间", "常务委员会", "", "对市人民代表大会制定的地方性法规进行部分补充和修改", .choice⟩
theorem rule_c864b564e634_9 (e : Evidence) :
    review check_c864b564e634_9 e = outcome check_c864b564e634_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c864b564e634_9.context = .yes ∧ e.party check_c864b564e634_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c864b564e634_9.action = .yes ∧ qualification check_c864b564e634_9 e = .yes :=
  review_iff check_c864b564e634_9 e
example : tests check_c864b564e634_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第十四条（节选）　城市管理综合执法人员在执行职务时不得侵害当事人的合法权益，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cc21165aaf13_14 : Rule :=
  ⟨"城市管理综合执法人员在执行职务时", "本分句依上下文确定的适用主体", "", "侵害当事人的合法权益", .ban⟩
theorem rule_cc21165aaf13_14 (e : Evidence) :
    review check_cc21165aaf13_14 e = outcome check_cc21165aaf13_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc21165aaf13_14.context = .yes ∧ e.party check_cc21165aaf13_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc21165aaf13_14.action = .yes ∧ qualification check_cc21165aaf13_14 e = .yes :=
  review_iff check_cc21165aaf13_14 e
example : tests check_cc21165aaf13_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第五十条（节选）　学校安全事故发生后，任何单位和个人应当依法处理纠纷，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ae4730b3c2da_50 : Rule :=
  ⟨"学校安全事故发生后", "任何单位和个人", "依法", "处理纠纷", .duty⟩
theorem rule_ae4730b3c2da_50 (e : Evidence) :
    review check_ae4730b3c2da_50 e = outcome check_ae4730b3c2da_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae4730b3c2da_50.context = .yes ∧ e.party check_ae4730b3c2da_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae4730b3c2da_50.action = .yes ∧ qualification check_ae4730b3c2da_50 e = .yes :=
  review_iff check_ae4730b3c2da_50 e
example : tests check_ae4730b3c2da_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十条（节选）　工会有权对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74b8b6e1b7e0_20 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查", .right⟩
theorem rule_74b8b6e1b7e0_20 (e : Evidence) :
    review check_74b8b6e1b7e0_20 e = outcome check_74b8b6e1b7e0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_74b8b6e1b7e0_20.context = .yes ∧ e.party check_74b8b6e1b7e0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74b8b6e1b7e0_20.action = .yes ∧ qualification check_74b8b6e1b7e0_20 e = .yes :=
  review_iff check_74b8b6e1b7e0_20 e
example : tests check_74b8b6e1b7e0_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十九条（节选）　人民法院、人民检察院、公安机关、国家安全部门、司法行政部门等应当依法预防和惩治套路贷、网络贩毒、网络赌博、侵犯公民个人信息、侵犯知识产权、制售假冒伪劣商品、污染环境、破坏野生动物资源等违法犯罪活动。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_139a36455d9b_29 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、国家安全部门、司法行政部门等", "本分句依上下文确定的适用主体", "依法", "预防和惩治套路贷、网络贩毒、网络赌博、侵犯公民个人信息、侵犯知识产权、制售假冒伪劣商品、污染环境、破坏野生动物资源等违法犯罪活动", .duty⟩
theorem rule_139a36455d9b_29 (e : Evidence) :
    review check_139a36455d9b_29 e = outcome check_139a36455d9b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_139a36455d9b_29.context = .yes ∧ e.party check_139a36455d9b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_139a36455d9b_29.action = .yes ∧ qualification check_139a36455d9b_29 e = .yes :=
  review_iff check_139a36455d9b_29 e
example : tests check_139a36455d9b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第十九条（节选）　房屋、规划、消防、来穗人员、城市管理综合执法等行政管理部门和公安机关、街道办事处、镇人民政府及其工作人员应当对在房屋租赁管理中获得的信息，依法做好保密工作，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_10f9a8bd0f4f_19 : Rule :=
  ⟨"本条适用范围与共同条件", "房屋、规划、消防、来穗人员、城市管理综合执法等行政管理部门和公安机关、街道办事处、镇人民政府及其工作人员", "", "对在房屋租赁管理中获得的信息，依法做好保密工作", .duty⟩
theorem rule_10f9a8bd0f4f_19 (e : Evidence) :
    review check_10f9a8bd0f4f_19 e = outcome check_10f9a8bd0f4f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_10f9a8bd0f4f_19.context = .yes ∧ e.party check_10f9a8bd0f4f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10f9a8bd0f4f_19.action = .yes ∧ qualification check_10f9a8bd0f4f_19 e = .yes :=
  review_iff check_10f9a8bd0f4f_19 e
example : tests check_10f9a8bd0f4f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第三十一条（节选）　教育或者人力资源和社会保障行政管理部门应当制定未成年学生在前款规定的时间段内入校、留校的安全管理规定并监督实施。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d166b0c88325_31 : Rule :=
  ⟨"本条适用范围与共同条件", "教育或者人力资源和社会保障行政管理部门", "", "制定未成年学生在前款规定的时间段内入校、留校的安全管理规定并监督实施", .duty⟩
theorem rule_d166b0c88325_31 (e : Evidence) :
    review check_d166b0c88325_31 e = outcome check_d166b0c88325_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d166b0c88325_31.context = .yes ∧ e.party check_d166b0c88325_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d166b0c88325_31.action = .yes ∧ qualification check_d166b0c88325_31 e = .yes :=
  review_iff check_d166b0c88325_31 e
example : tests check_d166b0c88325_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第十四条（节选）　屠宰厂（场）接受委托代宰生猪，应当按照物价部门核准的项目和标准收费，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_03f283a6cda7_14 : Rule :=
  ⟨"屠宰厂（场）接受委托代宰生猪，", "本分句依上下文确定的适用主体", "", "按照物价部门核准的项目和标准收费", .duty⟩
theorem rule_03f283a6cda7_14 (e : Evidence) :
    review check_03f283a6cda7_14 e = outcome check_03f283a6cda7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f283a6cda7_14.context = .yes ∧ e.party check_03f283a6cda7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f283a6cda7_14.action = .yes ∧ qualification check_03f283a6cda7_14 e = .yes :=
  review_iff check_03f283a6cda7_14 e
example : tests check_03f283a6cda7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第四十七条（节选）　按照前款规定被处分的从事具体监督管理工作的人员，其所在单位应当将其调离原工作岗位。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_03f283a6cda7_47 : Rule :=
  ⟨"按照前款规定被处分的从事具体监督管理工作的人员", "其所在单位", "", "将其调离原工作岗位", .duty⟩
theorem rule_03f283a6cda7_47 (e : Evidence) :
    review check_03f283a6cda7_47 e = outcome check_03f283a6cda7_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f283a6cda7_47.context = .yes ∧ e.party check_03f283a6cda7_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f283a6cda7_47.action = .yes ∧ qualification check_03f283a6cda7_47 e = .yes :=
  review_iff check_03f283a6cda7_47 e
example : tests check_03f283a6cda7_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
