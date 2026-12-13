import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第十八条（节选）　在公路上行驶的货运车辆应当规范装载，装载物不得触地拖行、遗洒。
同句分段核对义务与禁止
-/
def check_ce5dd1c93fb7_18 : Rule :=
  ⟨⟨"在公路上行驶的货运车辆", .duty, "规范装载"⟩, ⟨"装载物", .ban, "触地拖行、遗洒"⟩⟩
theorem rule_ce5dd1c93fb7_18 (a b : Evidence) :
    review check_ce5dd1c93fb7_18 a b =
      (interpret check_ce5dd1c93fb7_18.first.mode .yes, interpret check_ce5dd1c93fb7_18.second.mode .yes) ↔
      (a.applies check_ce5dd1c93fb7_18.first = .yes ∧ a.occurrence check_ce5dd1c93fb7_18.first = .yes) ∧
      (b.applies check_ce5dd1c93fb7_18.second = .yes ∧ b.occurrence check_ce5dd1c93fb7_18.second = .yes) :=
  review_iff check_ce5dd1c93fb7_18 a b
example : tests check_ce5dd1c93fb7_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第二十条（节选）　房地产开发企业在项目开发建设过程中，应当统筹安排配套设施建设，项目占地范围内的配套基础设施必须与房屋主体工程同时或者先行规划、设计、施工和交付使用。
同句分段核对义务与义务
-/
def check_8f8537c30b88_20 : Rule :=
  ⟨⟨"房地产开发企业在项目开发建设过程中，", .duty, "统筹安排配套设施建设"⟩, ⟨"项目占地范围内的配套基础设施", .duty, "与房屋主体工程同时或者先行规划、设计、施工和交付使用"⟩⟩
theorem rule_8f8537c30b88_20 (a b : Evidence) :
    review check_8f8537c30b88_20 a b =
      (interpret check_8f8537c30b88_20.first.mode .yes, interpret check_8f8537c30b88_20.second.mode .yes) ↔
      (a.applies check_8f8537c30b88_20.first = .yes ∧ a.occurrence check_8f8537c30b88_20.first = .yes) ∧
      (b.applies check_8f8537c30b88_20.second = .yes ∧ b.occurrence check_8f8537c30b88_20.second = .yes) :=
  review_iff check_8f8537c30b88_20 a b
example : tests check_8f8537c30b88_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四十六条（节选）　同方向划有两条以上机动车道的交叉路口，未设置导向标志、标线的，左转弯的机动车应当提前驶入最左侧的车道转弯，右转弯的机动车应当提前驶入最右侧的车道转弯。
同句分段核对义务与义务
-/
def check_618dfc6ecd17_46 : Rule :=
  ⟨⟨"同方向划有两条以上机动车道的交叉路口，未设置导向标志、标线的，左转弯的机动车", .duty, "提前驶入最左侧的车道转弯"⟩, ⟨"右转弯的机动车", .duty, "提前驶入最右侧的车道转弯"⟩⟩
theorem rule_618dfc6ecd17_46 (a b : Evidence) :
    review check_618dfc6ecd17_46 a b =
      (interpret check_618dfc6ecd17_46.first.mode .yes, interpret check_618dfc6ecd17_46.second.mode .yes) ↔
      (a.applies check_618dfc6ecd17_46.first = .yes ∧ a.occurrence check_618dfc6ecd17_46.first = .yes) ∧
      (b.applies check_618dfc6ecd17_46.second = .yes ∧ b.occurrence check_618dfc6ecd17_46.second = .yes) :=
  review_iff check_618dfc6ecd17_46 a b
example : tests check_618dfc6ecd17_46 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第十条（节选）　机动车销售企业应当依法销售符合规定排放标准的机动车，所销售的机动车应当附有制造企业提供的排气污染物检测报告。
同句分段核对义务与义务
-/
def check_3ba297b75882_10 : Rule :=
  ⟨⟨"机动车销售企业", .duty, "依法销售符合规定排放标准的机动车"⟩, ⟨"所销售的机动车", .duty, "附有制造企业提供的排气污染物检测报告"⟩⟩
theorem rule_3ba297b75882_10 (a b : Evidence) :
    review check_3ba297b75882_10 a b =
      (interpret check_3ba297b75882_10.first.mode .yes, interpret check_3ba297b75882_10.second.mode .yes) ↔
      (a.applies check_3ba297b75882_10.first = .yes ∧ a.occurrence check_3ba297b75882_10.first = .yes) ∧
      (b.applies check_3ba297b75882_10.second = .yes ∧ b.occurrence check_3ba297b75882_10.second = .yes) :=
  review_iff check_3ba297b75882_10 a b
example : tests check_3ba297b75882_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十八条（节选）　物业保修期限内物业出现质量问题的，建设单位在接到业主、业主委员会或者其委托的物业服务企业的维修要求后，应当在二十四小时内派人到现场核查情况，情况属实的应当在七十二小时内予以维修。
同句分段核对义务与义务
-/
def check_6f620ce6e5e2_38 : Rule :=
  ⟨⟨"物业保修期限内物业出现质量问题的，建设单位在接到业主、业主委员会或者其委托的物业服务企业的维修要求后，", .duty, "在二十四小时内派人到现场核查情况"⟩, ⟨"情况属实的", .duty, "在七十二小时内予以维修"⟩⟩
theorem rule_6f620ce6e5e2_38 (a b : Evidence) :
    review check_6f620ce6e5e2_38 a b =
      (interpret check_6f620ce6e5e2_38.first.mode .yes, interpret check_6f620ce6e5e2_38.second.mode .yes) ↔
      (a.applies check_6f620ce6e5e2_38.first = .yes ∧ a.occurrence check_6f620ce6e5e2_38.first = .yes) ∧
      (b.applies check_6f620ce6e5e2_38.second = .yes ∧ b.occurrence check_6f620ce6e5e2_38.second = .yes) :=
  review_iff check_6f620ce6e5e2_38 a b
example : tests check_6f620ce6e5e2_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第十三条（节选）　国家和本省确定应当使用社会保障卡的政务服务、居民服务、社会治理等领域，有关部门不得再发放功能重复的民生服务卡、证或者电子二维码。
同句分段核对义务与禁止
-/
def check_d885dd701812_13 : Rule :=
  ⟨⟨"国家和本省确定", .duty, "使用社会保障卡的政务服务、居民服务、社会治理等领域"⟩, ⟨"有关部门", .ban, "再发放功能重复的民生服务卡、证或者电子二维码"⟩⟩
theorem rule_d885dd701812_13 (a b : Evidence) :
    review check_d885dd701812_13 a b =
      (interpret check_d885dd701812_13.first.mode .yes, interpret check_d885dd701812_13.second.mode .yes) ↔
      (a.applies check_d885dd701812_13.first = .yes ∧ a.occurrence check_d885dd701812_13.first = .yes) ∧
      (b.applies check_d885dd701812_13.second = .yes ∧ b.occurrence check_d885dd701812_13.second = .yes) :=
  review_iff check_d885dd701812_13 a b
example : tests check_d885dd701812_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第二十四条（节选）　劳动者对考核鉴定机构及其工作人员、考评人员在考核鉴定活动中的违法行为，有权向劳动保障行政部门检举、控告；对劳动保障行政部门及其工作人员在考核鉴定管理工作中的违法行为，有权向上级劳动保障行政部门或者同级人民政府监察机关检举、控告。
同句分段核对权利与权利
-/
def check_1ca409835cf5_24 : Rule :=
  ⟨⟨"劳动者对考核鉴定机构及其工作人员、考评人员在考核鉴定活动中的违法行为，", .right, "向劳动保障行政部门检举、控告"⟩, ⟨"对劳动保障行政部门及其工作人员在考核鉴定管理工作中的违法行为，", .right, "向上级劳动保障行政部门或者同级人民政府监察机关检举、控告"⟩⟩
theorem rule_1ca409835cf5_24 (a b : Evidence) :
    review check_1ca409835cf5_24 a b =
      (interpret check_1ca409835cf5_24.first.mode .yes, interpret check_1ca409835cf5_24.second.mode .yes) ↔
      (a.applies check_1ca409835cf5_24.first = .yes ∧ a.occurrence check_1ca409835cf5_24.first = .yes) ∧
      (b.applies check_1ca409835cf5_24.second = .yes ∧ b.occurrence check_1ca409835cf5_24.second = .yes) :=
  review_iff check_1ca409835cf5_24 a b
example : tests check_1ca409835cf5_24 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第十三条（节选）　无采矿许可证的采石取土企业开采的石料、粘土不得销售，任何单位或者个人不得收购其开采的石料、粘土。
同句分段核对禁止与禁止
-/
def check_def7f30fb3e0_13 : Rule :=
  ⟨⟨"无采矿许可证的采石取土企业开采的石料、粘土", .ban, "销售"⟩, ⟨"任何单位或者个人", .ban, "收购其开采的石料、粘土"⟩⟩
theorem rule_def7f30fb3e0_13 (a b : Evidence) :
    review check_def7f30fb3e0_13 a b =
      (interpret check_def7f30fb3e0_13.first.mode .yes, interpret check_def7f30fb3e0_13.second.mode .yes) ↔
      (a.applies check_def7f30fb3e0_13.first = .yes ∧ a.occurrence check_def7f30fb3e0_13.first = .yes) ∧
      (b.applies check_def7f30fb3e0_13.second = .yes ∧ b.occurrence check_def7f30fb3e0_13.second = .yes) :=
  review_iff check_def7f30fb3e0_13 a b
example : tests check_def7f30fb3e0_13 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
