import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十一条（节选）　市、县（市、区）人民政府引进世界一流的顶尖人才团队，可以简化程序、一事一议、特事特办。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc288d5eb02b_11 : Rule :=
  ⟨"市、县（市、区）人民政府引进世界一流的顶尖人才团队，", "本分句依上下文确定的适用主体", "", "简化程序、一事一议、特事特办", .choice⟩
theorem rule_dc288d5eb02b_11 (e : Evidence) :
    review check_dc288d5eb02b_11 e = outcome check_dc288d5eb02b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc288d5eb02b_11.context = .yes ∧ e.party check_dc288d5eb02b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc288d5eb02b_11.action = .yes ∧ qualification check_dc288d5eb02b_11 e = .yes :=
  review_iff check_dc288d5eb02b_11 e
example : tests check_dc288d5eb02b_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十四条（节选）　实行高层次人才服务“一卡通”制度，高层次人才凭卡可以享受政策咨询、出入境、落户、子女入学、配偶就业、医疗保健、人才安居等“一站式”服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc288d5eb02b_34 : Rule :=
  ⟨"实行高层次人才服务“一卡通”制度，高层次人才凭卡", "本分句依上下文确定的适用主体", "", "享受政策咨询、出入境、落户、子女入学、配偶就业、医疗保健、人才安居等“一站式”服务", .choice⟩
theorem rule_dc288d5eb02b_34 (e : Evidence) :
    review check_dc288d5eb02b_34 e = outcome check_dc288d5eb02b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc288d5eb02b_34.context = .yes ∧ e.party check_dc288d5eb02b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc288d5eb02b_34.action = .yes ∧ qualification check_dc288d5eb02b_34 e = .yes :=
  review_iff check_dc288d5eb02b_34 e
example : tests check_dc288d5eb02b_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，对标国际高标准市场规则体系，以市场主体需求为导向，加快转变政府职能，创新体制机制，降低制度性交易成本，打造“万事好通”营商环境品牌，营造稳定、公平、透明、可预期的发展环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2def7840c361_3 : Rule :=
  ⟨"优化营商环境", "本分句依上下文确定的适用主体", "", "坚持市场化、法治化、国际化原则，对标国际高标准市场规则体系，以市场主体需求为导向，加快转变政府职能，创新体制机制，降低制度性交易成本，打造“万事好通”营商环境品牌，营造稳定、公平、透明、可预期的发展环境", .duty⟩
theorem rule_2def7840c361_3 (e : Evidence) :
    review check_2def7840c361_3 e = outcome check_2def7840c361_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2def7840c361_3.context = .yes ∧ e.party check_2def7840c361_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2def7840c361_3.action = .yes ∧ qualification check_2def7840c361_3 e = .yes :=
  review_iff check_2def7840c361_3 e
example : tests check_2def7840c361_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87603b381bc0_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_87603b381bc0_60 (e : Evidence) :
    review check_87603b381bc0_60 e = outcome check_87603b381bc0_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_87603b381bc0_60.context = .yes ∧ e.party check_87603b381bc0_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87603b381bc0_60.action = .yes ∧ qualification check_87603b381bc0_60 e = .yes :=
  review_iff check_87603b381bc0_60 e
example : tests check_87603b381bc0_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第九条（节选）　公民应当牢固树立国家观念，爱党爱国爱人民爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1aff33edb91e_9 : Rule :=
  ⟨"公民", "公民", "", "牢固树立国家观念，爱党爱国爱人民爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结", .duty⟩
theorem rule_1aff33edb91e_9 (e : Evidence) :
    review check_1aff33edb91e_9 e = outcome check_1aff33edb91e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aff33edb91e_9.context = .yes ∧ e.party check_1aff33edb91e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aff33edb91e_9.action = .yes ∧ qualification check_1aff33edb91e_9 e = .yes :=
  review_iff check_1aff33edb91e_9 e
example : tests check_1aff33edb91e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第二十四条（节选）　停车位不足的城市街区，公安机关交通管理部门可以会同市政园林、城市管理部门，在具备停车条件的城市道路内施划临时停车泊位，规定泊位使用时间，设置警示标志，并及时向社会公布泊位设置的相关信息。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce0b4a0c23b1_24 : Rule :=
  ⟨"停车位不足的城市街区", "公安机关交通管理部门", "", "会同市政园林、城市管理部门，在具备停车条件的城市道路内施划临时停车泊位，规定泊位使用时间，设置警示标志，并及时向社会公布泊位设置的相关信息", .choice⟩
theorem rule_ce0b4a0c23b1_24 (e : Evidence) :
    review check_ce0b4a0c23b1_24 e = outcome check_ce0b4a0c23b1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0b4a0c23b1_24.context = .yes ∧ e.party check_ce0b4a0c23b1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0b4a0c23b1_24.action = .yes ∧ qualification check_ce0b4a0c23b1_24 e = .yes :=
  review_iff check_ce0b4a0c23b1_24 e
example : tests check_ce0b4a0c23b1_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第二十七条（节选）　因紧急情况、举办重大活动等需要，公安机关交通管理部门可以依法确定道路临时停车区，或者暂停道路临时停车泊位的使用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce0b4a0c23b1_27 : Rule :=
  ⟨"因紧急情况、举办重大活动等需要", "公安机关交通管理部门", "依法", "确定道路临时停车区，或者暂停道路临时停车泊位的使用", .choice⟩
theorem rule_ce0b4a0c23b1_27 (e : Evidence) :
    review check_ce0b4a0c23b1_27 e = outcome check_ce0b4a0c23b1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0b4a0c23b1_27.context = .yes ∧ e.party check_ce0b4a0c23b1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0b4a0c23b1_27.action = .yes ∧ qualification check_ce0b4a0c23b1_27 e = .yes :=
  review_iff check_ce0b4a0c23b1_27 e
example : tests check_ce0b4a0c23b1_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二十二条（节选）　托育机构、幼儿园、学校、校外培训机构、养老院、福利院、医院等单位的灭火和应急疏散预案中，应当明确火灾发生时保护所涉服务对象的具体措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_499aab650e6e_22 : Rule :=
  ⟨"托育机构、幼儿园、学校、校外培训机构、养老院、福利院、医院等单位的灭火和应急疏散预案中，", "本分句依上下文确定的适用主体", "", "明确火灾发生时保护所涉服务对象的具体措施", .duty⟩
theorem rule_499aab650e6e_22 (e : Evidence) :
    review check_499aab650e6e_22 e = outcome check_499aab650e6e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_499aab650e6e_22.context = .yes ∧ e.party check_499aab650e6e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_499aab650e6e_22.action = .yes ∧ qualification check_499aab650e6e_22 e = .yes :=
  review_iff check_499aab650e6e_22 e
example : tests check_499aab650e6e_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第三十一条（节选）　消防救援部门在执行火灾扑救任务时，对占用、堵塞消防车通道、消防车扑救作业场地等妨碍灭火救援的车辆和其他障碍物，可以依法予以清理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_499aab650e6e_31 : Rule :=
  ⟨"消防救援部门在执行火灾扑救任务时，对占用、堵塞消防车通道、消防车扑救作业场地等妨碍灭火救援的车辆和其他障碍物，", "本分句依上下文确定的适用主体", "依法", "予以清理", .choice⟩
theorem rule_499aab650e6e_31 (e : Evidence) :
    review check_499aab650e6e_31 e = outcome check_499aab650e6e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_499aab650e6e_31.context = .yes ∧ e.party check_499aab650e6e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_499aab650e6e_31.action = .yes ∧ qualification check_499aab650e6e_31 e = .yes :=
  review_iff check_499aab650e6e_31 e
example : tests check_499aab650e6e_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第十五条（节选）　负有知识产权管理职责的部门应当会同商务、卫生健康等部门，加强对南通蓝印花布印染技艺、南通仿真绣、如皋盆景技艺等非物质文化遗产以及民间文艺、老字号、中医药等领域的知识产权促进和保护，优化名录管理和分类服务，引导和支持相关主体通过专利申请、商标注册、作品登记、商业秘密保护等方式实现传承和创新发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d630212b1b1_15 : Rule :=
  ⟨"负有知识产权管理职责的部门", "负有知识产权管理职责的部门", "", "会同商务、卫生健康等部门，加强对南通蓝印花布印染技艺、南通仿真绣、如皋盆景技艺等非物质文化遗产以及民间文艺、老字号、中医药等领域的知识产权促进和保护，优化名录管理和分类服务，引导和支持相关主体通过专利申请、商标注册、作品登记、商业秘密保护等方式实现传承和创新发展", .duty⟩
theorem rule_6d630212b1b1_15 (e : Evidence) :
    review check_6d630212b1b1_15 e = outcome check_6d630212b1b1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d630212b1b1_15.context = .yes ∧ e.party check_6d630212b1b1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d630212b1b1_15.action = .yes ∧ qualification check_6d630212b1b1_15 e = .yes :=
  review_iff check_6d630212b1b1_15 e
example : tests check_6d630212b1b1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十七条（节选）　利用财政性资金或者国有资本购置、建设的重大科技基础设施、重大科研平台等创新平台和大型科学仪器设施，应当按照有关规定向社会开放共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84f95c50e780_27 : Rule :=
  ⟨"利用财政性资金或者国有资本购置、建设的重大科技基础设施、重大科研平台等创新平台和大型科学仪器设施，", "本分句依上下文确定的适用主体", "", "按照有关规定向社会开放共享", .duty⟩
theorem rule_84f95c50e780_27 (e : Evidence) :
    review check_84f95c50e780_27 e = outcome check_84f95c50e780_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_84f95c50e780_27.context = .yes ∧ e.party check_84f95c50e780_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84f95c50e780_27.action = .yes ∧ qualification check_84f95c50e780_27 e = .yes :=
  review_iff check_84f95c50e780_27 e
example : tests check_84f95c50e780_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第十四条（节选）　农业规模生产经营主体应当实行质量追溯管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e331550be6ae_14 : Rule :=
  ⟨"农业规模生产经营主体", "农业规模生产经营主体", "", "实行质量追溯管理", .duty⟩
theorem rule_e331550be6ae_14 (e : Evidence) :
    review check_e331550be6ae_14 e = outcome check_e331550be6ae_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e331550be6ae_14.context = .yes ∧ e.party check_e331550be6ae_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e331550be6ae_14.action = .yes ∧ qualification check_e331550be6ae_14 e = .yes :=
  review_iff check_e331550be6ae_14 e
example : tests check_e331550be6ae_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第十七条（节选）　轨道交通建设应当按照建设规划和国家规定的基本建设程序进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_512384e65fdf_17 : Rule :=
  ⟨"轨道交通建设", "轨道交通建设", "", "按照建设规划和国家规定的基本建设程序进行", .duty⟩
theorem rule_512384e65fdf_17 (e : Evidence) :
    review check_512384e65fdf_17 e = outcome check_512384e65fdf_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_512384e65fdf_17.context = .yes ∧ e.party check_512384e65fdf_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_512384e65fdf_17.action = .yes ∧ qualification check_512384e65fdf_17 e = .yes :=
  review_iff check_512384e65fdf_17 e
example : tests check_512384e65fdf_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第三十五条（节选）　轨道交通经营单位有权拒绝其单独进站乘车。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_512384e65fdf_35 : Rule :=
  ⟨"轨道交通经营单位", "轨道交通经营单位", "", "拒绝其单独进站乘车", .right⟩
theorem rule_512384e65fdf_35 (e : Evidence) :
    review check_512384e65fdf_35 e = outcome check_512384e65fdf_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_512384e65fdf_35.context = .yes ∧ e.party check_512384e65fdf_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_512384e65fdf_35.action = .yes ∧ qualification check_512384e65fdf_35 e = .yes :=
  review_iff check_512384e65fdf_35 e
example : tests check_512384e65fdf_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
