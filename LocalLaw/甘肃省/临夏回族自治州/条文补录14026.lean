import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第三条（节选）　供热用热应当遵循政府主导、规划先行、合理布局、节能环保、保障安全的原则。
适用语境与履行义务
-/
def check_81004d15fdac_3 : Rule :=
  ⟨"供热用热", "供热用热", "", "遵循政府主导、规划先行、合理布局、节能环保、保障安全的原则", .duty⟩
theorem rule_81004d15fdac_3 (e : Evidence) :
    review check_81004d15fdac_3 e = outcome check_81004d15fdac_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_81004d15fdac_3.context = .yes ∧ e.party check_81004d15fdac_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81004d15fdac_3.action = .yes ∧ qualification check_81004d15fdac_3 e = .yes :=
  review_iff check_81004d15fdac_3 e
example : tests check_81004d15fdac_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第七条（节选）　自治州、县（市）人民政府应当优先发展集中供热。
限定方式与履行义务
-/
def check_81004d15fdac_7 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "优先", "发展集中供热", .duty⟩
theorem rule_81004d15fdac_7 (e : Evidence) :
    review check_81004d15fdac_7 e = outcome check_81004d15fdac_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_81004d15fdac_7.context = .yes ∧ e.party check_81004d15fdac_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81004d15fdac_7.action = .yes ∧ qualification check_81004d15fdac_7 e = .yes :=
  review_iff check_81004d15fdac_7 e
example : tests check_81004d15fdac_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第八条（节选）　在供热专项规划中，未确定为集中供热的区域，新建、改建、扩建热源、热网等供热设施应当符合国家建筑节能强制性标准和安全等要求。
适用语境与履行义务
-/
def check_81004d15fdac_8 : Rule :=
  ⟨"在供热专项规划中，未确定为集中供热的区域", "新建、改建、扩建热源、热网等供热设施", "", "符合国家建筑节能强制性标准和安全等要求", .duty⟩
theorem rule_81004d15fdac_8 (e : Evidence) :
    review check_81004d15fdac_8 e = outcome check_81004d15fdac_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_81004d15fdac_8.context = .yes ∧ e.party check_81004d15fdac_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81004d15fdac_8.action = .yes ∧ qualification check_81004d15fdac_8 e = .yes :=
  review_iff check_81004d15fdac_8 e
example : tests check_81004d15fdac_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第十三条（节选）　对违法养犬行为，任何单位和个人有权进行劝阻、举报和投诉。
适用语境与行使权利
-/
def check_3ff74e0b5e16_13 : Rule :=
  ⟨"对违法养犬行为", "任何单位和个人", "", "进行劝阻、举报和投诉", .right⟩
theorem rule_3ff74e0b5e16_13 (e : Evidence) :
    review check_3ff74e0b5e16_13 e = outcome check_3ff74e0b5e16_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff74e0b5e16_13.context = .yes ∧ e.party check_3ff74e0b5e16_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff74e0b5e16_13.action = .yes ∧ qualification check_3ff74e0b5e16_13 e = .yes :=
  review_iff check_3ff74e0b5e16_13 e
example : tests check_3ff74e0b5e16_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第二十五条（节选）　遗失或者损毁的，养犬人应当在十五日内到原发证部门补办。
适用语境与履行义务
-/
def check_3ff74e0b5e16_25 : Rule :=
  ⟨"遗失或者损毁的", "养犬人", "", "在十五日内到原发证部门补办", .duty⟩
theorem rule_3ff74e0b5e16_25 (e : Evidence) :
    review check_3ff74e0b5e16_25 e = outcome check_3ff74e0b5e16_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff74e0b5e16_25.context = .yes ∧ e.party check_3ff74e0b5e16_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff74e0b5e16_25.action = .yes ∧ qualification check_3ff74e0b5e16_25 e = .yes :=
  review_iff check_3ff74e0b5e16_25 e
example : tests check_3ff74e0b5e16_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第三十八条（节选）　举办犬只展览、表演等活动的，组织者应当在活动开始前七日内向活动所在地的县（市）城市管理行政执法部门备案。
适用语境与履行义务
-/
def check_3ff74e0b5e16_38 : Rule :=
  ⟨"举办犬只展览、表演等活动的", "组织者", "", "在活动开始前七日内向活动所在地的县（市）城市管理行政执法部门备案", .duty⟩
theorem rule_3ff74e0b5e16_38 (e : Evidence) :
    review check_3ff74e0b5e16_38 e = outcome check_3ff74e0b5e16_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff74e0b5e16_38.context = .yes ∧ e.party check_3ff74e0b5e16_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff74e0b5e16_38.action = .yes ∧ qualification check_3ff74e0b5e16_38 e = .yes :=
  review_iff check_3ff74e0b5e16_38 e
example : tests check_3ff74e0b5e16_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当配合古树名木行政主管部门对其辖区内的古树名木落实具体保护管理责任。
适用语境与履行义务
-/
def check_c4951651c347_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "", "配合古树名木行政主管部门对其辖区内的古树名木落实具体保护管理责任", .duty⟩
theorem rule_c4951651c347_8 (e : Evidence) :
    review check_c4951651c347_8 e = outcome check_c4951651c347_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4951651c347_8.context = .yes ∧ e.party check_c4951651c347_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4951651c347_8.action = .yes ∧ qualification check_c4951651c347_8 e = .yes :=
  review_iff check_c4951651c347_8 e
example : tests check_c4951651c347_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第九条（节选）　对损伤、毁坏古树名木及其附属设施的行为，有权劝阻和举报。
适用语境与行使权利
-/
def check_c4951651c347_9 : Rule :=
  ⟨"对损伤、毁坏古树名木及其附属设施的行为", "对损伤、毁坏古树名木及其附属设施的行为", "", "劝阻和举报", .right⟩
theorem rule_c4951651c347_9 (e : Evidence) :
    review check_c4951651c347_9 e = outcome check_c4951651c347_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4951651c347_9.context = .yes ∧ e.party check_c4951651c347_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4951651c347_9.action = .yes ∧ qualification check_c4951651c347_9 e = .yes :=
  review_iff check_c4951651c347_9 e
example : tests check_c4951651c347_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十一条（节选）　捐资人、认养人可以在古树名木保护管理标牌中享有署名权。
适用语境与选择办理
-/
def check_c4951651c347_11 : Rule :=
  ⟨"捐资人、认养人", "捐资人、认养人", "", "在古树名木保护管理标牌中享有署名权", .choice⟩
theorem rule_c4951651c347_11 (e : Evidence) :
    review check_c4951651c347_11 e = outcome check_c4951651c347_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4951651c347_11.context = .yes ∧ e.party check_c4951651c347_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4951651c347_11.action = .yes ∧ qualification check_c4951651c347_11 e = .yes :=
  review_iff check_c4951651c347_11 e
example : tests check_c4951651c347_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十二条（节选）　对在古树名木保护管理工作中做出显著成绩的组织或者个人，自治州、县（市）人民政府应当给予表彰奖励。
适用语境与履行义务
-/
def check_c4951651c347_12 : Rule :=
  ⟨"对在古树名木保护管理工作中做出显著成绩的组织或者个人", "自治州、县（市）人民政府", "", "给予表彰奖励", .duty⟩
theorem rule_c4951651c347_12 (e : Evidence) :
    review check_c4951651c347_12 e = outcome check_c4951651c347_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4951651c347_12.context = .yes ∧ e.party check_c4951651c347_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4951651c347_12.action = .yes ∧ qualification check_c4951651c347_12 e = .yes :=
  review_iff check_c4951651c347_12 e
example : tests check_c4951651c347_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十八条（节选）　编制城乡建设详细规划时，应当保护古树名木周围的生长环境和风貌。
适用语境与履行义务
-/
def check_c4951651c347_18 : Rule :=
  ⟨"编制城乡建设详细规划时", "编制城乡建设详细规划时", "", "保护古树名木周围的生长环境和风貌", .duty⟩
theorem rule_c4951651c347_18 (e : Evidence) :
    review check_c4951651c347_18 e = outcome check_c4951651c347_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4951651c347_18.context = .yes ∧ e.party check_c4951651c347_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4951651c347_18.action = .yes ∧ qualification check_c4951651c347_18 e = .yes :=
  review_iff check_c4951651c347_18 e
example : tests check_c4951651c347_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十九条（节选）　工程项目建设可能影响古树名木及其生长环境的，工程建设单位应当在开工前征求县（市）古树名木行政主管部门意见，提出避让方案，签订临时管护责任书，落实保护措施。
适用语境与履行义务
-/
def check_c4951651c347_19 : Rule :=
  ⟨"工程项目建设可能影响古树名木及其生长环境的", "工程建设单位", "", "在开工前征求县（市）古树名木行政主管部门意见，提出避让方案，签订临时管护责任书，落实保护措施", .duty⟩
theorem rule_c4951651c347_19 (e : Evidence) :
    review check_c4951651c347_19 e = outcome check_c4951651c347_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4951651c347_19.context = .yes ∧ e.party check_c4951651c347_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4951651c347_19.action = .yes ∧ qualification check_c4951651c347_19 e = .yes :=
  review_iff check_c4951651c347_19 e
example : tests check_c4951651c347_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二十七条（节选）　养护责任单位、责任人应当按照有关养护技术标准，履行日常巡查、管理、养护责任。
适用语境与履行义务
-/
def check_c4951651c347_27 : Rule :=
  ⟨"养护责任单位、责任人", "养护责任单位、责任人", "", "按照有关养护技术标准，履行日常巡查、管理、养护责任", .duty⟩
theorem rule_c4951651c347_27 (e : Evidence) :
    review check_c4951651c347_27 e = outcome check_c4951651c347_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4951651c347_27.context = .yes ∧ e.party check_c4951651c347_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4951651c347_27.action = .yes ∧ qualification check_c4951651c347_27 e = .yes :=
  review_iff check_c4951651c347_27 e
example : tests check_c4951651c347_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第八条（节选）　自治州、县（市）人民政府及其相关部门、乡（镇）人民政府、街道办事处应当加强机动车停车管理相关法律法规的宣传教育，提高停车管理水平和规范机动车驾驶人停车行为。
适用语境与履行义务
-/
def check_2801b7164ddf_8 : Rule :=
  ⟨"自治州、县（市）人民政府及其相关部门、乡（镇）人民政府、街道办事处", "自治州、县（市）人民政府及其相关部门、乡（镇）人民政府、街道办事处", "", "加强机动车停车管理相关法律法规的宣传教育，提高停车管理水平和规范机动车驾驶人停车行为", .duty⟩
theorem rule_2801b7164ddf_8 (e : Evidence) :
    review check_2801b7164ddf_8 e = outcome check_2801b7164ddf_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_8.context = .yes ∧ e.party check_2801b7164ddf_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_8.action = .yes ∧ qualification check_2801b7164ddf_8 e = .yes :=
  review_iff check_2801b7164ddf_8 e
example : tests check_2801b7164ddf_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第九条（节选）　编制机动车停车设施专项规划，应当依据国土空间总体规划、城市综合交通体系规划，结合城乡建设发展和道路交通安全管理的需要，统筹地上地下资源，明确控制目标、区域布局、中长期建设计划和建设时序，将停车设施与城市交通枢纽相衔接。
适用语境与履行义务
-/
def check_2801b7164ddf_9 : Rule :=
  ⟨"编制机动车停车设施专项规划", "编制机动车停车设施专项规划", "", "依据国土空间总体规划、城市综合交通体系规划，结合城乡建设发展和道路交通安全管理的需要，统筹地上地下资源，明确控制目标、区域布局、中长期建设计划和建设时序，将停车设施与城市交通枢纽相衔接", .duty⟩
theorem rule_2801b7164ddf_9 (e : Evidence) :
    review check_2801b7164ddf_9 e = outcome check_2801b7164ddf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_9.context = .yes ∧ e.party check_2801b7164ddf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_9.action = .yes ∧ qualification check_2801b7164ddf_9 e = .yes :=
  review_iff check_2801b7164ddf_9 e
example : tests check_2801b7164ddf_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十二条（节选）　自治州、县（市）人民政府应当加大公共停车场（库）建设投入，安排专项资金用于公共停车场（库）建设。
适用语境与履行义务
-/
def check_2801b7164ddf_12 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加大公共停车场（库）建设投入，安排专项资金用于公共停车场（库）建设", .duty⟩
theorem rule_2801b7164ddf_12 (e : Evidence) :
    review check_2801b7164ddf_12 e = outcome check_2801b7164ddf_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_12.context = .yes ∧ e.party check_2801b7164ddf_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_12.action = .yes ∧ qualification check_2801b7164ddf_12 e = .yes :=
  review_iff check_2801b7164ddf_12 e
example : tests check_2801b7164ddf_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十三条（节选）　自治州、县（市）人民政府自然资源主管部门应当按照有关标准规范，根据用地性质和机动车停放需求，合理确定停车设施配建标准。
适用语境与履行义务
-/
def check_2801b7164ddf_13 : Rule :=
  ⟨"自治州、县（市）人民政府自然资源主管部门", "自治州、县（市）人民政府自然资源主管部门", "", "按照有关标准规范，根据用地性质和机动车停放需求，合理确定停车设施配建标准", .duty⟩
theorem rule_2801b7164ddf_13 (e : Evidence) :
    review check_2801b7164ddf_13 e = outcome check_2801b7164ddf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_13.context = .yes ∧ e.party check_2801b7164ddf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_13.action = .yes ∧ qualification check_2801b7164ddf_13 e = .yes :=
  review_iff check_2801b7164ddf_13 e
example : tests check_2801b7164ddf_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十条（节选）　机械式立体停车设施应当符合相关安全监管规定。
适用语境与履行义务
-/
def check_2801b7164ddf_20 : Rule :=
  ⟨"机械式立体停车设施", "机械式立体停车设施", "", "符合相关安全监管规定", .duty⟩
theorem rule_2801b7164ddf_20 (e : Evidence) :
    review check_2801b7164ddf_20 e = outcome check_2801b7164ddf_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_20.context = .yes ∧ e.party check_2801b7164ddf_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_20.action = .yes ∧ qualification check_2801b7164ddf_20 e = .yes :=
  review_iff check_2801b7164ddf_20 e
example : tests check_2801b7164ddf_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十一条（节选）　自治州、县（市）人民政府住房和城乡建设主管部门应当会同相关部门采用信息技术建设停车综合管理服务系统，实时公布停车设施分布位置、泊位数量、使用状况和收费标准等信息。
适用语境与履行义务
-/
def check_2801b7164ddf_21 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设主管部门", "自治州、县（市）人民政府住房和城乡建设主管部门", "", "会同相关部门采用信息技术建设停车综合管理服务系统，实时公布停车设施分布位置、泊位数量、使用状况和收费标准等信息", .duty⟩
theorem rule_2801b7164ddf_21 (e : Evidence) :
    review check_2801b7164ddf_21 e = outcome check_2801b7164ddf_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_21.context = .yes ∧ e.party check_2801b7164ddf_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_21.action = .yes ∧ qualification check_2801b7164ddf_21 e = .yes :=
  review_iff check_2801b7164ddf_21 e
example : tests check_2801b7164ddf_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十六条（节选）　已投入使用的停车设施，任何单位和个人不得擅自停止使用或者改作他用。
适用语境与禁止行为
-/
def check_2801b7164ddf_26 : Rule :=
  ⟨"已投入使用的停车设施", "任何单位和个人", "", "擅自停止使用或者改作他用", .ban⟩
theorem rule_2801b7164ddf_26 (e : Evidence) :
    review check_2801b7164ddf_26 e = outcome check_2801b7164ddf_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_26.context = .yes ∧ e.party check_2801b7164ddf_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_26.action = .yes ∧ qualification check_2801b7164ddf_26 e = .yes :=
  review_iff check_2801b7164ddf_26 e
example : tests check_2801b7164ddf_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十一条（节选）　目录应当记载资源名称、类型、地理位置、保护责任人、保护级别、文化内涵和价值等内容。
适用语境与履行义务
-/
def check_0ad06c494d1c_11 : Rule :=
  ⟨"目录", "目录", "", "记载资源名称、类型、地理位置、保护责任人、保护级别、文化内涵和价值等内容", .duty⟩
theorem rule_0ad06c494d1c_11 (e : Evidence) :
    review check_0ad06c494d1c_11 e = outcome check_0ad06c494d1c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_11.context = .yes ∧ e.party check_0ad06c494d1c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_11.action = .yes ∧ qualification check_0ad06c494d1c_11 e = .yes :=
  review_iff check_0ad06c494d1c_11 e
example : tests check_0ad06c494d1c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十三条（节选）　基本建设项目和旅游发展活动应当严格遵守文物保护法律法规，坚持文物保护优先原则，全面落实文物保护与安全管理要求，防止建设性破坏和过度商业化。
适用语境与履行义务
-/
def check_0ad06c494d1c_13 : Rule :=
  ⟨"基本建设项目和旅游发展活动", "基本建设项目和旅游发展活动", "", "严格遵守文物保护法律法规，坚持文物保护优先原则，全面落实文物保护与安全管理要求，防止建设性破坏和过度商业化", .duty⟩
theorem rule_0ad06c494d1c_13 (e : Evidence) :
    review check_0ad06c494d1c_13 e = outcome check_0ad06c494d1c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_13.context = .yes ∧ e.party check_0ad06c494d1c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_13.action = .yes ∧ qualification check_0ad06c494d1c_13 e = .yes :=
  review_iff check_0ad06c494d1c_13 e
example : tests check_0ad06c494d1c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十七条（节选）　自治州、县（市）人民政府及其有关部门应当建立健全红色文化资源分级分类保护制度，系统挖掘、整理红色文化物质资源和精神资源，建设革命传统教育、爱国主义教育基地。
适用语境与履行义务
-/
def check_0ad06c494d1c_17 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "建立健全红色文化资源分级分类保护制度，系统挖掘、整理红色文化物质资源和精神资源，建设革命传统教育、爱国主义教育基地", .duty⟩
theorem rule_0ad06c494d1c_17 (e : Evidence) :
    review check_0ad06c494d1c_17 e = outcome check_0ad06c494d1c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_17.context = .yes ∧ e.party check_0ad06c494d1c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_17.action = .yes ∧ qualification check_0ad06c494d1c_17 e = .yes :=
  review_iff check_0ad06c494d1c_17 e
example : tests check_0ad06c494d1c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十八条（节选）　自治州、县（市）人民政府及其有关部门应当加强对工业历史、工业技艺、知名工业品牌的挖掘、研究和阐释，提炼工匠精神、创新精神，弘扬工业文化。
适用语境与履行义务
-/
def check_0ad06c494d1c_18 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "加强对工业历史、工业技艺、知名工业品牌的挖掘、研究和阐释，提炼工匠精神、创新精神，弘扬工业文化", .duty⟩
theorem rule_0ad06c494d1c_18 (e : Evidence) :
    review check_0ad06c494d1c_18 e = outcome check_0ad06c494d1c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_18.context = .yes ∧ e.party check_0ad06c494d1c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_18.action = .yes ∧ qualification check_0ad06c494d1c_18 e = .yes :=
  review_iff check_0ad06c494d1c_18 e
example : tests check_0ad06c494d1c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十二条（节选）　自治州、县（市）人民政府应当按照真实性、整体性和传承性保护的要求，结合黄河文化的历史脉络与地域特征，推进黄河文化资源的创造性转化与创新性发展，赋能城市发展、促进乡村振兴、丰富人民精神文化生活。
适用语境与履行义务
-/
def check_0ad06c494d1c_22 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "按照真实性、整体性和传承性保护的要求，结合黄河文化的历史脉络与地域特征，推进黄河文化资源的创造性转化与创新性发展，赋能城市发展、促进乡村振兴、丰富人民精神文化生活", .duty⟩
theorem rule_0ad06c494d1c_22 (e : Evidence) :
    review check_0ad06c494d1c_22 e = outcome check_0ad06c494d1c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_22.context = .yes ∧ e.party check_0ad06c494d1c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_22.action = .yes ∧ qualification check_0ad06c494d1c_22 e = .yes :=
  review_iff check_0ad06c494d1c_22 e
example : tests check_0ad06c494d1c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十五条（节选）　自治州、县（市）人民政府文化和旅游主管部门可以会同有关单位、机构开展黄河题材文艺作品和学术研究成果交流，将优秀作品和研究成果列入保护目录。
适用语境与选择办理
-/
def check_0ad06c494d1c_25 : Rule :=
  ⟨"自治州、县（市）人民政府文化和旅游主管部门", "自治州、县（市）人民政府文化和旅游主管部门", "", "会同有关单位、机构开展黄河题材文艺作品和学术研究成果交流，将优秀作品和研究成果列入保护目录", .choice⟩
theorem rule_0ad06c494d1c_25 (e : Evidence) :
    review check_0ad06c494d1c_25 e = outcome check_0ad06c494d1c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_25.context = .yes ∧ e.party check_0ad06c494d1c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_25.action = .yes ∧ qualification check_0ad06c494d1c_25 e = .yes :=
  review_iff check_0ad06c494d1c_25 e
example : tests check_0ad06c494d1c_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十七条（节选）　自治州、县（市）人民政府及其有关部门应当通过新建、改造、提升等方式，建设具有黄河文化特色的文物建筑美育空间和休闲街区、旅游景区、村镇、文化展示中心等，促进文化旅游场景创新、深度融合和消费升级，推动黄河文化空间载体建设，打造彰显黄河文化、展示黄河文明的重要窗口。
适用语境与履行义务
-/
def check_0ad06c494d1c_27 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "通过新建、改造、提升等方式，建设具有黄河文化特色的文物建筑美育空间和休闲街区、旅游景区、村镇、文化展示中心等，促进文化旅游场景创新、深度融合和消费升级，推动黄河文化空间载体建设，打造彰显黄河文化、展示黄河文明的重要窗口", .duty⟩
theorem rule_0ad06c494d1c_27 (e : Evidence) :
    review check_0ad06c494d1c_27 e = outcome check_0ad06c494d1c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_27.context = .yes ∧ e.party check_0ad06c494d1c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_27.action = .yes ∧ qualification check_0ad06c494d1c_27 e = .yes :=
  review_iff check_0ad06c494d1c_27 e
example : tests check_0ad06c494d1c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十条（节选）　自治州、县（市）人民政府及其有关部门应当将黄河文化保护传承弘扬与乡村振兴战略相结合，挖掘和整合农耕文化资源，支持临夏民居、特色村镇、美丽乡村建设，推动开展以农事体验、节气节庆、田园观光等为主题的乡村文化旅游活动，培育、打造具有农耕特色的黄河文化富民产业。
适用语境与履行义务
-/
def check_0ad06c494d1c_30 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "将黄河文化保护传承弘扬与乡村振兴战略相结合，挖掘和整合农耕文化资源，支持临夏民居、特色村镇、美丽乡村建设，推动开展以农事体验、节气节庆、田园观光等为主题的乡村文化旅游活动，培育、打造具有农耕特色的黄河文化富民产业", .duty⟩
theorem rule_0ad06c494d1c_30 (e : Evidence) :
    review check_0ad06c494d1c_30 e = outcome check_0ad06c494d1c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_30.context = .yes ∧ e.party check_0ad06c494d1c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_30.action = .yes ∧ qualification check_0ad06c494d1c_30 e = .yes :=
  review_iff check_0ad06c494d1c_30 e
example : tests check_0ad06c494d1c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十二条（节选）　自治州、县（市）人民政府应当组织开展历史文化遗产数字复原，加强黄河文化数字化、信息化、智能化保护，发展数字文创、智慧旅游、沉浸式体验等新型业态，推动文化装备制造、传播服务等全链条数字化转型，提升公共文化服务数字化水平，促进黄河文化数字化发展。
适用语境与履行义务
-/
def check_0ad06c494d1c_32 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "组织开展历史文化遗产数字复原，加强黄河文化数字化、信息化、智能化保护，发展数字文创、智慧旅游、沉浸式体验等新型业态，推动文化装备制造、传播服务等全链条数字化转型，提升公共文化服务数字化水平，促进黄河文化数字化发展", .duty⟩
theorem rule_0ad06c494d1c_32 (e : Evidence) :
    review check_0ad06c494d1c_32 e = outcome check_0ad06c494d1c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_32.context = .yes ∧ e.party check_0ad06c494d1c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_32.action = .yes ∧ qualification check_0ad06c494d1c_32 e = .yes :=
  review_iff check_0ad06c494d1c_32 e
example : tests check_0ad06c494d1c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十三条（节选）　自治州人民代表大会常务委员会应当加强与三市（州）人民代表大会常务委员会的区域合作，充分发挥协商合作机制作用，联动开展立法、执法检查、视察、专题调研等活动，加强对黄河文化保护传承弘扬情况以及相关法律法规实施情况的监督。
适用语境与履行义务
-/
def check_0ad06c494d1c_43 : Rule :=
  ⟨"自治州人民代表大会常务委员会", "自治州人民代表大会常务委员会", "", "加强与三市（州）人民代表大会常务委员会的区域合作，充分发挥协商合作机制作用，联动开展立法、执法检查、视察、专题调研等活动，加强对黄河文化保护传承弘扬情况以及相关法律法规实施情况的监督", .duty⟩
theorem rule_0ad06c494d1c_43 (e : Evidence) :
    review check_0ad06c494d1c_43 e = outcome check_0ad06c494d1c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_43.context = .yes ∧ e.party check_0ad06c494d1c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_43.action = .yes ∧ qualification check_0ad06c494d1c_43 e = .yes :=
  review_iff check_0ad06c494d1c_43 e
example : tests check_0ad06c494d1c_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十六条（节选）　经规划确定的黄河文化保护建设用地，未经法定程序，不得改变用途。
适用语境与禁止行为
-/
def check_0ad06c494d1c_46 : Rule :=
  ⟨"经规划确定的黄河文化保护建设用地，未经法定程序", "经规划确定的黄河文化保护建设用地，未经法定程序", "", "改变用途", .ban⟩
theorem rule_0ad06c494d1c_46 (e : Evidence) :
    review check_0ad06c494d1c_46 e = outcome check_0ad06c494d1c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_46.context = .yes ∧ e.party check_0ad06c494d1c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_46.action = .yes ∧ qualification check_0ad06c494d1c_46 e = .yes :=
  review_iff check_0ad06c494d1c_46 e
example : tests check_0ad06c494d1c_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第五十一条（节选）　任何单位和个人有权对损毁、侵占、破坏、污损黄河文化资源的行为进行劝阻、投诉、举报。
适用语境与行使权利
-/
def check_0ad06c494d1c_51 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对损毁、侵占、破坏、污损黄河文化资源的行为进行劝阻、投诉、举报", .right⟩
theorem rule_0ad06c494d1c_51 (e : Evidence) :
    review check_0ad06c494d1c_51 e = outcome check_0ad06c494d1c_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_51.context = .yes ∧ e.party check_0ad06c494d1c_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_51.action = .yes ∧ qualification check_0ad06c494d1c_51 e = .yes :=
  review_iff check_0ad06c494d1c_51 e
example : tests check_0ad06c494d1c_51 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
