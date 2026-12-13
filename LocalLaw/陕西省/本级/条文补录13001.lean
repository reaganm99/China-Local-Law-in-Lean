import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第十八条（节选）　自然人、法人和非法人组织可以通过综合管理服务平台一次性递交监管部门需要的标准化电子信息，监管部门应当通过平台反馈处理结果。
同句分段核对可选行为与义务
-/
def check_614625c854e5_18 : Rule :=
  ⟨⟨"自然人、法人和非法人组织", .option, "通过综合管理服务平台一次性递交监管部门需要的标准化电子信息"⟩, ⟨"监管部门", .duty, "通过平台反馈处理结果"⟩⟩
theorem rule_614625c854e5_18 (a b : Evidence) :
    review check_614625c854e5_18 a b =
      (interpret check_614625c854e5_18.first.mode .yes, interpret check_614625c854e5_18.second.mode .yes) ↔
      (a.applies check_614625c854e5_18.first = .yes ∧ a.occurrence check_614625c854e5_18.first = .yes) ∧
      (b.applies check_614625c854e5_18.second = .yes ∧ b.occurrence check_614625c854e5_18.second = .yes) :=
  review_iff check_614625c854e5_18 a b
example : tests check_614625c854e5_18 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第六条（节选）　学校的校舍、场地必须用于教学活动和勤工俭学，任何单位和个人不得买卖或者非法转让。
同句分段核对义务与禁止
-/
def check_4ad3348aae31_6 : Rule :=
  ⟨⟨"学校的校舍、场地", .duty, "用于教学活动和勤工俭学"⟩, ⟨"任何单位和个人", .ban, "买卖或者非法转让"⟩⟩
theorem rule_4ad3348aae31_6 (a b : Evidence) :
    review check_4ad3348aae31_6 a b =
      (interpret check_4ad3348aae31_6.first.mode .yes, interpret check_4ad3348aae31_6.second.mode .yes) ↔
      (a.applies check_4ad3348aae31_6.first = .yes ∧ a.occurrence check_4ad3348aae31_6.first = .yes) ∧
      (b.applies check_4ad3348aae31_6.second = .yes ∧ b.occurrence check_4ad3348aae31_6.second = .yes) :=
  review_iff check_4ad3348aae31_6 a b
example : tests check_4ad3348aae31_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十六条（节选）　由常务委员会任免的国家机关工作人员，在未决定任命或者免职之前，不得到任或者离职，提请任免机关或者其他机关不得公布。
同句分段核对禁止与禁止
-/
def check_c57462ae784f_26 : Rule :=
  ⟨⟨"由常务委员会任免的国家机关工作人员，在未决定任命或者免职之前，", .ban, "到任或者离职"⟩, ⟨"提请任免机关或者其他机关", .ban, "公布"⟩⟩
theorem rule_c57462ae784f_26 (a b : Evidence) :
    review check_c57462ae784f_26 a b =
      (interpret check_c57462ae784f_26.first.mode .yes, interpret check_c57462ae784f_26.second.mode .yes) ↔
      (a.applies check_c57462ae784f_26.first = .yes ∧ a.occurrence check_c57462ae784f_26.first = .yes) ∧
      (b.applies check_c57462ae784f_26.second = .yes ∧ b.occurrence check_c57462ae784f_26.second = .yes) :=
  review_iff check_c57462ae784f_26 a b
example : tests check_c57462ae784f_26 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二十五条（节选）　备案审查机构应当加强与提出审查要求、审查建议的国家机关、社会组织、企业事业单位以及公民的沟通，及时向其反馈审查情况，并可以向社会公开。
同句分段核对义务与可选行为
-/
def check_94ecc577ad9b_25 : Rule :=
  ⟨⟨"备案审查机构", .duty, "加强与提出审查要求、审查建议的国家机关、社会组织、企业事业单位以及公民的沟通，及时向其反馈审查情况"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_94ecc577ad9b_25 (a b : Evidence) :
    review check_94ecc577ad9b_25 a b =
      (interpret check_94ecc577ad9b_25.first.mode .yes, interpret check_94ecc577ad9b_25.second.mode .yes) ↔
      (a.applies check_94ecc577ad9b_25.first = .yes ∧ a.occurrence check_94ecc577ad9b_25.first = .yes) ∧
      (b.applies check_94ecc577ad9b_25.second = .yes ∧ b.occurrence check_94ecc577ad9b_25.second = .yes) :=
  review_iff check_94ecc577ad9b_25 a b
example : tests check_94ecc577ad9b_25 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十一条（节选）　城镇控制性详细规划应当确定绿地率控制指标、绿地范围控制线（以下简称绿线），城镇修建性详细规划应当确定绿地布局、绿化配置原则或者方案，并符合城镇绿地系统专项规划的要求。
同句分段核对义务与义务
-/
def check_71781dd3b785_11 : Rule :=
  ⟨⟨"城镇控制性详细规划", .duty, "确定绿地率控制指标、绿地范围控制线（以下简称绿线）"⟩, ⟨"城镇修建性详细规划", .duty, "确定绿地布局、绿化配置原则或者方案，并符合城镇绿地系统专项规划的要求"⟩⟩
theorem rule_71781dd3b785_11 (a b : Evidence) :
    review check_71781dd3b785_11 a b =
      (interpret check_71781dd3b785_11.first.mode .yes, interpret check_71781dd3b785_11.second.mode .yes) ↔
      (a.applies check_71781dd3b785_11.first = .yes ∧ a.occurrence check_71781dd3b785_11.first = .yes) ∧
      (b.applies check_71781dd3b785_11.second = .yes ∧ b.occurrence check_71781dd3b785_11.second = .yes) :=
  review_iff check_71781dd3b785_11 a b
example : tests check_71781dd3b785_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十九条（节选）　设立慈善信托，应当有确定的信托财产，并且该信托财产必须是委托人合法所有的财产。
同句分段核对义务与义务
-/
def check_ede803ddb212_29 : Rule :=
  ⟨⟨"设立慈善信托，", .duty, "有确定的信托财产"⟩, ⟨"并且该信托财产", .duty, "是委托人合法所有的财产"⟩⟩
theorem rule_ede803ddb212_29 (a b : Evidence) :
    review check_ede803ddb212_29 a b =
      (interpret check_ede803ddb212_29.first.mode .yes, interpret check_ede803ddb212_29.second.mode .yes) ↔
      (a.applies check_ede803ddb212_29.first = .yes ∧ a.occurrence check_ede803ddb212_29.first = .yes) ∧
      (b.applies check_ede803ddb212_29.second = .yes ∧ b.occurrence check_ede803ddb212_29.second = .yes) :=
  review_iff check_ede803ddb212_29 a b
example : tests check_ede803ddb212_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第五十一条（节选）　成年人驾驶自行车、电动自行车可以载1名不超过12周岁的儿童，6周岁以下儿童应当乘坐在固定座椅内。
同句分段核对可选行为与义务
-/
def check_d4eb0b0ee6bd_51 : Rule :=
  ⟨⟨"成年人驾驶自行车、电动自行车", .option, "载1名不超过12周岁的儿童"⟩, ⟨"6周岁以下儿童", .duty, "乘坐在固定座椅内"⟩⟩
theorem rule_d4eb0b0ee6bd_51 (a b : Evidence) :
    review check_d4eb0b0ee6bd_51 a b =
      (interpret check_d4eb0b0ee6bd_51.first.mode .yes, interpret check_d4eb0b0ee6bd_51.second.mode .yes) ↔
      (a.applies check_d4eb0b0ee6bd_51.first = .yes ∧ a.occurrence check_d4eb0b0ee6bd_51.first = .yes) ∧
      (b.applies check_d4eb0b0ee6bd_51.second = .yes ∧ b.occurrence check_d4eb0b0ee6bd_51.second = .yes) :=
  review_iff check_d4eb0b0ee6bd_51 a b
example : tests check_d4eb0b0ee6bd_51 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第十八条（节选）　设计单位应当按照民用建筑节能强制性标准和绿色建筑相应等级要求因地制宜进行设计，提供的建筑设计方案和施工图设计文件应当包含建筑节能强制性标准内容和绿色建筑相应等级技术措施内容。
同句分段核对义务与义务
-/
def check_60dc079f50f2_18 : Rule :=
  ⟨⟨"设计单位", .duty, "按照民用建筑节能强制性标准和绿色建筑相应等级要求因地制宜进行设计"⟩, ⟨"提供的建筑设计方案和施工图设计文件", .duty, "包含建筑节能强制性标准内容和绿色建筑相应等级技术措施内容"⟩⟩
theorem rule_60dc079f50f2_18 (a b : Evidence) :
    review check_60dc079f50f2_18 a b =
      (interpret check_60dc079f50f2_18.first.mode .yes, interpret check_60dc079f50f2_18.second.mode .yes) ↔
      (a.applies check_60dc079f50f2_18.first = .yes ∧ a.occurrence check_60dc079f50f2_18.first = .yes) ∧
      (b.applies check_60dc079f50f2_18.second = .yes ∧ b.occurrence check_60dc079f50f2_18.second = .yes) :=
  review_iff check_60dc079f50f2_18 a b
example : tests check_60dc079f50f2_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第十七条（节选）　县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门应当鼓励和支持单位和个人进行集成电路布图设计专有权登记，对集成电路布图设计专有权在市场交易、出资入股、税收优惠、科技成果申报等方面依法给予支持。
同句分段核对义务与权利
-/
def check_4c67cd539f8b_17 : Rule :=
  ⟨⟨"县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门", .duty, "鼓励和支持单位和个人进行集成电路布图设计专有权登记"⟩, ⟨"对集成电路布图设计专", .right, "在市场交易、出资入股、税收优惠、科技成果申报等方面依法给予支持"⟩⟩
theorem rule_4c67cd539f8b_17 (a b : Evidence) :
    review check_4c67cd539f8b_17 a b =
      (interpret check_4c67cd539f8b_17.first.mode .yes, interpret check_4c67cd539f8b_17.second.mode .yes) ↔
      (a.applies check_4c67cd539f8b_17.first = .yes ∧ a.occurrence check_4c67cd539f8b_17.first = .yes) ∧
      (b.applies check_4c67cd539f8b_17.second = .yes ∧ b.occurrence check_4c67cd539f8b_17.second = .yes) :=
  review_iff check_4c67cd539f8b_17 a b
example : tests check_4c67cd539f8b_17 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第三条（节选）　公民、法人和其他组织应当参与和支持科普活动，全体公民都应当接受科普教育。
同句分段核对义务与义务
-/
def check_e3264b2340ff_3 : Rule :=
  ⟨⟨"公民、法人和其他组织", .duty, "参与和支持科普活动"⟩, ⟨"全体公民都", .duty, "接受科普教育"⟩⟩
theorem rule_e3264b2340ff_3 (a b : Evidence) :
    review check_e3264b2340ff_3 a b =
      (interpret check_e3264b2340ff_3.first.mode .yes, interpret check_e3264b2340ff_3.second.mode .yes) ↔
      (a.applies check_e3264b2340ff_3.first = .yes ∧ a.occurrence check_e3264b2340ff_3.first = .yes) ∧
      (b.applies check_e3264b2340ff_3.second = .yes ∧ b.occurrence check_e3264b2340ff_3.second = .yes) :=
  review_iff check_e3264b2340ff_3 a b
example : tests check_e3264b2340ff_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
