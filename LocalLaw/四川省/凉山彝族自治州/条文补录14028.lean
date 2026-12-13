import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，以市场主体需求为导向，践行“有事必应，无事不扰”的服务理念，转变政府职能，创新体制机制，强化法治保障，降低制度性交易成本，充分发挥市场在资源配置中的决定性作用，为各类市场主体投资兴业营造稳定、公平、透明、可预期的良好环境。
适用语境与履行义务
-/
def check_d25c599932f0_3 : Rule :=
  ⟨"优化营商环境", "优化营商环境", "", "坚持市场化、法治化、国际化原则，以市场主体需求为导向，践行“有事必应，无事不扰”的服务理念，转变政府职能，创新体制机制，强化法治保障，降低制度性交易成本，充分发挥市场在资源配置中的决定性作用，为各类市场主体投资兴业营造稳定、公平、透明、可预期的良好环境", .duty⟩
theorem rule_d25c599932f0_3 (e : Evidence) :
    review check_d25c599932f0_3 e = outcome check_d25c599932f0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25c599932f0_3.context = .yes ∧ e.party check_d25c599932f0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25c599932f0_3.action = .yes ∧ qualification check_d25c599932f0_3 e = .yes :=
  review_iff check_d25c599932f0_3 e
example : tests check_d25c599932f0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第六条（节选）　自治州、县（市）人民政府应当严格执行全国统一的市场准入负面清单制度。
限定方式与履行义务
-/
def check_d25c599932f0_6 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "严格", "执行全国统一的市场准入负面清单制度", .duty⟩
theorem rule_d25c599932f0_6 (e : Evidence) :
    review check_d25c599932f0_6 e = outcome check_d25c599932f0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25c599932f0_6.context = .yes ∧ e.party check_d25c599932f0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25c599932f0_6.action = .yes ∧ qualification check_d25c599932f0_6 e = .yes :=
  review_iff check_d25c599932f0_6 e
example : tests check_d25c599932f0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十三条（节选）　自治州、县（市）人民政府及其有关部门应当建立健全涉企支持政策直达快享、免申即享机制，推行政策兑现事项集成服务模式。
适用语境与履行义务
-/
def check_d25c599932f0_13 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "建立健全涉企支持政策直达快享、免申即享机制，推行政策兑现事项集成服务模式", .duty⟩
theorem rule_d25c599932f0_13 (e : Evidence) :
    review check_d25c599932f0_13 e = outcome check_d25c599932f0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25c599932f0_13.context = .yes ∧ e.party check_d25c599932f0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25c599932f0_13.action = .yes ∧ qualification check_d25c599932f0_13 e = .yes :=
  review_iff check_d25c599932f0_13 e
example : tests check_d25c599932f0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十五条（节选）　自治州、县（市）人民政府及其有关部门应当建立对拖欠企业账款行为的约束惩戒机制。
适用语境与履行义务
-/
def check_d25c599932f0_15 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "建立对拖欠企业账款行为的约束惩戒机制", .duty⟩
theorem rule_d25c599932f0_15 (e : Evidence) :
    review check_d25c599932f0_15 e = outcome check_d25c599932f0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25c599932f0_15.context = .yes ∧ e.party check_d25c599932f0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25c599932f0_15.action = .yes ∧ qualification check_d25c599932f0_15 e = .yes :=
  review_iff check_d25c599932f0_15 e
example : tests check_d25c599932f0_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二十六条（节选）　自治州、县（市）人民政府及其有关部门应当整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，全面提升公共法律服务能力和水平，为优化营商环境提供全方位法律服务。
适用语境与履行义务
-/
def check_d25c599932f0_26 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，全面提升公共法律服务能力和水平，为优化营商环境提供全方位法律服务", .duty⟩
theorem rule_d25c599932f0_26 (e : Evidence) :
    review check_d25c599932f0_26 e = outcome check_d25c599932f0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25c599932f0_26.context = .yes ∧ e.party check_d25c599932f0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25c599932f0_26.action = .yes ∧ qualification check_d25c599932f0_26 e = .yes :=
  review_iff check_d25c599932f0_26 e
example : tests check_d25c599932f0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二条（节选）　乡人民政府所在地建成区可以参照执行。
适用语境与选择办理
-/
def check_5fbb5c80a713_2 : Rule :=
  ⟨"乡人民政府所在地建成区", "乡人民政府所在地建成区", "", "参照执行", .choice⟩
theorem rule_5fbb5c80a713_2 (e : Evidence) :
    review check_5fbb5c80a713_2 e = outcome check_5fbb5c80a713_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_2.context = .yes ∧ e.party check_5fbb5c80a713_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_2.action = .yes ∧ qualification check_5fbb5c80a713_2 e = .yes :=
  review_iff check_5fbb5c80a713_2 e
example : tests check_5fbb5c80a713_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第六条（节选）　自治州、县（市）人民政府及其住房城乡建设或者其他城市市容和环境卫生主管部门和街道办事处、镇人民政府应当加强城市市容和环境卫生法治宣传教育。
适用语境与履行义务
-/
def check_5fbb5c80a713_6 : Rule :=
  ⟨"自治州、县（市）人民政府及其住房城乡建设或者其他城市市容和环境卫生主管部门和街道办事处、镇人民政府", "自治州、县（市）人民政府及其住房城乡建设或者其他城市市容和环境卫生主管部门和街道办事处、镇人民政府", "", "加强城市市容和环境卫生法治宣传教育", .duty⟩
theorem rule_5fbb5c80a713_6 (e : Evidence) :
    review check_5fbb5c80a713_6 e = outcome check_5fbb5c80a713_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_6.context = .yes ∧ e.party check_5fbb5c80a713_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_6.action = .yes ∧ qualification check_5fbb5c80a713_6 e = .yes :=
  review_iff check_5fbb5c80a713_6 e
example : tests check_5fbb5c80a713_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第七条（节选）　自治州、县（市）人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展规划以及国土空间规划，将保障城市市容和环境卫生事业所需的经费列入本级预算，加大城市市容和环境卫生设施建设投入，提高城市市容和环境卫生公共服务能力，使城市市容和环境卫生事业与经济社会发展相适应。
适用语境与履行义务
-/
def check_5fbb5c80a713_7 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将城市市容和环境卫生事业纳入国民经济和社会发展规划以及国土空间规划，将保障城市市容和环境卫生事业所需的经费列入本级预算，加大城市市容和环境卫生设施建设投入，提高城市市容和环境卫生公共服务能力，使城市市容和环境卫生事业与经济社会发展相适应", .duty⟩
theorem rule_5fbb5c80a713_7 (e : Evidence) :
    review check_5fbb5c80a713_7 e = outcome check_5fbb5c80a713_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_7.context = .yes ∧ e.party check_5fbb5c80a713_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_7.action = .yes ∧ qualification check_5fbb5c80a713_7 e = .yes :=
  review_iff check_5fbb5c80a713_7 e
example : tests check_5fbb5c80a713_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第十六条（节选）　城市临街建（构）筑物的屋顶、阳台、平台、外走廊、采光（通风）通道及窗外等公共、专有区域不得堆放、吊挂影响市容市貌的物品。
适用语境与禁止行为
-/
def check_5fbb5c80a713_16 : Rule :=
  ⟨"城市临街建（构）筑物的屋顶、阳台、平台、外走廊、采光（通风）通道及窗外等公共、专有区域", "城市临街建（构）筑物的屋顶、阳台、平台、外走廊、采光（通风）通道及窗外等公共、专有区域", "", "堆放、吊挂影响市容市貌的物品", .ban⟩
theorem rule_5fbb5c80a713_16 (e : Evidence) :
    review check_5fbb5c80a713_16 e = outcome check_5fbb5c80a713_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_16.context = .yes ∧ e.party check_5fbb5c80a713_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_16.action = .yes ∧ qualification check_5fbb5c80a713_16 e = .yes :=
  review_iff check_5fbb5c80a713_16 e
example : tests check_5fbb5c80a713_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十七条（节选）　机动车停车场（点）、非机动车停放点（亭、棚）应当科学规划、合理布局、规范设置。
适用语境与履行义务
-/
def check_5fbb5c80a713_27 : Rule :=
  ⟨"机动车停车场（点）、非机动车停放点（亭、棚）", "机动车停车场（点）、非机动车停放点（亭、棚）", "", "科学规划、合理布局、规范设置", .duty⟩
theorem rule_5fbb5c80a713_27 (e : Evidence) :
    review check_5fbb5c80a713_27 e = outcome check_5fbb5c80a713_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_27.context = .yes ∧ e.party check_5fbb5c80a713_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_27.action = .yes ∧ qualification check_5fbb5c80a713_27 e = .yes :=
  review_iff check_5fbb5c80a713_27 e
example : tests check_5fbb5c80a713_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十九条（节选）　设置户外广告应当符合法律法规的规定、城市容貌标准和有关技术规范。
适用语境与履行义务
-/
def check_5fbb5c80a713_29 : Rule :=
  ⟨"设置户外广告", "设置户外广告", "", "符合法律法规的规定、城市容貌标准和有关技术规范", .duty⟩
theorem rule_5fbb5c80a713_29 (e : Evidence) :
    review check_5fbb5c80a713_29 e = outcome check_5fbb5c80a713_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_29.context = .yes ∧ e.party check_5fbb5c80a713_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_29.action = .yes ∧ qualification check_5fbb5c80a713_29 e = .yes :=
  review_iff check_5fbb5c80a713_29 e
example : tests check_5fbb5c80a713_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十二条（节选）　任何单位和个人应当爱护公共环境卫生。
适用语境与履行义务
-/
def check_5fbb5c80a713_32 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "爱护公共环境卫生", .duty⟩
theorem rule_5fbb5c80a713_32 (e : Evidence) :
    review check_5fbb5c80a713_32 e = outcome check_5fbb5c80a713_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_32.context = .yes ∧ e.party check_5fbb5c80a713_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_32.action = .yes ∧ qualification check_5fbb5c80a713_32 e = .yes :=
  review_iff check_5fbb5c80a713_32 e
example : tests check_5fbb5c80a713_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十八条（节选）　任何单位和个人不得擅自占用、损坏、迁移、拆除、关闭公共环境卫生设施或者改变其使用性质。
适用语境与禁止行为
-/
def check_5fbb5c80a713_38 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "擅自占用、损坏、迁移、拆除、关闭公共环境卫生设施或者改变其使用性质", .ban⟩
theorem rule_5fbb5c80a713_38 (e : Evidence) :
    review check_5fbb5c80a713_38 e = outcome check_5fbb5c80a713_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_38.context = .yes ∧ e.party check_5fbb5c80a713_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_38.action = .yes ∧ qualification check_5fbb5c80a713_38 e = .yes :=
  review_iff check_5fbb5c80a713_38 e
example : tests check_5fbb5c80a713_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十三条（节选）　经县（市）人民政府批准，住房城乡建设或者其他城市市容和环境卫生主管部门可以根据工作需要配置城市市容和环境卫生管理协管人员，配合执法人员从事执法辅助性事务。
适用语境与选择办理
-/
def check_5fbb5c80a713_53 : Rule :=
  ⟨"经县（市）人民政府批准", "住房城乡建设或者其他城市市容和环境卫生主管部门", "", "根据工作需要配置城市市容和环境卫生管理协管人员，配合执法人员从事执法辅助性事务", .choice⟩
theorem rule_5fbb5c80a713_53 (e : Evidence) :
    review check_5fbb5c80a713_53 e = outcome check_5fbb5c80a713_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_53.context = .yes ∧ e.party check_5fbb5c80a713_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_53.action = .yes ∧ qualification check_5fbb5c80a713_53 e = .yes :=
  review_iff check_5fbb5c80a713_53 e
example : tests check_5fbb5c80a713_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十三条（节选）　安宁河流域县级以上地方人民政府自然资源主管部门应当依照国土空间规划，对安宁河流域国土空间实施分区、分类用途管制。
适用语境与履行义务
-/
def check_25d18bb74d44_13 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府自然资源主管部门", "安宁河流域县级以上地方人民政府自然资源主管部门", "", "依照国土空间规划，对安宁河流域国土空间实施分区、分类用途管制", .duty⟩
theorem rule_25d18bb74d44_13 (e : Evidence) :
    review check_25d18bb74d44_13 e = outcome check_25d18bb74d44_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_13.context = .yes ∧ e.party check_25d18bb74d44_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_13.action = .yes ∧ qualification check_25d18bb74d44_13 e = .yes :=
  review_iff check_25d18bb74d44_13 e
example : tests check_25d18bb74d44_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十六条（节选）　安宁河流域县级以上地方人民政府农业农村主管部门应当会同同级生态环境、自然资源等主管部门对本行政区域内耕地环境污染状况进行监测和评估。
适用语境与履行义务
-/
def check_25d18bb74d44_16 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府农业农村主管部门", "安宁河流域县级以上地方人民政府农业农村主管部门", "", "会同同级生态环境、自然资源等主管部门对本行政区域内耕地环境污染状况进行监测和评估", .duty⟩
theorem rule_25d18bb74d44_16 (e : Evidence) :
    review check_25d18bb74d44_16 e = outcome check_25d18bb74d44_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_16.context = .yes ∧ e.party check_25d18bb74d44_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_16.action = .yes ∧ qualification check_25d18bb74d44_16 e = .yes :=
  review_iff check_25d18bb74d44_16 e
example : tests check_25d18bb74d44_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十二条（节选）　自治州人民政府生态环境主管部门应当组织实施流域环境质量监测和水污染物排放监测，建立和完善安宁河流域生态环境监测信息共享机制，定期发布生态环境质量状况。
适用语境与履行义务
-/
def check_25d18bb74d44_22 : Rule :=
  ⟨"自治州人民政府生态环境主管部门", "自治州人民政府生态环境主管部门", "", "组织实施流域环境质量监测和水污染物排放监测，建立和完善安宁河流域生态环境监测信息共享机制，定期发布生态环境质量状况", .duty⟩
theorem rule_25d18bb74d44_22 (e : Evidence) :
    review check_25d18bb74d44_22 e = outcome check_25d18bb74d44_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_22.context = .yes ∧ e.party check_25d18bb74d44_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_22.action = .yes ∧ qualification check_25d18bb74d44_22 e = .yes :=
  review_iff check_25d18bb74d44_22 e
example : tests check_25d18bb74d44_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十二条（节选）　安宁河流域县级以上地方人民政府应当充分利用安宁河流域丰富的水、风、光资源，积极发展氢能、储能产业，统筹开发流域清洁能源，延伸清洁能源产业链，打造全国重要的清洁能源基地。
适用语境与履行义务
-/
def check_25d18bb74d44_52 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "安宁河流域县级以上地方人民政府", "", "充分利用安宁河流域丰富的水、风、光资源，积极发展氢能、储能产业，统筹开发流域清洁能源，延伸清洁能源产业链，打造全国重要的清洁能源基地", .duty⟩
theorem rule_25d18bb74d44_52 (e : Evidence) :
    review check_25d18bb74d44_52 e = outcome check_25d18bb74d44_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_52.context = .yes ∧ e.party check_25d18bb74d44_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_52.action = .yes ∧ qualification check_25d18bb74d44_52 e = .yes :=
  review_iff check_25d18bb74d44_52 e
example : tests check_25d18bb74d44_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十六条（节选）　安宁河流域县级以上地方人民政府应当将地方传统民族文化节庆活动作为公共文化服务的重要内容，依托民族团结进步月等，集中开展民族团结进步宣传教育活动，铸牢中华民族共同体意识。
适用语境与履行义务
-/
def check_25d18bb74d44_56 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "安宁河流域县级以上地方人民政府", "", "将地方传统民族文化节庆活动作为公共文化服务的重要内容，依托民族团结进步月等，集中开展民族团结进步宣传教育活动，铸牢中华民族共同体意识", .duty⟩
theorem rule_25d18bb74d44_56 (e : Evidence) :
    review check_25d18bb74d44_56 e = outcome check_25d18bb74d44_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_56.context = .yes ∧ e.party check_25d18bb74d44_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_56.action = .yes ∧ qualification check_25d18bb74d44_56 e = .yes :=
  review_iff check_25d18bb74d44_56 e
example : tests check_25d18bb74d44_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十条（节选）　安宁河流域县级以上地方人民政府及其有关部门在编制涉及安宁河流域的产业、交通、能源、水利、环保、市政、公共服务等方面专项规划时，应当加强与相邻同级人民政府及其有关部门的沟通和协商，做好相关规划目标的协调统一和规划措施的相互衔接，进一步加强片区规划统筹。
适用语境与履行义务
-/
def check_25d18bb74d44_60 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府及其有关部门在编制涉及安宁河流域的产业、交通、能源、水利、环保、市政、公共服务等方面专项规划时", "安宁河流域县级以上地方人民政府及其有关部门在编制涉及安宁河流域的产业、交通、能源、水利、环保、市政、公共服务等方面专项规划时", "", "加强与相邻同级人民政府及其有关部门的沟通和协商，做好相关规划目标的协调统一和规划措施的相互衔接，进一步加强片区规划统筹", .duty⟩
theorem rule_25d18bb74d44_60 (e : Evidence) :
    review check_25d18bb74d44_60 e = outcome check_25d18bb74d44_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_60.context = .yes ∧ e.party check_25d18bb74d44_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_60.action = .yes ∧ qualification check_25d18bb74d44_60 e = .yes :=
  review_iff check_25d18bb74d44_60 e
example : tests check_25d18bb74d44_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十二条（节选）　自治州人民代表大会常务委员会、州人民政府制定涉及安宁河流域的地方性法规、政府规章时，应当加强与相邻同级人民代表大会常务委员会、人民政府在立项、起草、调研、论证和实施等各个环节的沟通与协作。
适用语境与履行义务
-/
def check_25d18bb74d44_62 : Rule :=
  ⟨"自治州人民代表大会常务委员会、州人民政府制定涉及安宁河流域的地方性法规、政府规章时", "自治州人民代表大会常务委员会、州人民政府制定涉及安宁河流域的地方性法规、政府规章时", "", "加强与相邻同级人民代表大会常务委员会、人民政府在立项、起草、调研、论证和实施等各个环节的沟通与协作", .duty⟩
theorem rule_25d18bb74d44_62 (e : Evidence) :
    review check_25d18bb74d44_62 e = outcome check_25d18bb74d44_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_62.context = .yes ∧ e.party check_25d18bb74d44_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_62.action = .yes ∧ qualification check_25d18bb74d44_62 e = .yes :=
  review_iff check_25d18bb74d44_62 e
example : tests check_25d18bb74d44_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十三条（节选）　安宁河流域县级以上地方人民政府及其有关部门应当与相邻同级人民政府及其有关部门建立信息通报机制，健全安宁河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测，提高特征污染物等监测能力，实现信息共享，开展安宁河流域保护和治理情况联合巡查，适时召开联席会议，协调推进安宁河流域保护相关重点工作。
适用语境与履行义务
-/
def check_25d18bb74d44_63 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府及其有关部门", "安宁河流域县级以上地方人民政府及其有关部门", "", "与相邻同级人民政府及其有关部门建立信息通报机制，健全安宁河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测，提高特征污染物等监测能力，实现信息共享，开展安宁河流域保护和治理情况联合巡查，适时召开联席会议，协调推进安宁河流域保护相关重点工作", .duty⟩
theorem rule_25d18bb74d44_63 (e : Evidence) :
    review check_25d18bb74d44_63 e = outcome check_25d18bb74d44_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_63.context = .yes ∧ e.party check_25d18bb74d44_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_63.action = .yes ∧ qualification check_25d18bb74d44_63 e = .yes :=
  review_iff check_25d18bb74d44_63 e
example : tests check_25d18bb74d44_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第六条（节选）　公民应当牢固树立国家观念，弘扬爱国主义精神，维护国家安全、荣誉和利益，维护国家统一和民族团结，维护国旗、国徽、国歌的尊严。
适用语境与履行义务
-/
def check_73fb3fb68f61_6 : Rule :=
  ⟨"公民", "公民", "", "牢固树立国家观念，弘扬爱国主义精神，维护国家安全、荣誉和利益，维护国家统一和民族团结，维护国旗、国徽、国歌的尊严", .duty⟩
theorem rule_73fb3fb68f61_6 (e : Evidence) :
    review check_73fb3fb68f61_6 e = outcome check_73fb3fb68f61_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_6.context = .yes ∧ e.party check_73fb3fb68f61_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_6.action = .yes ∧ qualification check_73fb3fb68f61_6 e = .yes :=
  review_iff check_73fb3fb68f61_6 e
example : tests check_73fb3fb68f61_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十九条（节选）　家庭应当注重用良好家教家风涵育道德品行，家长以身作则、言传身教，引导青少年养成文明行为习惯。
适用语境与履行义务
-/
def check_73fb3fb68f61_29 : Rule :=
  ⟨"家庭", "家庭", "", "注重用良好家教家风涵育道德品行，家长以身作则、言传身教，引导青少年养成文明行为习惯", .duty⟩
theorem rule_73fb3fb68f61_29 (e : Evidence) :
    review check_73fb3fb68f61_29 e = outcome check_73fb3fb68f61_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_29.context = .yes ∧ e.party check_73fb3fb68f61_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_29.action = .yes ∧ qualification check_73fb3fb68f61_29 e = .yes :=
  review_iff check_73fb3fb68f61_29 e
example : tests check_73fb3fb68f61_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第三十三条（节选）　报刊、广播、电视、网络等公共媒体和各类宣传栏应当将文明行为促进工作纳入公益宣传内容，定期刊播文明行为公益广告，传播文明行为先进事迹，对不文明行为实施舆论监督。
适用语境与履行义务
-/
def check_73fb3fb68f61_33 : Rule :=
  ⟨"报刊、广播、电视、网络等公共媒体和各类宣传栏", "报刊、广播、电视、网络等公共媒体和各类宣传栏", "", "将文明行为促进工作纳入公益宣传内容，定期刊播文明行为公益广告，传播文明行为先进事迹，对不文明行为实施舆论监督", .duty⟩
theorem rule_73fb3fb68f61_33 (e : Evidence) :
    review check_73fb3fb68f61_33 e = outcome check_73fb3fb68f61_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_33.context = .yes ∧ e.party check_73fb3fb68f61_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_33.action = .yes ∧ qualification check_73fb3fb68f61_33 e = .yes :=
  review_iff check_73fb3fb68f61_33 e
example : tests check_73fb3fb68f61_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第三十四条（节选）　自治州、县（市）人民政府应当将文明行为促进工作纳入城市建设、乡村振兴总体工作布局。
适用语境与履行义务
-/
def check_73fb3fb68f61_34 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将文明行为促进工作纳入城市建设、乡村振兴总体工作布局", .duty⟩
theorem rule_73fb3fb68f61_34 (e : Evidence) :
    review check_73fb3fb68f61_34 e = outcome check_73fb3fb68f61_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_34.context = .yes ∧ e.party check_73fb3fb68f61_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_34.action = .yes ∧ qualification check_73fb3fb68f61_34 e = .yes :=
  review_iff check_73fb3fb68f61_34 e
example : tests check_73fb3fb68f61_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
