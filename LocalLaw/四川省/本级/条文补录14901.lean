import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第三条（节选）　医疗机构应当关心爱护、平等对待患者，尊重患者人格尊严，保护患者隐私。
明示主体的整句履行义务
-/
def check_c250768a7f1e_3 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "关心爱护、平等对待患者，尊重患者人格尊严，保护患者隐私", .duty⟩
theorem rule_c250768a7f1e_3 (e : Evidence) :
    review check_c250768a7f1e_3 e = outcome check_c250768a7f1e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_3.context = .yes ∧ e.party check_c250768a7f1e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_3.action = .yes ∧ qualification check_c250768a7f1e_3 e = .yes :=
  review_iff check_c250768a7f1e_3 e
example : tests check_c250768a7f1e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第二十六条（节选）　医疗机构应当按照规定向原登记机关申请校验。
明示主体的整句履行义务
-/
def check_c250768a7f1e_26 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "按照规定向原登记机关申请校验", .duty⟩
theorem rule_c250768a7f1e_26 (e : Evidence) :
    review check_c250768a7f1e_26 e = outcome check_c250768a7f1e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_26.context = .yes ∧ e.party check_c250768a7f1e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_26.action = .yes ∧ qualification check_c250768a7f1e_26 e = .yes :=
  review_iff check_c250768a7f1e_26 e
example : tests check_c250768a7f1e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四十五条（节选）　危险废物经营单位应当将以填埋方式处置危险废物的情况记录簿报所在地生态环境主管部门永久保存。
明示主体的整句履行义务
-/
def check_4c3f3d7c25e8_45 : Rule :=
  ⟨"危险废物经营单位", "危险废物经营单位", "", "将以填埋方式处置危险废物的情况记录簿报所在地生态环境主管部门永久保存", .duty⟩
theorem rule_4c3f3d7c25e8_45 (e : Evidence) :
    review check_4c3f3d7c25e8_45 e = outcome check_4c3f3d7c25e8_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c3f3d7c25e8_45.context = .yes ∧ e.party check_4c3f3d7c25e8_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c3f3d7c25e8_45.action = .yes ∧ qualification check_4c3f3d7c25e8_45 e = .yes :=
  review_iff check_4c3f3d7c25e8_45 e
example : tests check_4c3f3d7c25e8_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十四条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当结合实际，根据涉及未成年人案件的特点，落实以案释法制度，利用办案各个环节宣讲法律，开展未成年人法治宣传教育工作。
明示主体的整句履行义务
-/
def check_fc14fff78fca_84 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "", "结合实际，根据涉及未成年人案件的特点，落实以案释法制度，利用办案各个环节宣讲法律，开展未成年人法治宣传教育工作", .duty⟩
theorem rule_fc14fff78fca_84 (e : Evidence) :
    review check_fc14fff78fca_84 e = outcome check_fc14fff78fca_84.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_84.context = .yes ∧ e.party check_fc14fff78fca_84.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_84.action = .yes ∧ qualification check_fc14fff78fca_84 e = .yes :=
  review_iff check_fc14fff78fca_84 e
example : tests check_fc14fff78fca_84 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十八条（节选）　有关组织和个人可以根据人民检察院的书面建议、家庭监护能力评估结果，对具有法定情形的未成年人的父母或者其他监护人，依法向人民法院申请撤销其监护资格。
明示主体的整句选择办理
-/
def check_fc14fff78fca_88 : Rule :=
  ⟨"有关组织和个人", "有关组织和个人", "", "根据人民检察院的书面建议、家庭监护能力评估结果，对具有法定情形的未成年人的父母或者其他监护人，依法向人民法院申请撤销其监护资格", .choice⟩
theorem rule_fc14fff78fca_88 (e : Evidence) :
    review check_fc14fff78fca_88 e = outcome check_fc14fff78fca_88.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_88.context = .yes ∧ e.party check_fc14fff78fca_88.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_88.action = .yes ∧ qualification check_fc14fff78fca_88 e = .yes :=
  review_iff check_fc14fff78fca_88 e
example : tests check_fc14fff78fca_88 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第三十二条（节选）　水利工程管理单位应当严格执行经批准的调度规程、汛期调度运用计划和应急预案。
明示主体的整句履行义务
-/
def check_1ef748246169_32 : Rule :=
  ⟨"水利工程管理单位", "水利工程管理单位", "", "严格执行经批准的调度规程、汛期调度运用计划和应急预案", .duty⟩
theorem rule_1ef748246169_32 (e : Evidence) :
    review check_1ef748246169_32 e = outcome check_1ef748246169_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ef748246169_32.context = .yes ∧ e.party check_1ef748246169_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ef748246169_32.action = .yes ∧ qualification check_1ef748246169_32 e = .yes :=
  review_iff check_1ef748246169_32 e
example : tests check_1ef748246169_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十四条（节选）　消防救援部门应当将文物古建筑周边的消防安全重点单位作为重点对象纳入监督检查计划，有针对性地开展火灾隐患排查。
明示主体的整句履行义务
-/
def check_f0d06874fe7c_34 : Rule :=
  ⟨"消防救援部门", "消防救援部门", "", "将文物古建筑周边的消防安全重点单位作为重点对象纳入监督检查计划，有针对性地开展火灾隐患排查", .duty⟩
theorem rule_f0d06874fe7c_34 (e : Evidence) :
    review check_f0d06874fe7c_34 e = outcome check_f0d06874fe7c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_34.context = .yes ∧ e.party check_f0d06874fe7c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_34.action = .yes ∧ qualification check_f0d06874fe7c_34 e = .yes :=
  review_iff check_f0d06874fe7c_34 e
example : tests check_f0d06874fe7c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第七十五条（节选）　消防救援部门可以委托符合条件的乡镇人民政府、街道办事处，对违反消防安全管理的行为依法实施行政处罚。
明示主体的整句选择办理
-/
def check_f0d06874fe7c_75 : Rule :=
  ⟨"消防救援部门", "消防救援部门", "", "委托符合条件的乡镇人民政府、街道办事处，对违反消防安全管理的行为依法实施行政处罚", .choice⟩
theorem rule_f0d06874fe7c_75 (e : Evidence) :
    review check_f0d06874fe7c_75 e = outcome check_f0d06874fe7c_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_75.context = .yes ∧ e.party check_f0d06874fe7c_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_75.action = .yes ∧ qualification check_f0d06874fe7c_75 e = .yes :=
  review_iff check_f0d06874fe7c_75 e
example : tests check_f0d06874fe7c_75 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第四十条（节选）　铁路沿线县级以上地方人民政府应当根据需要启动应急协调机制，会同铁路监督管理机构，组织应急管理、公安机关、交通运输、城市管理等部门和公共交通、环境卫生等单位，开展综合治理、交通疏解、突发事件应急处置等工作。
明示主体的整句履行义务
-/
def check_48c372b2187b_40 : Rule :=
  ⟨"铁路沿线县级以上地方人民政府", "铁路沿线县级以上地方人民政府", "", "根据需要启动应急协调机制，会同铁路监督管理机构，组织应急管理、公安机关、交通运输、城市管理等部门和公共交通、环境卫生等单位，开展综合治理、交通疏解、突发事件应急处置等工作", .duty⟩
theorem rule_48c372b2187b_40 (e : Evidence) :
    review check_48c372b2187b_40 e = outcome check_48c372b2187b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_48c372b2187b_40.context = .yes ∧ e.party check_48c372b2187b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48c372b2187b_40.action = .yes ∧ qualification check_48c372b2187b_40 e = .yes :=
  review_iff check_48c372b2187b_40 e
example : tests check_48c372b2187b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四十一条（节选）　县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构应当结合常务委员会组成人员的审议意见，向本级人民代表大会常务委员会提出关于本级决算草案的审查结果报告。
明示主体的整句履行义务
-/
def check_d224da2c6165_41 : Rule :=
  ⟨"县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构", "县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构", "", "结合常务委员会组成人员的审议意见，向本级人民代表大会常务委员会提出关于本级决算草案的审查结果报告", .duty⟩
theorem rule_d224da2c6165_41 (e : Evidence) :
    review check_d224da2c6165_41 e = outcome check_d224da2c6165_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_d224da2c6165_41.context = .yes ∧ e.party check_d224da2c6165_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d224da2c6165_41.action = .yes ∧ qualification check_d224da2c6165_41 e = .yes :=
  review_iff check_d224da2c6165_41 e
example : tests check_d224da2c6165_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第十七条（节选）　承担食品从业人员健康检查的医疗卫生机构应当协助县级人民政府市场监督管理等部门核实健康证明信息。
明示主体的整句履行义务
-/
def check_d040942681ff_17 : Rule :=
  ⟨"承担食品从业人员健康检查的医疗卫生机构", "承担食品从业人员健康检查的医疗卫生机构", "", "协助县级人民政府市场监督管理等部门核实健康证明信息", .duty⟩
theorem rule_d040942681ff_17 (e : Evidence) :
    review check_d040942681ff_17 e = outcome check_d040942681ff_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d040942681ff_17.context = .yes ∧ e.party check_d040942681ff_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d040942681ff_17.action = .yes ∧ qualification check_d040942681ff_17 e = .yes :=
  review_iff check_d040942681ff_17 e
example : tests check_d040942681ff_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三十条（节选）　公安机关交通管理部门和高速公路管理机构应当派员及时到达现场，依法处理。
明示主体的整句履行义务
-/
def check_e5669cdbddaf_30 : Rule :=
  ⟨"公安机关交通管理部门和高速公路管理机构", "公安机关交通管理部门和高速公路管理机构", "", "派员及时到达现场，依法处理", .duty⟩
theorem rule_e5669cdbddaf_30 (e : Evidence) :
    review check_e5669cdbddaf_30 e = outcome check_e5669cdbddaf_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5669cdbddaf_30.context = .yes ∧ e.party check_e5669cdbddaf_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5669cdbddaf_30.action = .yes ∧ qualification check_e5669cdbddaf_30 e = .yes :=
  review_iff check_e5669cdbddaf_30 e
example : tests check_e5669cdbddaf_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
