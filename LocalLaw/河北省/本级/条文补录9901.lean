import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十三条（节选）　常务委员会在监督司法机关工作中发现的特别重大典型违法问题，可以依法组织特定问题调查委员会进行调查。
可选行为记录
-/
def check_65abac0ec069_13 : Rule :=
  ⟨"常务委员会在监督司法机关工作中发现的特别重大典型违法问题，", "依法组织特定问题调查委员会进行调查", .ordinary⟩
theorem rule_65abac0ec069_13 (e : Evidence) :
    (review check_65abac0ec069_13 e = success check_65abac0ec069_13.mode ↔
      e.scope check_65abac0ec069_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_65abac0ec069_13 e = .yes ∧ e.actionRecord check_65abac0ec069_13.action = .yes) ∧
    (review check_65abac0ec069_13 e = .unused ↔
      e.scope check_65abac0ec069_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_65abac0ec069_13 e, unused_iff check_65abac0ec069_13 e⟩
example : tests check_65abac0ec069_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第十三条（节选）　省人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_e331197abdc3_13 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_e331197abdc3_13 (e : Evidence) :
    (review check_e331197abdc3_13 e = success check_e331197abdc3_13.mode ↔
      e.scope check_e331197abdc3_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e331197abdc3_13 e = .yes ∧ e.actionRecord check_e331197abdc3_13.action = .yes) ∧
    (review check_e331197abdc3_13 e = .unused ↔
      e.scope check_e331197abdc3_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e331197abdc3_13 e, unused_iff check_e331197abdc3_13 e⟩
example : tests check_e331197abdc3_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第三十四条（节选）　小微企业或者同行业企业比较集中的行业，可以由行业工会组织选派代表与行业协会或者行业企业推举的代表进行集体协商，签订行业性集体合同。
可选行为记录
-/
def check_2e375e61cdda_34 : Rule :=
  ⟨"小微企业或者同行业企业比较集中的行业，", "由行业工会组织选派代表与行业协会或者行业企业推举的代表进行集体协商，签订行业性集体合同", .ordinary⟩
theorem rule_2e375e61cdda_34 (e : Evidence) :
    (review check_2e375e61cdda_34 e = success check_2e375e61cdda_34.mode ↔
      e.scope check_2e375e61cdda_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2e375e61cdda_34 e = .yes ∧ e.actionRecord check_2e375e61cdda_34.action = .yes) ∧
    (review check_2e375e61cdda_34 e = .unused ↔
      e.scope check_2e375e61cdda_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2e375e61cdda_34 e, unused_iff check_2e375e61cdda_34 e⟩
example : tests check_2e375e61cdda_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四十二条（节选）　探索科技成果产权制度改革，可以通过奖励等办法将部分股权、知识产权等让渡给科研人员。
可选行为记录
-/
def check_71bf86719977_42 : Rule :=
  ⟨"探索科技成果产权制度改革，", "通过奖励等办法将部分股权、知识产权等让渡给科研人员", .ordinary⟩
theorem rule_71bf86719977_42 (e : Evidence) :
    (review check_71bf86719977_42 e = success check_71bf86719977_42.mode ↔
      e.scope check_71bf86719977_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_71bf86719977_42 e = .yes ∧ e.actionRecord check_71bf86719977_42.action = .yes) ∧
    (review check_71bf86719977_42 e = .unused ↔
      e.scope check_71bf86719977_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_71bf86719977_42 e, unused_iff check_71bf86719977_42 e⟩
example : tests check_71bf86719977_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第三十一条（节选）　农民合作社可以独立申报、承担有关的农业和农村经济建设项目。
可选行为记录
-/
def check_93c79d4d222c_31 : Rule :=
  ⟨"农民合作社", "独立申报、承担有关的农业和农村经济建设项目", .ordinary⟩
theorem rule_93c79d4d222c_31 (e : Evidence) :
    (review check_93c79d4d222c_31 e = success check_93c79d4d222c_31.mode ↔
      e.scope check_93c79d4d222c_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_93c79d4d222c_31 e = .yes ∧ e.actionRecord check_93c79d4d222c_31.action = .yes) ∧
    (review check_93c79d4d222c_31 e = .unused ↔
      e.scope check_93c79d4d222c_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_93c79d4d222c_31 e, unused_iff check_93c79d4d222c_31 e⟩
example : tests check_93c79d4d222c_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十条（节选）　农民工与用人单位发生劳动争议，可以通过协商达成和解协议。
可选行为记录
-/
def check_452f45bcf5e9_50 : Rule :=
  ⟨"农民工与用人单位发生劳动争议，", "通过协商达成和解协议", .ordinary⟩
theorem rule_452f45bcf5e9_50 (e : Evidence) :
    (review check_452f45bcf5e9_50 e = success check_452f45bcf5e9_50.mode ↔
      e.scope check_452f45bcf5e9_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_452f45bcf5e9_50 e = .yes ∧ e.actionRecord check_452f45bcf5e9_50.action = .yes) ∧
    (review check_452f45bcf5e9_50 e = .unused ↔
      e.scope check_452f45bcf5e9_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_452f45bcf5e9_50 e, unused_iff check_452f45bcf5e9_50 e⟩
example : tests check_452f45bcf5e9_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第二十五条（节选）　国有商业企业建设自动售货系统的费用，可以在技术改造和科技开发费用中列支。
可选行为记录
-/
def check_a64179e8574b_25 : Rule :=
  ⟨"国有商业企业建设自动售货系统的费用，", "在技术改造和科技开发费用中列支", .ordinary⟩
theorem rule_a64179e8574b_25 (e : Evidence) :
    (review check_a64179e8574b_25 e = success check_a64179e8574b_25.mode ↔
      e.scope check_a64179e8574b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a64179e8574b_25 e = .yes ∧ e.actionRecord check_a64179e8574b_25.action = .yes) ∧
    (review check_a64179e8574b_25 e = .unused ↔
      e.scope check_a64179e8574b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a64179e8574b_25 e, unused_iff check_a64179e8574b_25 e⟩
example : tests check_a64179e8574b_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第三十四条（节选）　设区的市和县级人大常委会，乡、民族乡、镇人大主席团以及其他国家机关同本级或者上级人大代表的联系可以参照本办法。
可选行为记录
-/
def check_595d2e57a812_34 : Rule :=
  ⟨"设区的市和县级人大常委会，乡、民族乡、镇人大主席团以及其他国家机关同本级或者上级人大代表的联系", "参照本办法", .ordinary⟩
theorem rule_595d2e57a812_34 (e : Evidence) :
    (review check_595d2e57a812_34 e = success check_595d2e57a812_34.mode ↔
      e.scope check_595d2e57a812_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_595d2e57a812_34 e = .yes ∧ e.actionRecord check_595d2e57a812_34.action = .yes) ∧
    (review check_595d2e57a812_34 e = .unused ↔
      e.scope check_595d2e57a812_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_595d2e57a812_34 e, unused_iff check_595d2e57a812_34 e⟩
example : tests check_595d2e57a812_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第四十条（节选）　根据省人民代表大会或者省人民代表大会常务委员会安排，省人民代表大会财政经济委员会可以针对重大经济事项开展专题调查研究，并向省人民代表大会或者省人民代表大会常务委员会提出调研报告。
可选行为记录
-/
def check_d0deee9a156b_40 : Rule :=
  ⟨"根据省人民代表大会或者省人民代表大会常务委员会安排，省人民代表大会财政经济委员会", "针对重大经济事项开展专题调查研究，并向省人民代表大会或者省人民代表大会常务委员会提出调研报告", .ordinary⟩
theorem rule_d0deee9a156b_40 (e : Evidence) :
    (review check_d0deee9a156b_40 e = success check_d0deee9a156b_40.mode ↔
      e.scope check_d0deee9a156b_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d0deee9a156b_40 e = .yes ∧ e.actionRecord check_d0deee9a156b_40.action = .yes) ∧
    (review check_d0deee9a156b_40 e = .unused ↔
      e.scope check_d0deee9a156b_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d0deee9a156b_40 e, unused_iff check_d0deee9a156b_40 e⟩
example : tests check_d0deee9a156b_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十四条（节选）　人民调解委员会依法调解民间纠纷，也可以调解其他化解纠纷组织委托或者邀请调解的纠纷。
可选行为记录
-/
def check_e8c1c5396bf2_34 : Rule :=
  ⟨"人民调解委员会依法调解民间纠纷，也", "调解其他化解纠纷组织委托或者邀请调解的纠纷", .ordinary⟩
theorem rule_e8c1c5396bf2_34 (e : Evidence) :
    (review check_e8c1c5396bf2_34 e = success check_e8c1c5396bf2_34.mode ↔
      e.scope check_e8c1c5396bf2_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e8c1c5396bf2_34 e = .yes ∧ e.actionRecord check_e8c1c5396bf2_34.action = .yes) ∧
    (review check_e8c1c5396bf2_34 e = .unused ↔
      e.scope check_e8c1c5396bf2_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e8c1c5396bf2_34 e, unused_iff check_e8c1c5396bf2_34 e⟩
example : tests check_e8c1c5396bf2_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第五十四条（节选）　国家机关，法律、法规授权的具有社会公共事务管理职能的组织，纳入行政编制管理且经费由财政负担的群团组织，可以通过政府购买服务方式，将符合条件的化解纠纷工作委托社会力量办理，所需服务纳入本级人民政府购买服务指导性目录。
可选行为记录
-/
def check_e8c1c5396bf2_54 : Rule :=
  ⟨"国家机关，法律、法规授权的具有社会公共事务管理职能的组织，纳入行政编制管理且经费由财政负担的群团组织，", "通过政府购买服务方式，将符合条件的化解纠纷工作委托社会力量办理，所需服务纳入本级人民政府购买服务指导性目录", .ordinary⟩
theorem rule_e8c1c5396bf2_54 (e : Evidence) :
    (review check_e8c1c5396bf2_54 e = success check_e8c1c5396bf2_54.mode ↔
      e.scope check_e8c1c5396bf2_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e8c1c5396bf2_54 e = .yes ∧ e.actionRecord check_e8c1c5396bf2_54.action = .yes) ∧
    (review check_e8c1c5396bf2_54 e = .unused ↔
      e.scope check_e8c1c5396bf2_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e8c1c5396bf2_54 e, unused_iff check_e8c1c5396bf2_54 e⟩
example : tests check_e8c1c5396bf2_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第十三条（节选）　省宗教团体可以根据本宗教的需要，按照国家有关规定选派和接收宗教留学人员。
可选行为记录
-/
def check_111af4b3a8ea_13 : Rule :=
  ⟨"省宗教团体", "根据本宗教的需要，按照国家有关规定选派和接收宗教留学人员", .ordinary⟩
theorem rule_111af4b3a8ea_13 (e : Evidence) :
    (review check_111af4b3a8ea_13 e = success check_111af4b3a8ea_13.mode ↔
      e.scope check_111af4b3a8ea_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_111af4b3a8ea_13 e = .yes ∧ e.actionRecord check_111af4b3a8ea_13.action = .yes) ∧
    (review check_111af4b3a8ea_13 e = .unused ↔
      e.scope check_111af4b3a8ea_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_111af4b3a8ea_13 e, unused_iff check_111af4b3a8ea_13 e⟩
example : tests check_111af4b3a8ea_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二十六条（节选）　宗教活动场所内可以经销宗教用品、宗教艺术品和宗教出版物。
可选行为记录
-/
def check_111af4b3a8ea_26 : Rule :=
  ⟨"宗教活动场所内", "经销宗教用品、宗教艺术品和宗教出版物", .ordinary⟩
theorem rule_111af4b3a8ea_26 (e : Evidence) :
    (review check_111af4b3a8ea_26 e = success check_111af4b3a8ea_26.mode ↔
      e.scope check_111af4b3a8ea_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_111af4b3a8ea_26 e = .yes ∧ e.actionRecord check_111af4b3a8ea_26.action = .yes) ∧
    (review check_111af4b3a8ea_26 e = .unused ↔
      e.scope check_111af4b3a8ea_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_111af4b3a8ea_26 e, unused_iff check_111af4b3a8ea_26 e⟩
example : tests check_111af4b3a8ea_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十七条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议。
可选行为记录
-/
def check_8d5e0ad5b425_57 : Rule :=
  ⟨"主任会议", "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议", .ordinary⟩
theorem rule_8d5e0ad5b425_57 (e : Evidence) :
    (review check_8d5e0ad5b425_57 e = success check_8d5e0ad5b425_57.mode ↔
      e.scope check_8d5e0ad5b425_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8d5e0ad5b425_57 e = .yes ∧ e.actionRecord check_8d5e0ad5b425_57.action = .yes) ∧
    (review check_8d5e0ad5b425_57 e = .unused ↔
      e.scope check_8d5e0ad5b425_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8d5e0ad5b425_57 e, unused_iff check_8d5e0ad5b425_57 e⟩
example : tests check_8d5e0ad5b425_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第十六条（节选）　引导和鼓励优秀青年报考各级师范学校，对品学兼优的学生可以保送到高等师范学校学习。
可选行为记录
-/
def check_63b1c111e238_16 : Rule :=
  ⟨"引导和鼓励优秀青年报考各级师范学校，对品学兼优的学生", "保送到高等师范学校学习", .ordinary⟩
theorem rule_63b1c111e238_16 (e : Evidence) :
    (review check_63b1c111e238_16 e = success check_63b1c111e238_16.mode ↔
      e.scope check_63b1c111e238_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_63b1c111e238_16 e = .yes ∧ e.actionRecord check_63b1c111e238_16.action = .yes) ∧
    (review check_63b1c111e238_16 e = .unused ↔
      e.scope check_63b1c111e238_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_63b1c111e238_16 e, unused_iff check_63b1c111e238_16 e⟩
example : tests check_63b1c111e238_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第十八条（节选）　获得县级劳动模范以上奖励的贫困地区和少数民族地区的适龄中小学教师，可以保送到高等师范学校进行学历提高培训，毕业后回原单位任教。
可选行为记录
-/
def check_63b1c111e238_18 : Rule :=
  ⟨"获得县级劳动模范以上奖励的贫困地区和少数民族地区的适龄中小学教师，", "保送到高等师范学校进行学历提高培训，毕业后回原单位任教", .ordinary⟩
theorem rule_63b1c111e238_18 (e : Evidence) :
    (review check_63b1c111e238_18 e = success check_63b1c111e238_18.mode ↔
      e.scope check_63b1c111e238_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_63b1c111e238_18 e = .yes ∧ e.actionRecord check_63b1c111e238_18.action = .yes) ∧
    (review check_63b1c111e238_18 e = .unused ↔
      e.scope check_63b1c111e238_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_63b1c111e238_18 e, unused_iff check_63b1c111e238_18 e⟩
example : tests check_63b1c111e238_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第八条（节选）　建筑工程依法实行招标发包，对不适于招标发包的可以直接发包。
可选行为记录
-/
def check_71241f330ea1_8 : Rule :=
  ⟨"建筑工程依法实行招标发包，对不适于招标发包的", "直接发包", .ordinary⟩
theorem rule_71241f330ea1_8 (e : Evidence) :
    (review check_71241f330ea1_8 e = success check_71241f330ea1_8.mode ↔
      e.scope check_71241f330ea1_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_71241f330ea1_8 e = .yes ∧ e.actionRecord check_71241f330ea1_8.action = .yes) ∧
    (review check_71241f330ea1_8 e = .unused ↔
      e.scope check_71241f330ea1_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_71241f330ea1_8 e, unused_iff check_71241f330ea1_8 e⟩
example : tests check_71241f330ea1_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第十六条（节选）　在押罪犯的辩护、代理律师，可以持律师执业证书、律师事务所证明和委托书或者法律援助公函会见在押罪犯。
可选行为记录
-/
def check_bc4e25ffa328_16 : Rule :=
  ⟨"在押罪犯的辩护、代理律师，", "持律师执业证书、律师事务所证明和委托书或者法律援助公函会见在押罪犯", .ordinary⟩
theorem rule_bc4e25ffa328_16 (e : Evidence) :
    (review check_bc4e25ffa328_16 e = success check_bc4e25ffa328_16.mode ↔
      e.scope check_bc4e25ffa328_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bc4e25ffa328_16 e = .yes ∧ e.actionRecord check_bc4e25ffa328_16.action = .yes) ∧
    (review check_bc4e25ffa328_16 e = .unused ↔
      e.scope check_bc4e25ffa328_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bc4e25ffa328_16 e, unused_iff check_bc4e25ffa328_16 e⟩
example : tests check_bc4e25ffa328_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第十二条（节选）　京津冀社会保障卡持卡人可以持加载交通功能的社会保障卡在三地乘坐常规公共汽车、无轨电车、轨道交通等公共交通工具。
可选行为记录
-/
def check_e02e09e1c7c2_12 : Rule :=
  ⟨"京津冀社会保障卡持卡人", "持加载交通功能的社会保障卡在三地乘坐常规公共汽车、无轨电车、轨道交通等公共交通工具", .ordinary⟩
theorem rule_e02e09e1c7c2_12 (e : Evidence) :
    (review check_e02e09e1c7c2_12 e = success check_e02e09e1c7c2_12.mode ↔
      e.scope check_e02e09e1c7c2_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e02e09e1c7c2_12 e = .yes ∧ e.actionRecord check_e02e09e1c7c2_12.action = .yes) ∧
    (review check_e02e09e1c7c2_12 e = .unused ↔
      e.scope check_e02e09e1c7c2_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e02e09e1c7c2_12 e, unused_iff check_e02e09e1c7c2_12 e⟩
example : tests check_e02e09e1c7c2_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十一条（节选）　新闻记者就采集的新闻材料，可以向有关公民、法人或者其他组织核对事实。
可选行为记录
-/
def check_8a75f6250797_21 : Rule :=
  ⟨"新闻记者就采集的新闻材料，", "向有关公民、法人或者其他组织核对事实", .ordinary⟩
theorem rule_8a75f6250797_21 (e : Evidence) :
    (review check_8a75f6250797_21 e = success check_8a75f6250797_21.mode ↔
      e.scope check_8a75f6250797_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8a75f6250797_21 e = .yes ∧ e.actionRecord check_8a75f6250797_21.action = .yes) ∧
    (review check_8a75f6250797_21 e = .unused ↔
      e.scope check_8a75f6250797_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8a75f6250797_21 e, unused_iff check_8a75f6250797_21 e⟩
example : tests check_8a75f6250797_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第三十五条（节选）　本省与北京市、天津市探索建立新车抽检抽查协同机制，可以协同对新生产、销售的机动车和非道路移动机械大气污染物排放状况进行监督检查。
可选行为记录
-/
def check_a72f1bb9e6b2_35 : Rule :=
  ⟨"本省与北京市、天津市探索建立新车抽检抽查协同机制，", "协同对新生产、销售的机动车和非道路移动机械大气污染物排放状况进行监督检查", .ordinary⟩
theorem rule_a72f1bb9e6b2_35 (e : Evidence) :
    (review check_a72f1bb9e6b2_35 e = success check_a72f1bb9e6b2_35.mode ↔
      e.scope check_a72f1bb9e6b2_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a72f1bb9e6b2_35 e = .yes ∧ e.actionRecord check_a72f1bb9e6b2_35.action = .yes) ∧
    (review check_a72f1bb9e6b2_35 e = .unused ↔
      e.scope check_a72f1bb9e6b2_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a72f1bb9e6b2_35 e, unused_iff check_a72f1bb9e6b2_35 e⟩
example : tests check_a72f1bb9e6b2_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第二十三条（节选）　社会信用信息平台可以按照与市场信用信息提供单位的约定，依法披露市场信用信息。
可选行为记录
-/
def check_c80fa973b298_23 : Rule :=
  ⟨"社会信用信息平台", "按照与市场信用信息提供单位的约定，依法披露市场信用信息", .ordinary⟩
theorem rule_c80fa973b298_23 (e : Evidence) :
    (review check_c80fa973b298_23 e = success check_c80fa973b298_23.mode ↔
      e.scope check_c80fa973b298_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c80fa973b298_23 e = .yes ∧ e.actionRecord check_c80fa973b298_23.action = .yes) ∧
    (review check_c80fa973b298_23 e = .unused ↔
      e.scope check_c80fa973b298_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c80fa973b298_23 e, unused_iff check_c80fa973b298_23 e⟩
example : tests check_c80fa973b298_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第十六条（节选）　县级以上人民政府文化主管部门对本级人民政府批准、公布的非物质文化遗产代表性项目，可以认定代表性传承人。
可选行为记录
-/
def check_0930f9e5febf_16 : Rule :=
  ⟨"县级以上人民政府文化主管部门对本级人民政府批准、公布的非物质文化遗产代表性项目，", "认定代表性传承人", .ordinary⟩
theorem rule_0930f9e5febf_16 (e : Evidence) :
    (review check_0930f9e5febf_16 e = success check_0930f9e5febf_16.mode ↔
      e.scope check_0930f9e5febf_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0930f9e5febf_16 e = .yes ∧ e.actionRecord check_0930f9e5febf_16.action = .yes) ∧
    (review check_0930f9e5febf_16 e = .unused ↔
      e.scope check_0930f9e5febf_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0930f9e5febf_16 e, unused_iff check_0930f9e5febf_16 e⟩
example : tests check_0930f9e5febf_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十条（节选）　雄安新区可以按照授权开展自然资源资产产权制度改革，建立健全权责明确的自然资源资产产权体系，实施自然资源统一确权登记。
可选行为记录
-/
def check_c3cbbfd622d8_30 : Rule :=
  ⟨"雄安新区", "按照授权开展自然资源资产产权制度改革，建立健全权责明确的自然资源资产产权体系，实施自然资源统一确权登记", .ordinary⟩
theorem rule_c3cbbfd622d8_30 (e : Evidence) :
    (review check_c3cbbfd622d8_30 e = success check_c3cbbfd622d8_30.mode ↔
      e.scope check_c3cbbfd622d8_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c3cbbfd622d8_30 e = .yes ∧ e.actionRecord check_c3cbbfd622d8_30.action = .yes) ∧
    (review check_c3cbbfd622d8_30 e = .unused ↔
      e.scope check_c3cbbfd622d8_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c3cbbfd622d8_30 e, unused_iff check_c3cbbfd622d8_30 e⟩
example : tests check_c3cbbfd622d8_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
