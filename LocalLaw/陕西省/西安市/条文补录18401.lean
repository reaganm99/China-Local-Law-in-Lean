import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十三条（节选）　城建档案馆馆库建筑应当符合国家建设标准，
首项明确行为的履行义务
-/
def check_9c186aef0df5_33 : Rule :=
  ⟨"城建档案馆馆库建筑", "本分句依上下文确定的适用主体", "", "符合国家建设标准", .duty⟩
theorem rule_9c186aef0df5_33 (e : Evidence) :
    review check_9c186aef0df5_33 e = outcome check_9c186aef0df5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c186aef0df5_33.context = .yes ∧ e.party check_9c186aef0df5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c186aef0df5_33.action = .yes ∧ qualification check_9c186aef0df5_33 e = .yes :=
  review_iff check_9c186aef0df5_33 e
example : tests check_9c186aef0df5_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第十一条（节选）　综合管廊专项规划应当符合国土空间规划要求，
首项明确行为的履行义务
-/
def check_917b78c19c03_11 : Rule :=
  ⟨"本条适用范围与共同条件", "综合管廊专项规划", "", "符合国土空间规划要求", .duty⟩
theorem rule_917b78c19c03_11 (e : Evidence) :
    review check_917b78c19c03_11 e = outcome check_917b78c19c03_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_917b78c19c03_11.context = .yes ∧ e.party check_917b78c19c03_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_917b78c19c03_11.action = .yes ∧ qualification check_917b78c19c03_11 e = .yes :=
  review_iff check_917b78c19c03_11 e
example : tests check_917b78c19c03_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十三条（节选）　业主、国有或者集体所有房屋的经营管理单位，可以与房屋代管人、使用人约定房屋使用安全责任，
首项明确行为的选择办理
-/
def check_6308d9e71cf0_13 : Rule :=
  ⟨"业主、国有或者集体所有房屋的经营管理单位，", "本分句依上下文确定的适用主体", "", "与房屋代管人、使用人约定房屋使用安全责任", .choice⟩
theorem rule_6308d9e71cf0_13 (e : Evidence) :
    review check_6308d9e71cf0_13 e = outcome check_6308d9e71cf0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6308d9e71cf0_13.context = .yes ∧ e.party check_6308d9e71cf0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6308d9e71cf0_13.action = .yes ∧ qualification check_6308d9e71cf0_13 e = .yes :=
  review_iff check_6308d9e71cf0_13 e
example : tests check_6308d9e71cf0_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第三十八条（节选）　城市管理部门应当建立和完善城市绿化信息管理系统，
首项明确行为的履行义务
-/
def check_b6800c02fabb_38 : Rule :=
  ⟨"本条适用范围与共同条件", "城市管理部门", "", "建立和完善城市绿化信息管理系统", .duty⟩
theorem rule_b6800c02fabb_38 (e : Evidence) :
    review check_b6800c02fabb_38 e = outcome check_b6800c02fabb_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6800c02fabb_38.context = .yes ∧ e.party check_b6800c02fabb_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6800c02fabb_38.action = .yes ∧ qualification check_b6800c02fabb_38 e = .yes :=
  review_iff check_b6800c02fabb_38 e
example : tests check_b6800c02fabb_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二十三条（节选）　从事机动车排放检验的机构应当依法取得资质，
首项明确行为的履行义务
-/
def check_ae33cec9d551_23 : Rule :=
  ⟨"本条适用范围与共同条件", "从事机动车排放检验的机构", "依法", "取得资质", .duty⟩
theorem rule_ae33cec9d551_23 (e : Evidence) :
    review check_ae33cec9d551_23 e = outcome check_ae33cec9d551_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae33cec9d551_23.context = .yes ∧ e.party check_ae33cec9d551_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae33cec9d551_23.action = .yes ∧ qualification check_ae33cec9d551_23 e = .yes :=
  review_iff check_ae33cec9d551_23 e
example : tests check_ae33cec9d551_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第三十六条（节选）　燃气、住建、市场监管、公安、应急、消防救援、气象等部门应当对燃气的工程建设、工程质量、经营使用、设施保护、消防安全等情况进行安全监督检查，
首项明确行为的履行义务
-/
def check_4e370f67cd8c_36 : Rule :=
  ⟨"本条适用范围与共同条件", "燃气、住建、市场监管、公安、应急、消防救援、气象等部门", "", "对燃气的工程建设、工程质量、经营使用、设施保护、消防安全等情况进行安全监督检查", .duty⟩
theorem rule_4e370f67cd8c_36 (e : Evidence) :
    review check_4e370f67cd8c_36 e = outcome check_4e370f67cd8c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e370f67cd8c_36.context = .yes ∧ e.party check_4e370f67cd8c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e370f67cd8c_36.action = .yes ∧ qualification check_4e370f67cd8c_36 e = .yes :=
  review_iff check_4e370f67cd8c_36 e
example : tests check_4e370f67cd8c_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第十五条（节选）　特种行业的法定代表人、负责人和因承包、受聘等实际负责特种行业经营的人应当依法履行特种行业治安管理义务，
首项明确行为的履行义务
-/
def check_89ac5b2ca3da_15 : Rule :=
  ⟨"特种行业的法定代表人、负责人和因承包、受聘等实际负责特种行业经营的人", "本分句依上下文确定的适用主体", "依法", "履行特种行业治安管理义务", .duty⟩
theorem rule_89ac5b2ca3da_15 (e : Evidence) :
    review check_89ac5b2ca3da_15 e = outcome check_89ac5b2ca3da_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_89ac5b2ca3da_15.context = .yes ∧ e.party check_89ac5b2ca3da_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89ac5b2ca3da_15.action = .yes ∧ qualification check_89ac5b2ca3da_15 e = .yes :=
  review_iff check_89ac5b2ca3da_15 e
example : tests check_89ac5b2ca3da_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第二十四条（节选）　机动车维修业经营者，应当登记维修车辆的品牌、车型、颜色、牌照号码、发动机号码、车架号码、车主名称、送修人身份证件等信息，
首项明确行为的履行义务
-/
def check_89ac5b2ca3da_24 : Rule :=
  ⟨"机动车维修业经营者，", "本分句依上下文确定的适用主体", "", "登记维修车辆的品牌、车型、颜色、牌照号码、发动机号码、车架号码、车主名称、送修人身份证件等信息", .duty⟩
theorem rule_89ac5b2ca3da_24 (e : Evidence) :
    review check_89ac5b2ca3da_24 e = outcome check_89ac5b2ca3da_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_89ac5b2ca3da_24.context = .yes ∧ e.party check_89ac5b2ca3da_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89ac5b2ca3da_24.action = .yes ∧ qualification check_89ac5b2ca3da_24 e = .yes :=
  review_iff check_89ac5b2ca3da_24 e
example : tests check_89ac5b2ca3da_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二十五条（节选）　在道路两侧开辟通道、设置车辆出入口或者台阶门坡的，许可机关应当征求公安机关交通管理部门的意见，
首项明确行为的履行义务
-/
def check_7a974c3dd5b4_25 : Rule :=
  ⟨"在道路两侧开辟通道、设置车辆出入口或者台阶门坡的", "许可机关", "", "征求公安机关交通管理部门的意见", .duty⟩
theorem rule_7a974c3dd5b4_25 (e : Evidence) :
    review check_7a974c3dd5b4_25 e = outcome check_7a974c3dd5b4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a974c3dd5b4_25.context = .yes ∧ e.party check_7a974c3dd5b4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a974c3dd5b4_25.action = .yes ∧ qualification check_7a974c3dd5b4_25 e = .yes :=
  review_iff check_7a974c3dd5b4_25 e
example : tests check_7a974c3dd5b4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
