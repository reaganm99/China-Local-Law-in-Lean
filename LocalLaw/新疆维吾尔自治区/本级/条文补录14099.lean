import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十三条（节选）　县级以上人民政府司法行政部门根据需要，可以依托公共法律服务中心、矛盾纠纷多元化解中心、政务服务中心等服务平台设立人民调解中心。
可选行为记录
-/
def check_9d83558788e6_13 : Rule :=
  ⟨"县级以上人民政府司法行政部门根据需要，", "依托公共法律服务中心、矛盾纠纷多元化解中心、政务服务中心等服务平台设立人民调解中心", .ordinary⟩
theorem rule_9d83558788e6_13 (e : Evidence) :
    (review check_9d83558788e6_13 e = success check_9d83558788e6_13.mode ↔
      e.scope check_9d83558788e6_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9d83558788e6_13 e = .yes ∧ e.actionRecord check_9d83558788e6_13.action = .yes) ∧
    (review check_9d83558788e6_13 e = .unused ↔
      e.scope check_9d83558788e6_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9d83558788e6_13 e, unused_iff check_9d83558788e6_13 e⟩
example : tests check_9d83558788e6_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十七条（节选）　企业、事业单位和个人可以对公开的信息资源依法进行增值开发利用，向社会提供公益性服务或者有偿服务。
可选行为记录
-/
def check_1ac8ba9c4060_27 : Rule :=
  ⟨"企业、事业单位和个人", "对公开的信息资源依法进行增值开发利用，向社会提供公益性服务或者有偿服务", .ordinary⟩
theorem rule_1ac8ba9c4060_27 (e : Evidence) :
    (review check_1ac8ba9c4060_27 e = success check_1ac8ba9c4060_27.mode ↔
      e.scope check_1ac8ba9c4060_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1ac8ba9c4060_27 e = .yes ∧ e.actionRecord check_1ac8ba9c4060_27.action = .yes) ∧
    (review check_1ac8ba9c4060_27 e = .unused ↔
      e.scope check_1ac8ba9c4060_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1ac8ba9c4060_27 e, unused_iff check_1ac8ba9c4060_27 e⟩
example : tests check_1ac8ba9c4060_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第六条（节选）　鼓励公民、法人和其他组织通过捐赠、申请设立公益性基金会等方式提供资金支持，也可以通过提供技术、宣传咨询等活动开展志愿服务，参与喀什古城保护工作。
可选行为记录
-/
def check_57cd084872b5_6 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过捐赠、申请设立公益性基金会等方式提供资金支持，也", "通过提供技术、宣传咨询等活动开展志愿服务，参与喀什古城保护工作", .ordinary⟩
theorem rule_57cd084872b5_6 (e : Evidence) :
    (review check_57cd084872b5_6 e = success check_57cd084872b5_6.mode ↔
      e.scope check_57cd084872b5_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_57cd084872b5_6 e = .yes ∧ e.actionRecord check_57cd084872b5_6.action = .yes) ∧
    (review check_57cd084872b5_6 e = .unused ↔
      e.scope check_57cd084872b5_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_57cd084872b5_6 e, unused_iff check_57cd084872b5_6 e⟩
example : tests check_57cd084872b5_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十八条（节选）　预购或者预租房屋，房屋预购人或者预租人可以凭签订的预购房屋买卖合同或者预租合同，向登记机构申请办理预告登记。
可选行为记录
-/
def check_9305dbd0e8f0_48 : Rule :=
  ⟨"预购或者预租房屋，房屋预购人或者预租人", "凭签订的预购房屋买卖合同或者预租合同，向登记机构申请办理预告登记", .ordinary⟩
theorem rule_9305dbd0e8f0_48 (e : Evidence) :
    (review check_9305dbd0e8f0_48 e = success check_9305dbd0e8f0_48.mode ↔
      e.scope check_9305dbd0e8f0_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9305dbd0e8f0_48 e = .yes ∧ e.actionRecord check_9305dbd0e8f0_48.action = .yes) ∧
    (review check_9305dbd0e8f0_48 e = .unused ↔
      e.scope check_9305dbd0e8f0_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9305dbd0e8f0_48 e, unused_iff check_9305dbd0e8f0_48 e⟩
example : tests check_9305dbd0e8f0_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第十九条（节选）　天山自然遗产地限建区内，可以建设与自然遗产保护有关的设施。
可选行为记录
-/
def check_9ad033b7f82c_19 : Rule :=
  ⟨"天山自然遗产地限建区内，", "建设与自然遗产保护有关的设施", .ordinary⟩
theorem rule_9ad033b7f82c_19 (e : Evidence) :
    (review check_9ad033b7f82c_19 e = success check_9ad033b7f82c_19.mode ↔
      e.scope check_9ad033b7f82c_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9ad033b7f82c_19 e = .yes ∧ e.actionRecord check_9ad033b7f82c_19.action = .yes) ∧
    (review check_9ad033b7f82c_19 e = .unused ↔
      e.scope check_9ad033b7f82c_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9ad033b7f82c_19 e, unused_iff check_9ad033b7f82c_19 e⟩
example : tests check_9ad033b7f82c_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十七条（节选）　常务委员会开展财政经济工作监督，可以组织开展专题调查研究，提出报告。
可选行为记录
-/
def check_6b08f83b555a_37 : Rule :=
  ⟨"常务委员会开展财政经济工作监督，", "组织开展专题调查研究，提出报告", .ordinary⟩
theorem rule_6b08f83b555a_37 (e : Evidence) :
    (review check_6b08f83b555a_37 e = success check_6b08f83b555a_37.mode ↔
      e.scope check_6b08f83b555a_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6b08f83b555a_37 e = .yes ∧ e.actionRecord check_6b08f83b555a_37.action = .yes) ∧
    (review check_6b08f83b555a_37 e = .unused ↔
      e.scope check_6b08f83b555a_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6b08f83b555a_37 e, unused_iff check_6b08f83b555a_37 e⟩
example : tests check_6b08f83b555a_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十四条（节选）　自治区标准化主管部门会同同级节能主管部门和其他有关部门，对未制定节能国家标准、行业标准或者需要制定严于节能国家标准、行业标准的用能产品、设备和生产工艺，可以制定自治区节能地方标准。
可选行为记录
-/
def check_9c5d8ecfc70d_14 : Rule :=
  ⟨"自治区标准化主管部门会同同级节能主管部门和其他有关部门，对未制定节能国家标准、行业标准或者需要制定严于节能国家标准、行业标准的用能产品、设备和生产工艺，", "制定自治区节能地方标准", .ordinary⟩
theorem rule_9c5d8ecfc70d_14 (e : Evidence) :
    (review check_9c5d8ecfc70d_14 e = success check_9c5d8ecfc70d_14.mode ↔
      e.scope check_9c5d8ecfc70d_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9c5d8ecfc70d_14 e = .yes ∧ e.actionRecord check_9c5d8ecfc70d_14.action = .yes) ∧
    (review check_9c5d8ecfc70d_14 e = .unused ↔
      e.scope check_9c5d8ecfc70d_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9c5d8ecfc70d_14 e, unused_iff check_9c5d8ecfc70d_14 e⟩
example : tests check_9c5d8ecfc70d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十九条（节选）　全国家庭教育宣传周期间，国家机关、企业事业单位、群团组织、社会组织、居民委员会、村民委员会等，可以通过公益宣传、讲座、论坛、经验分享会、实践活动等形式，集中开展家庭教育宣传以及公益性指导服务活动。
可选行为记录
-/
def check_fc88c3d63b66_19 : Rule :=
  ⟨"全国家庭教育宣传周期间，国家机关、企业事业单位、群团组织、社会组织、居民委员会、村民委员会等，", "通过公益宣传、讲座、论坛、经验分享会、实践活动等形式，集中开展家庭教育宣传以及公益性指导服务活动", .ordinary⟩
theorem rule_fc88c3d63b66_19 (e : Evidence) :
    (review check_fc88c3d63b66_19 e = success check_fc88c3d63b66_19.mode ↔
      e.scope check_fc88c3d63b66_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fc88c3d63b66_19 e = .yes ∧ e.actionRecord check_fc88c3d63b66_19.action = .yes) ∧
    (review check_fc88c3d63b66_19 e = .unused ↔
      e.scope check_fc88c3d63b66_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fc88c3d63b66_19 e, unused_iff check_fc88c3d63b66_19 e⟩
example : tests check_fc88c3d63b66_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第五条（节选）　县级以上人民政府有关行政主管部门按照职责分工管理本行政区域内本部门、本行业的标准化工作，可以制定标准化工作专项规划。
可选行为记录
-/
def check_6faa9a96f8e2_5 : Rule :=
  ⟨"县级以上人民政府有关行政主管部门按照职责分工管理本行政区域内本部门、本行业的标准化工作，", "制定标准化工作专项规划", .ordinary⟩
theorem rule_6faa9a96f8e2_5 (e : Evidence) :
    (review check_6faa9a96f8e2_5 e = success check_6faa9a96f8e2_5.mode ↔
      e.scope check_6faa9a96f8e2_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6faa9a96f8e2_5 e = .yes ∧ e.actionRecord check_6faa9a96f8e2_5.action = .yes) ∧
    (review check_6faa9a96f8e2_5 e = .unused ↔
      e.scope check_6faa9a96f8e2_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6faa9a96f8e2_5 e, unused_iff check_6faa9a96f8e2_5 e⟩
example : tests check_6faa9a96f8e2_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十八条（节选）　职工代表大会根据需要可以设立专门委员会或者专门小组，负责办理职工代表大会交办的事项。
可选行为记录
-/
def check_f5bd4de48afe_28 : Rule :=
  ⟨"职工代表大会根据需要", "设立专门委员会或者专门小组，负责办理职工代表大会交办的事项", .ordinary⟩
theorem rule_f5bd4de48afe_28 (e : Evidence) :
    (review check_f5bd4de48afe_28 e = success check_f5bd4de48afe_28.mode ↔
      e.scope check_f5bd4de48afe_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f5bd4de48afe_28 e = .yes ∧ e.actionRecord check_f5bd4de48afe_28.action = .yes) ∧
    (review check_f5bd4de48afe_28 e = .unused ↔
      e.scope check_f5bd4de48afe_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f5bd4de48afe_28 e, unused_iff check_f5bd4de48afe_28 e⟩
example : tests check_f5bd4de48afe_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十条（节选）　平台企业以及与平台企业合作用工的企业，与依托平台就业并形成劳动关系的新就业形态劳动者，可以就计件单价、订单分配、抽成比例、劳动量与劳动强度、报酬支付办法、进入退出平台规则、工作时间、休息休假、劳动安全卫生、奖惩制度、补充保险等直接涉及劳动者权益的事项开展集体协商。
可选行为记录
-/
def check_505ecf508649_10 : Rule :=
  ⟨"平台企业以及与平台企业合作用工的企业，与依托平台就业并形成劳动关系的新就业形态劳动者，", "就计件单价、订单分配、抽成比例、劳动量与劳动强度、报酬支付办法、进入退出平台规则、工作时间、休息休假、劳动安全卫生、奖惩制度、补充保险等直接涉及劳动者权益的事项开展集体协商", .ordinary⟩
theorem rule_505ecf508649_10 (e : Evidence) :
    (review check_505ecf508649_10 e = success check_505ecf508649_10.mode ↔
      e.scope check_505ecf508649_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_505ecf508649_10 e = .yes ∧ e.actionRecord check_505ecf508649_10.action = .yes) ∧
    (review check_505ecf508649_10 e = .unused ↔
      e.scope check_505ecf508649_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_505ecf508649_10 e, unused_iff check_505ecf508649_10 e⟩
example : tests check_505ecf508649_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十一条（节选）　市人民政府土地行政主管部门依法对开发区的上地进行统一管理，并根据开发区建设发展的实际需要，可以委托其在开发区的土地管理机构依法办理工商登记和税务登记等手续。
可选委托记录
-/
def check_a07bc7351f03_11 : Rule :=
  ⟨"市人民政府土地行政主管部门依法对开发区的上地进行统一管理，并根据开发区建设发展的实际需要，", "委托其在开发区的土地管理机构依法办理工商登记和税务登记等手续", .delegate⟩
theorem rule_a07bc7351f03_11 (e : Evidence) :
    (review check_a07bc7351f03_11 e = success check_a07bc7351f03_11.mode ↔
      e.scope check_a07bc7351f03_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a07bc7351f03_11 e = .yes ∧ e.actionRecord check_a07bc7351f03_11.action = .yes) ∧
    (review check_a07bc7351f03_11 e = .unused ↔
      e.scope check_a07bc7351f03_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a07bc7351f03_11 e, unused_iff check_a07bc7351f03_11 e⟩
example : tests check_a07bc7351f03_11 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

end LocalLaw.Supplement
