import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十条（节选）　黑土地保护应当纳入政府绩效考核和领导干部离任审计。
适用语境与履行义务
-/
def check_d99aee4c0f45_10 : Rule :=
  ⟨"黑土地保护", "黑土地保护", "", "纳入政府绩效考核和领导干部离任审计", .duty⟩
theorem rule_d99aee4c0f45_10 (e : Evidence) :
    review check_d99aee4c0f45_10 e = outcome check_d99aee4c0f45_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d99aee4c0f45_10.context = .yes ∧ e.party check_d99aee4c0f45_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d99aee4c0f45_10.action = .yes ∧ qualification check_d99aee4c0f45_10 e = .yes :=
  review_iff check_d99aee4c0f45_10 e
example : tests check_d99aee4c0f45_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十八条（节选）　对取得重大技术突破、获得重要专利成果，有效填补国家和省产业技术空白，成功转化后能推动产业发展，产生较大经济效益的人才和团队，应当给予相应资金支持。
适用语境与履行义务
-/
def check_fd0676113048_48 : Rule :=
  ⟨"对取得重大技术突破、获得重要专利成果，有效填补国家和省产业技术空白，成功转化后能推动产业发展，产生较大经济效益的人才和团队", "对取得重大技术突破、获得重要专利成果，有效填补国家和省产业技术空白，成功转化后能推动产业发展，产生较大经济效益的人才和团队", "", "给予相应资金支持", .duty⟩
theorem rule_fd0676113048_48 (e : Evidence) :
    review check_fd0676113048_48 e = outcome check_fd0676113048_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd0676113048_48.context = .yes ∧ e.party check_fd0676113048_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd0676113048_48.action = .yes ∧ qualification check_fd0676113048_48 e = .yes :=
  review_iff check_fd0676113048_48 e
example : tests check_fd0676113048_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第八条（节选）　每年春节假期后的第一周为“长春营商环境宣传周”，市、县（市）区人民政府应当通过宣传、对话、招商、服务等活动，营造良好营商环境氛围。
适用语境与履行义务
-/
def check_45549668c7df_8 : Rule :=
  ⟨"每年春节假期后的第一周为“长春营商环境宣传周”", "市、县（市）区人民政府", "", "通过宣传、对话、招商、服务等活动，营造良好营商环境氛围", .duty⟩
theorem rule_45549668c7df_8 (e : Evidence) :
    review check_45549668c7df_8 e = outcome check_45549668c7df_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_45549668c7df_8.context = .yes ∧ e.party check_45549668c7df_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45549668c7df_8.action = .yes ∧ qualification check_45549668c7df_8 e = .yes :=
  review_iff check_45549668c7df_8 e
example : tests check_45549668c7df_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四十九条（节选）　提出法规案应当签署。
适用语境与履行义务
-/
def check_3808b0159140_49 : Rule :=
  ⟨"提出法规案", "提出法规案", "", "签署", .duty⟩
theorem rule_3808b0159140_49 (e : Evidence) :
    review check_3808b0159140_49 e = outcome check_3808b0159140_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_3808b0159140_49.context = .yes ∧ e.party check_3808b0159140_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3808b0159140_49.action = .yes ∧ qualification check_3808b0159140_49 e = .yes :=
  review_iff check_3808b0159140_49 e
example : tests check_3808b0159140_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第十二条（节选）　市、县（市）、双阳区、九台区人民政府应当组织有关部门开展公众出行调查，作为优化城市公共汽电车线路和站点布局的依据。
适用语境与履行义务
-/
def check_73c706626289_12 : Rule :=
  ⟨"市、县（市）、双阳区、九台区人民政府", "市、县（市）、双阳区、九台区人民政府", "", "组织有关部门开展公众出行调查，作为优化城市公共汽电车线路和站点布局的依据", .duty⟩
theorem rule_73c706626289_12 (e : Evidence) :
    review check_73c706626289_12 e = outcome check_73c706626289_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_73c706626289_12.context = .yes ∧ e.party check_73c706626289_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73c706626289_12.action = .yes ∧ qualification check_73c706626289_12 e = .yes :=
  review_iff check_73c706626289_12 e
example : tests check_73c706626289_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第二十五条（节选）　乘客应当予以配合。
适用语境与履行义务
-/
def check_8fad988accee_25 : Rule :=
  ⟨"乘客", "乘客", "", "予以配合", .duty⟩
theorem rule_8fad988accee_25 (e : Evidence) :
    review check_8fad988accee_25 e = outcome check_8fad988accee_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fad988accee_25.context = .yes ∧ e.party check_8fad988accee_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fad988accee_25.action = .yes ∧ qualification check_8fad988accee_25 e = .yes :=
  review_iff check_8fad988accee_25 e
example : tests check_8fad988accee_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第四十二条（节选）　城市管理有关部门应当将违反城市管理规定的严重违法失信行为主体，依法纳入行业监管平台和社会信用体系，对违法失信主体实行联合惩戒。
适用语境与履行义务
-/
def check_0b4d06f02c98_42 : Rule :=
  ⟨"城市管理有关部门", "城市管理有关部门", "", "将违反城市管理规定的严重违法失信行为主体，依法纳入行业监管平台和社会信用体系，对违法失信主体实行联合惩戒", .duty⟩
theorem rule_0b4d06f02c98_42 (e : Evidence) :
    review check_0b4d06f02c98_42 e = outcome check_0b4d06f02c98_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b4d06f02c98_42.context = .yes ∧ e.party check_0b4d06f02c98_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b4d06f02c98_42.action = .yes ∧ qualification check_0b4d06f02c98_42 e = .yes :=
  review_iff check_0b4d06f02c98_42 e
example : tests check_0b4d06f02c98_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三十九条（节选）　市、县（市）区人民政府应当组织有关部门、乡（镇）人民政府和街道办事处，定期对本行政区域内幼儿园的安全工作进行专项检查，落实综合治理措施。
适用语境与履行义务
-/
def check_d9106782bc39_39 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "组织有关部门、乡（镇）人民政府和街道办事处，定期对本行政区域内幼儿园的安全工作进行专项检查，落实综合治理措施", .duty⟩
theorem rule_d9106782bc39_39 (e : Evidence) :
    review check_d9106782bc39_39 e = outcome check_d9106782bc39_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9106782bc39_39.context = .yes ∧ e.party check_d9106782bc39_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9106782bc39_39.action = .yes ∧ qualification check_d9106782bc39_39 e = .yes :=
  review_iff check_d9106782bc39_39 e
example : tests check_d9106782bc39_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第二十六条（节选）　对已经施划的道路停车泊位，应当组织年度评估，并根据评估结果进行调整。
适用语境与履行义务
-/
def check_a13915b9f595_26 : Rule :=
  ⟨"对已经施划的道路停车泊位", "对已经施划的道路停车泊位", "", "组织年度评估，并根据评估结果进行调整", .duty⟩
theorem rule_a13915b9f595_26 (e : Evidence) :
    review check_a13915b9f595_26 e = outcome check_a13915b9f595_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a13915b9f595_26.context = .yes ∧ e.party check_a13915b9f595_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a13915b9f595_26.action = .yes ∧ qualification check_a13915b9f595_26 e = .yes :=
  review_iff check_a13915b9f595_26 e
example : tests check_a13915b9f595_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十八条（节选）　保障城市运行的企业事业单位应当做好交通、通信、供水、供电、排水、清雪等设施的维护。
适用语境与履行义务
-/
def check_496f77c7568f_38 : Rule :=
  ⟨"保障城市运行的企业事业单位", "保障城市运行的企业事业单位", "", "做好交通、通信、供水、供电、排水、清雪等设施的维护", .duty⟩
theorem rule_496f77c7568f_38 (e : Evidence) :
    review check_496f77c7568f_38 e = outcome check_496f77c7568f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_496f77c7568f_38.context = .yes ∧ e.party check_496f77c7568f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_496f77c7568f_38.action = .yes ∧ qualification check_496f77c7568f_38 e = .yes :=
  review_iff check_496f77c7568f_38 e
example : tests check_496f77c7568f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二十九条（节选）　各级人民政府自然资源主管部门和农业、蔬菜行政主管部门对本行政区域内发生的破坏永久基本农田内耕地的行为，有权纠正处理。
适用语境与行使权利
-/
def check_ed6aa9107147_29 : Rule :=
  ⟨"各级人民政府自然资源主管部门和农业、蔬菜行政主管部门对本行政区域内发生的破坏永久基本农田内耕地的行为", "各级人民政府自然资源主管部门和农业、蔬菜行政主管部门对本行政区域内发生的破坏永久基本农田内耕地的行为", "", "纠正处理", .right⟩
theorem rule_ed6aa9107147_29 (e : Evidence) :
    review check_ed6aa9107147_29 e = outcome check_ed6aa9107147_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6aa9107147_29.context = .yes ∧ e.party check_ed6aa9107147_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6aa9107147_29.action = .yes ∧ qualification check_ed6aa9107147_29 e = .yes :=
  review_iff check_ed6aa9107147_29 e
example : tests check_ed6aa9107147_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十九条（节选）　对于涉及国家利益和社会公共利益的重大技术攻关项目，市、县（市）区人民政府可以通过下达指令性任务等方式，组织关键核心技术攻关项目。
适用语境与选择办理
-/
def check_61cff7ee9619_19 : Rule :=
  ⟨"对于涉及国家利益和社会公共利益的重大技术攻关项目", "市、县（市）区人民政府", "", "通过下达指令性任务等方式，组织关键核心技术攻关项目", .choice⟩
theorem rule_61cff7ee9619_19 (e : Evidence) :
    review check_61cff7ee9619_19 e = outcome check_61cff7ee9619_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_61cff7ee9619_19.context = .yes ∧ e.party check_61cff7ee9619_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61cff7ee9619_19.action = .yes ∧ qualification check_61cff7ee9619_19 e = .yes :=
  review_iff check_61cff7ee9619_19 e
example : tests check_61cff7ee9619_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第二十七条（节选）　责任报告单位应当按照国家规定的内容、程序、时限和方式报告。
适用语境与履行义务
-/
def check_8107e6000256_27 : Rule :=
  ⟨"责任报告单位", "责任报告单位", "", "按照国家规定的内容、程序、时限和方式报告", .duty⟩
theorem rule_8107e6000256_27 (e : Evidence) :
    review check_8107e6000256_27 e = outcome check_8107e6000256_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8107e6000256_27.context = .yes ∧ e.party check_8107e6000256_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8107e6000256_27.action = .yes ∧ qualification check_8107e6000256_27 e = .yes :=
  review_iff check_8107e6000256_27 e
example : tests check_8107e6000256_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四条（节选）　高新区应当是高新技术产业化基地、高新技术及其产品的产出和贸易基地、高新技术企业和创新人才的培育基地、高新技术成果转化基地，集产学研相结合、技工贸一体化的经济发展特定区域。
适用语境与履行义务
-/
def check_4604e8b75234_4 : Rule :=
  ⟨"高新区", "高新区", "", "是高新技术产业化基地、高新技术及其产品的产出和贸易基地、高新技术企业和创新人才的培育基地、高新技术成果转化基地，集产学研相结合、技工贸一体化的经济发展特定区域", .duty⟩
theorem rule_4604e8b75234_4 (e : Evidence) :
    review check_4604e8b75234_4 e = outcome check_4604e8b75234_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4604e8b75234_4.context = .yes ∧ e.party check_4604e8b75234_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4604e8b75234_4.action = .yes ∧ qualification check_4604e8b75234_4 e = .yes :=
  review_iff check_4604e8b75234_4 e
example : tests check_4604e8b75234_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
