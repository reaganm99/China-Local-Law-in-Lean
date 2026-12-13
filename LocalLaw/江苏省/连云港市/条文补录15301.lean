import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第三十八条（节选）　实施行政检查“双随机、一公开”，除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域、安全生产监管需要外，行政检查应当通过随机抽取检查对象、随机选派检查人员、抽查结果及时向社会公开的方式进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee3cb8939a94_38 : Rule :=
  ⟨"实施行政检查“双随机、一公开”，除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域、安全生产监管需要外，行政检查", "本分句依上下文确定的适用主体", "", "通过随机抽取检查对象、随机选派检查人员、抽查结果及时向社会公开的方式进行", .duty⟩
theorem rule_ee3cb8939a94_38 (e : Evidence) :
    review check_ee3cb8939a94_38 e = outcome check_ee3cb8939a94_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee3cb8939a94_38.context = .yes ∧ e.party check_ee3cb8939a94_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee3cb8939a94_38.action = .yes ∧ qualification check_ee3cb8939a94_38 e = .yes :=
  review_iff check_ee3cb8939a94_38 e
example : tests check_ee3cb8939a94_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第八条（节选）　农贸市场专项规划应当纳入国土空间规划和控制性详细规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_066b49700ce5_8 : Rule :=
  ⟨"农贸市场专项规划", "农贸市场专项规划", "", "纳入国土空间规划和控制性详细规划", .duty⟩
theorem rule_066b49700ce5_8 (e : Evidence) :
    review check_066b49700ce5_8 e = outcome check_066b49700ce5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_066b49700ce5_8.context = .yes ∧ e.party check_066b49700ce5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066b49700ce5_8.action = .yes ∧ qualification check_066b49700ce5_8 e = .yes :=
  review_iff check_066b49700ce5_8 e
example : tests check_066b49700ce5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十一条（节选）　卫生健康、民政等行政部门和残疾人联合会应当广泛动员，加强婚检、孕前优生健康检查宣传，引导社会关注“健康宝贝工程”的产前和新生儿疾病筛查免费项目，降低致死致残出生缺陷发生率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7040f54ed273_11 : Rule :=
  ⟨"卫生健康、民政等行政部门和残疾人联合会", "本分句依上下文确定的适用主体", "", "广泛动员，加强婚检、孕前优生健康检查宣传，引导社会关注“健康宝贝工程”的产前和新生儿疾病筛查免费项目，降低致死致残出生缺陷发生率", .duty⟩
theorem rule_7040f54ed273_11 (e : Evidence) :
    review check_7040f54ed273_11 e = outcome check_7040f54ed273_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7040f54ed273_11.context = .yes ∧ e.party check_7040f54ed273_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7040f54ed273_11.action = .yes ∧ qualification check_7040f54ed273_11 e = .yes :=
  review_iff check_7040f54ed273_11 e
example : tests check_7040f54ed273_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第二十八条（节选）　自然人、法人或者其他组织自行在海洋牧场规划区内开展海洋生物增殖放流活动的，应当依据水生生物增殖放流物种名录编制放流方案，在实施增殖放流十五日前报送海洋与渔业行政主管部门备案，并接受监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6b684cc7f61_28 : Rule :=
  ⟨"自然人、法人或者其他组织自行在海洋牧场规划区内开展海洋生物增殖放流活动的，", "本分句依上下文确定的适用主体", "", "依据水生生物增殖放流物种名录编制放流方案，在实施增殖放流十五日前报送海洋与渔业行政主管部门备案，并接受监督检查", .duty⟩
theorem rule_a6b684cc7f61_28 (e : Evidence) :
    review check_a6b684cc7f61_28 e = outcome check_a6b684cc7f61_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6b684cc7f61_28.context = .yes ∧ e.party check_a6b684cc7f61_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6b684cc7f61_28.action = .yes ∧ qualification check_a6b684cc7f61_28 e = .yes :=
  review_iff check_a6b684cc7f61_28 e
example : tests check_a6b684cc7f61_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十四条（节选）　微型消防站的建设管理单位应当为其队员履行消防工作职责提供必要保障，鼓励为队员购买人身意外伤害保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e341f0e8bb79_14 : Rule :=
  ⟨"微型消防站的建设管理单位", "微型消防站的建设管理单位", "", "为其队员履行消防工作职责提供必要保障，鼓励为队员购买人身意外伤害保险", .duty⟩
theorem rule_e341f0e8bb79_14 (e : Evidence) :
    review check_e341f0e8bb79_14 e = outcome check_e341f0e8bb79_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e341f0e8bb79_14.context = .yes ∧ e.party check_e341f0e8bb79_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e341f0e8bb79_14.action = .yes ∧ qualification check_e341f0e8bb79_14 e = .yes :=
  review_iff check_e341f0e8bb79_14 e
example : tests check_e341f0e8bb79_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十二条（节选）　租赁厂房、仓库的出租人、承租人应当以书面形式明确各方的消防安全责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e341f0e8bb79_22 : Rule :=
  ⟨"租赁厂房、仓库的出租人、承租人", "本分句依上下文确定的适用主体", "", "以书面形式明确各方的消防安全责任", .duty⟩
theorem rule_e341f0e8bb79_22 (e : Evidence) :
    review check_e341f0e8bb79_22 e = outcome check_e341f0e8bb79_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e341f0e8bb79_22.context = .yes ∧ e.party check_e341f0e8bb79_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e341f0e8bb79_22.action = .yes ∧ qualification check_e341f0e8bb79_22 e = .yes :=
  review_iff check_e341f0e8bb79_22 e
example : tests check_e341f0e8bb79_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第十三条（节选）　市、县（区）人民政府应当建立应急献血保障机制，制定应急预案，保障应急用血需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a7c3c549887_13 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "建立应急献血保障机制，制定应急预案，保障应急用血需要", .duty⟩
theorem rule_2a7c3c549887_13 (e : Evidence) :
    review check_2a7c3c549887_13 e = outcome check_2a7c3c549887_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a7c3c549887_13.context = .yes ∧ e.party check_2a7c3c549887_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a7c3c549887_13.action = .yes ∧ qualification check_2a7c3c549887_13 e = .yes :=
  review_iff check_2a7c3c549887_13 e
example : tests check_2a7c3c549887_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第二十八条（节选）　电梯发生事故、存在严重事故隐患未及时消除，或者存在其他安全管理问题的，特种设备安全监督管理部门可以约谈有关单位主要负责人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27f5de6fba15_28 : Rule :=
  ⟨"电梯发生事故、存在严重事故隐患未及时消除，或者存在其他安全管理问题的", "特种设备安全监督管理部门", "", "约谈有关单位主要负责人", .choice⟩
theorem rule_27f5de6fba15_28 (e : Evidence) :
    review check_27f5de6fba15_28 e = outcome check_27f5de6fba15_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_27f5de6fba15_28.context = .yes ∧ e.party check_27f5de6fba15_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27f5de6fba15_28.action = .yes ∧ qualification check_27f5de6fba15_28 e = .yes :=
  review_iff check_27f5de6fba15_28 e
example : tests check_27f5de6fba15_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十七条（节选）　市场监督管理（知识产权）部门应当为企业办理药品专利权期限补偿、化解药品专利纠纷提供政策咨询、业务指导等公共服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a915530506b_37 : Rule :=
  ⟨"市场监督管理（知识产权）部门", "市场监督管理（知识产权）部门", "", "为企业办理药品专利权期限补偿、化解药品专利纠纷提供政策咨询、业务指导等公共服务", .duty⟩
theorem rule_6a915530506b_37 (e : Evidence) :
    review check_6a915530506b_37 e = outcome check_6a915530506b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a915530506b_37.context = .yes ∧ e.party check_6a915530506b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a915530506b_37.action = .yes ∧ qualification check_6a915530506b_37 e = .yes :=
  review_iff check_6a915530506b_37 e
example : tests check_6a915530506b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十七条（节选）　在集中式饮用水水源准保护区内，改建项目应当削减排污量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52b7c05a78a8_17 : Rule :=
  ⟨"在集中式饮用水水源准保护区内", "改建项目", "", "削减排污量", .duty⟩
theorem rule_52b7c05a78a8_17 (e : Evidence) :
    review check_52b7c05a78a8_17 e = outcome check_52b7c05a78a8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b7c05a78a8_17.context = .yes ∧ e.party check_52b7c05a78a8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b7c05a78a8_17.action = .yes ∧ qualification check_52b7c05a78a8_17 e = .yes :=
  review_iff check_52b7c05a78a8_17 e
example : tests check_52b7c05a78a8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三十四条（节选）　市、县（区）人民政府应当严格控制并有计划清退集中式饮用水水源保护区和准保护区所涉区域内直播水稻种植和高密度水产养殖，防止污染饮用水水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52b7c05a78a8_34 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "严格控制并有计划清退集中式饮用水水源保护区和准保护区所涉区域内直播水稻种植和高密度水产养殖，防止污染饮用水水源", .duty⟩
theorem rule_52b7c05a78a8_34 (e : Evidence) :
    review check_52b7c05a78a8_34 e = outcome check_52b7c05a78a8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b7c05a78a8_34.context = .yes ∧ e.party check_52b7c05a78a8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b7c05a78a8_34.action = .yes ∧ qualification check_52b7c05a78a8_34 e = .yes :=
  review_iff check_52b7c05a78a8_34 e
example : tests check_52b7c05a78a8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
