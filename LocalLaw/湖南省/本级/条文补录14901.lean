import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第六条（节选）　市场主体应当遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行法定义务，积极承担社会责任，共同推进营商环境优化。
明示主体的整句履行义务
-/
def check_383ee5cc2574_6 : Rule :=
  ⟨"市场主体", "市场主体", "", "遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行法定义务，积极承担社会责任，共同推进营商环境优化", .duty⟩
theorem rule_383ee5cc2574_6 (e : Evidence) :
    review check_383ee5cc2574_6 e = outcome check_383ee5cc2574_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_383ee5cc2574_6.context = .yes ∧ e.party check_383ee5cc2574_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_383ee5cc2574_6.action = .yes ∧ qualification check_383ee5cc2574_6 e = .yes :=
  review_iff check_383ee5cc2574_6 e
example : tests check_383ee5cc2574_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二十一条（节选）　县级以上人民政府农业农村、林业、卫生健康行政主管部门应当加强基层外来有害物种防治工作的技术指导，定期组织人员培训，并根据外来物种监测信息，制定外来有害物种防治方案，报本级人民政府批准后组织实施。
明示主体的整句履行义务
-/
def check_a23e6517915b_21 : Rule :=
  ⟨"县级以上人民政府农业农村、林业、卫生健康行政主管部门", "县级以上人民政府农业农村、林业、卫生健康行政主管部门", "", "加强基层外来有害物种防治工作的技术指导，定期组织人员培训，并根据外来物种监测信息，制定外来有害物种防治方案，报本级人民政府批准后组织实施", .duty⟩
theorem rule_a23e6517915b_21 (e : Evidence) :
    review check_a23e6517915b_21 e = outcome check_a23e6517915b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23e6517915b_21.context = .yes ∧ e.party check_a23e6517915b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23e6517915b_21.action = .yes ∧ qualification check_a23e6517915b_21 e = .yes :=
  review_iff check_a23e6517915b_21 e
example : tests check_a23e6517915b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第十四条（节选）　学校所在地人民政府、教育主管部门和有关部门应当依法及时处理，消除安全隐患。
明示主体的整句履行义务
-/
def check_9d2f422ff47c_14 : Rule :=
  ⟨"学校所在地人民政府、教育主管部门和有关部门", "学校所在地人民政府、教育主管部门和有关部门", "", "依法及时处理，消除安全隐患", .duty⟩
theorem rule_9d2f422ff47c_14 (e : Evidence) :
    review check_9d2f422ff47c_14 e = outcome check_9d2f422ff47c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2f422ff47c_14.context = .yes ∧ e.party check_9d2f422ff47c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2f422ff47c_14.action = .yes ∧ qualification check_9d2f422ff47c_14 e = .yes :=
  review_iff check_9d2f422ff47c_14 e
example : tests check_9d2f422ff47c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第二十七条（节选）　县级以上人民政府文化和旅游、公安、市场监督管理、通信管理、金融等有关部门应当加强互联网在线旅游经营监督管理，规范互联网在线旅游经营秩序。
明示主体的整句履行义务
-/
def check_bfc04408d493_27 : Rule :=
  ⟨"县级以上人民政府文化和旅游、公安、市场监督管理、通信管理、金融等有关部门", "县级以上人民政府文化和旅游、公安、市场监督管理、通信管理、金融等有关部门", "", "加强互联网在线旅游经营监督管理，规范互联网在线旅游经营秩序", .duty⟩
theorem rule_bfc04408d493_27 (e : Evidence) :
    review check_bfc04408d493_27 e = outcome check_bfc04408d493_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfc04408d493_27.context = .yes ∧ e.party check_bfc04408d493_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfc04408d493_27.action = .yes ∧ qualification check_bfc04408d493_27 e = .yes :=
  review_iff check_bfc04408d493_27 e
example : tests check_bfc04408d493_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第四条（节选）　婚姻登记管理机关、生育证管理机关和公安、教育等行政部门应当在各自职责的范围内，配合卫生健康行政部门做好母婴保健工作。
明示主体的整句履行义务
-/
def check_d836c11ece02_4 : Rule :=
  ⟨"婚姻登记管理机关、生育证管理机关和公安、教育等行政部门", "婚姻登记管理机关、生育证管理机关和公安、教育等行政部门", "", "在各自职责的范围内，配合卫生健康行政部门做好母婴保健工作", .duty⟩
theorem rule_d836c11ece02_4 (e : Evidence) :
    review check_d836c11ece02_4 e = outcome check_d836c11ece02_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d836c11ece02_4.context = .yes ∧ e.party check_d836c11ece02_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d836c11ece02_4.action = .yes ∧ qualification check_d836c11ece02_4 e = .yes :=
  review_iff check_d836c11ece02_4 e
example : tests check_d836c11ece02_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第六条（节选）　县级以上人民政府应急管理、卫生健康、公安等有关部门和乡镇人民政府、街道办事处应当确定相应机构或者工作人员，做好突发事件应对工作。
明示主体的整句履行义务
-/
def check_29affa43c86a_6 : Rule :=
  ⟨"县级以上人民政府应急管理、卫生健康、公安等有关部门和乡镇人民政府、街道办事处", "县级以上人民政府应急管理、卫生健康、公安等有关部门和乡镇人民政府、街道办事处", "", "确定相应机构或者工作人员，做好突发事件应对工作", .duty⟩
theorem rule_29affa43c86a_6 (e : Evidence) :
    review check_29affa43c86a_6 e = outcome check_29affa43c86a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_29affa43c86a_6.context = .yes ∧ e.party check_29affa43c86a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29affa43c86a_6.action = .yes ∧ qualification check_29affa43c86a_6 e = .yes :=
  review_iff check_29affa43c86a_6 e
example : tests check_29affa43c86a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第九条（节选）　县级以上人民政府及其应急管理、卫生健康、公安等有关部门应当于每年3月底前对上年度突发事件应对工作进行评估，对本年度突发事件发生发展趋势进行分析，提出做好突发事件应对工作的对策。
明示主体的整句履行义务
-/
def check_29affa43c86a_9 : Rule :=
  ⟨"县级以上人民政府及其应急管理、卫生健康、公安等有关部门", "县级以上人民政府及其应急管理、卫生健康、公安等有关部门", "", "于每年3月底前对上年度突发事件应对工作进行评估，对本年度突发事件发生发展趋势进行分析，提出做好突发事件应对工作的对策", .duty⟩
theorem rule_29affa43c86a_9 (e : Evidence) :
    review check_29affa43c86a_9 e = outcome check_29affa43c86a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_29affa43c86a_9.context = .yes ∧ e.party check_29affa43c86a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29affa43c86a_9.action = .yes ∧ qualification check_29affa43c86a_9 e = .yes :=
  review_iff check_29affa43c86a_9 e
example : tests check_29affa43c86a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十四条（节选）　接到报告的无线电管理机构应当及时采取措施，依法处理。
明示主体的整句履行义务
-/
def check_98fe292538e0_34 : Rule :=
  ⟨"接到报告的无线电管理机构", "接到报告的无线电管理机构", "", "及时采取措施，依法处理", .duty⟩
theorem rule_98fe292538e0_34 (e : Evidence) :
    review check_98fe292538e0_34 e = outcome check_98fe292538e0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_98fe292538e0_34.context = .yes ∧ e.party check_98fe292538e0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98fe292538e0_34.action = .yes ∧ qualification check_98fe292538e0_34 e = .yes :=
  review_iff check_98fe292538e0_34 e
example : tests check_98fe292538e0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第五条（节选）　人民法院、人民检察院、公安机关及政府其他有关部门应当按照法律、法规和国家有关规定做好与法律援助有关的工作。
明示主体的整句履行义务
-/
def check_750fb3fb3356_5 : Rule :=
  ⟨"人民法院、人民检察院、公安机关及政府其他有关部门", "人民法院、人民检察院、公安机关及政府其他有关部门", "", "按照法律、法规和国家有关规定做好与法律援助有关的工作", .duty⟩
theorem rule_750fb3fb3356_5 (e : Evidence) :
    review check_750fb3fb3356_5 e = outcome check_750fb3fb3356_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_750fb3fb3356_5.context = .yes ∧ e.party check_750fb3fb3356_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_750fb3fb3356_5.action = .yes ∧ qualification check_750fb3fb3356_5 e = .yes :=
  review_iff check_750fb3fb3356_5 e
example : tests check_750fb3fb3356_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第十九条（节选）　人民法院、人民检察院应当规范司法权力运行，坚持公正司法，会同公安机关、司法行政机关健全各司其职、相互配合、相互制约的体制机制，提高司法公信力。
明示主体的整句履行义务
-/
def check_5972eb4140d5_19 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "", "规范司法权力运行，坚持公正司法，会同公安机关、司法行政机关健全各司其职、相互配合、相互制约的体制机制，提高司法公信力", .duty⟩
theorem rule_5972eb4140d5_19 (e : Evidence) :
    review check_5972eb4140d5_19 e = outcome check_5972eb4140d5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5972eb4140d5_19.context = .yes ∧ e.party check_5972eb4140d5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5972eb4140d5_19.action = .yes ∧ qualification check_5972eb4140d5_19 e = .yes :=
  review_iff check_5972eb4140d5_19 e
example : tests check_5972eb4140d5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第二十条（节选）　矛盾纠纷预防化解责任主体应当依法及时、准确公开重大政策、突发事件等信息，对虚假或者不完整信息及时予以澄清。
明示主体的整句履行义务
-/
def check_5972eb4140d5_20 : Rule :=
  ⟨"矛盾纠纷预防化解责任主体", "矛盾纠纷预防化解责任主体", "", "依法及时、准确公开重大政策、突发事件等信息，对虚假或者不完整信息及时予以澄清", .duty⟩
theorem rule_5972eb4140d5_20 (e : Evidence) :
    review check_5972eb4140d5_20 e = outcome check_5972eb4140d5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5972eb4140d5_20.context = .yes ∧ e.party check_5972eb4140d5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5972eb4140d5_20.action = .yes ∧ qualification check_5972eb4140d5_20 e = .yes :=
  review_iff check_5972eb4140d5_20 e
example : tests check_5972eb4140d5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第十一条（节选）　人民法院、人民检察院和公安、国家安全、司法行政部门应当严格履行职责，依法预防和打击各种违法犯罪活动，严惩严重危害社会治安的刑事犯罪分子，在社会治安综合治理工作中充分发挥职能作用。
明示主体的整句履行义务
-/
def check_786122e6c2d3_11 : Rule :=
  ⟨"人民法院、人民检察院和公安、国家安全、司法行政部门", "人民法院、人民检察院和公安、国家安全、司法行政部门", "", "严格履行职责，依法预防和打击各种违法犯罪活动，严惩严重危害社会治安的刑事犯罪分子，在社会治安综合治理工作中充分发挥职能作用", .duty⟩
theorem rule_786122e6c2d3_11 (e : Evidence) :
    review check_786122e6c2d3_11 e = outcome check_786122e6c2d3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_11.context = .yes ∧ e.party check_786122e6c2d3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_11.action = .yes ∧ qualification check_786122e6c2d3_11 e = .yes :=
  review_iff check_786122e6c2d3_11 e
example : tests check_786122e6c2d3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第十七条（节选）　公安、交通运输、铁路、民航等部门应当加强对交通干线、车站、码头、机场的治安管理，严格检查违禁物品，严厉打击抢劫、盗窃运输物资、旅客财物和倒卖车、船、机票等违法犯罪活动。
明示主体的整句履行义务
-/
def check_786122e6c2d3_17 : Rule :=
  ⟨"公安、交通运输、铁路、民航等部门", "公安、交通运输、铁路、民航等部门", "", "加强对交通干线、车站、码头、机场的治安管理，严格检查违禁物品，严厉打击抢劫、盗窃运输物资、旅客财物和倒卖车、船、机票等违法犯罪活动", .duty⟩
theorem rule_786122e6c2d3_17 (e : Evidence) :
    review check_786122e6c2d3_17 e = outcome check_786122e6c2d3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_17.context = .yes ∧ e.party check_786122e6c2d3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_17.action = .yes ∧ qualification check_786122e6c2d3_17 e = .yes :=
  review_iff check_786122e6c2d3_17 e
example : tests check_786122e6c2d3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二十六条（节选）　社会治安综合治理主管部门应当对下一级人民政府和同级各部门、各单位社会治安综合治理目标管理责任书的执行情况定期进行检查考核。
明示主体的整句履行义务
-/
def check_786122e6c2d3_26 : Rule :=
  ⟨"社会治安综合治理主管部门", "社会治安综合治理主管部门", "", "对下一级人民政府和同级各部门、各单位社会治安综合治理目标管理责任书的执行情况定期进行检查考核", .duty⟩
theorem rule_786122e6c2d3_26 (e : Evidence) :
    review check_786122e6c2d3_26 e = outcome check_786122e6c2d3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_26.context = .yes ∧ e.party check_786122e6c2d3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_26.action = .yes ∧ qualification check_786122e6c2d3_26 e = .yes :=
  review_iff check_786122e6c2d3_26 e
example : tests check_786122e6c2d3_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省重污染天气防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391f58935b58
原文节选
第八条（节选）　县级以上人民政府生态环境主管部门可以会同公安机关交通管理部门，在不影响正常通行的情况下，通过遥感监测等技术手段对在道路上行驶的机动车的污染物排放情况进行监督抽测。
明示主体的整句选择办理
-/
def check_e31c24a35baf_8 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "县级以上人民政府生态环境主管部门", "", "会同公安机关交通管理部门，在不影响正常通行的情况下，通过遥感监测等技术手段对在道路上行驶的机动车的污染物排放情况进行监督抽测", .choice⟩
theorem rule_e31c24a35baf_8 (e : Evidence) :
    review check_e31c24a35baf_8 e = outcome check_e31c24a35baf_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e31c24a35baf_8.context = .yes ∧ e.party check_e31c24a35baf_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e31c24a35baf_8.action = .yes ∧ qualification check_e31c24a35baf_8 e = .yes :=
  review_iff check_e31c24a35baf_8 e
example : tests check_e31c24a35baf_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第三十四条（节选）　韶山市人民政府应当根据景区景点环境容量和游览线路，制定旅游高峰期疏导游客的应急方案，保障游览安全。
明示主体的整句履行义务
-/
def check_0810c7e216df_34 : Rule :=
  ⟨"韶山市人民政府", "韶山市人民政府", "", "根据景区景点环境容量和游览线路，制定旅游高峰期疏导游客的应急方案，保障游览安全", .duty⟩
theorem rule_0810c7e216df_34 (e : Evidence) :
    review check_0810c7e216df_34 e = outcome check_0810c7e216df_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0810c7e216df_34.context = .yes ∧ e.party check_0810c7e216df_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0810c7e216df_34.action = .yes ∧ qualification check_0810c7e216df_34 e = .yes :=
  review_iff check_0810c7e216df_34 e
example : tests check_0810c7e216df_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
