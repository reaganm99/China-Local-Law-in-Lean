import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十八条（节选）　城市建设档案馆应当配置适宜安全保存档案的专门库房，
首项明确行为的履行义务
-/
def check_f9d79e449f34_18 : Rule :=
  ⟨"城市建设档案馆", "本分句依上下文确定的适用主体", "", "配置适宜安全保存档案的专门库房", .duty⟩
theorem rule_f9d79e449f34_18 (e : Evidence) :
    review check_f9d79e449f34_18 e = outcome check_f9d79e449f34_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9d79e449f34_18.context = .yes ∧ e.party check_f9d79e449f34_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9d79e449f34_18.action = .yes ∧ qualification check_f9d79e449f34_18 e = .yes :=
  review_iff check_f9d79e449f34_18 e
example : tests check_f9d79e449f34_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十九条（节选）　进入综合管廊施工、巡检、维修的从业人员应当服从综合管廊运营单位的管理，
首项明确行为的履行义务
-/
def check_526bc4b7236d_39 : Rule :=
  ⟨"本条适用范围与共同条件", "进入综合管廊施工、巡检、维修的从业人员", "", "服从综合管廊运营单位的管理", .duty⟩
theorem rule_526bc4b7236d_39 (e : Evidence) :
    review check_526bc4b7236d_39 e = outcome check_526bc4b7236d_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_526bc4b7236d_39.context = .yes ∧ e.party check_526bc4b7236d_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_526bc4b7236d_39.action = .yes ∧ qualification check_526bc4b7236d_39 e = .yes :=
  review_iff check_526bc4b7236d_39 e
example : tests check_526bc4b7236d_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第三十八条（节选）　在城市旧区改建、新区开发和新建、扩建城市道路中，市、县（市）规划行政管理部门应当会同同级市容环境卫生行政管理部门，
首项明确行为的履行义务
-/
def check_010ccf4d1ae8_38 : Rule :=
  ⟨"在城市旧区改建、新区开发和新建、扩建城市道路中", "市、县（市）规划行政管理部门", "", "会同同级市容环境卫生行政管理部门", .duty⟩
theorem rule_010ccf4d1ae8_38 (e : Evidence) :
    review check_010ccf4d1ae8_38 e = outcome check_010ccf4d1ae8_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_010ccf4d1ae8_38.context = .yes ∧ e.party check_010ccf4d1ae8_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_010ccf4d1ae8_38.action = .yes ∧ qualification check_010ccf4d1ae8_38 e = .yes :=
  review_iff check_010ccf4d1ae8_38 e
example : tests check_010ccf4d1ae8_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第二十七条（节选）　卫生健康、医疗保障行政主管部门应当完善社区（村）用药、医保报销政策，
首项明确行为的履行义务
-/
def check_74641ee329ee_27 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、医疗保障行政主管部门", "", "完善社区（村）用药、医保报销政策", .duty⟩
theorem rule_74641ee329ee_27 (e : Evidence) :
    review check_74641ee329ee_27 e = outcome check_74641ee329ee_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_74641ee329ee_27.context = .yes ∧ e.party check_74641ee329ee_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74641ee329ee_27.action = .yes ∧ qualification check_74641ee329ee_27 e = .yes :=
  review_iff check_74641ee329ee_27 e
example : tests check_74641ee329ee_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第十条（节选）　株树桥水库集水区域内禁止建设制纸浆、印染、染料、制革、电解电镀、炼油、农药以及其他严重污染水环境的企业，
首项明确行为的禁止行为
-/
def check_d35091af297d_10 : Rule :=
  ⟨"株树桥水库集水区域内", "本分句依上下文确定的适用主体", "", "建设制纸浆、印染、染料、制革、电解电镀、炼油、农药以及其他严重污染水环境的企业", .ban⟩
theorem rule_d35091af297d_10 (e : Evidence) :
    review check_d35091af297d_10 e = outcome check_d35091af297d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35091af297d_10.context = .yes ∧ e.party check_d35091af297d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35091af297d_10.action = .yes ∧ qualification check_d35091af297d_10 e = .yes :=
  review_iff check_d35091af297d_10 e
example : tests check_d35091af297d_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第二十九条（节选）　灰汤地热资源利用后产生的污水应当进行处理，
首项明确行为的履行义务
-/
def check_6e79316bbad8_29 : Rule :=
  ⟨"灰汤地热资源利用后产生的污水", "本分句依上下文确定的适用主体", "", "进行处理", .duty⟩
theorem rule_6e79316bbad8_29 (e : Evidence) :
    review check_6e79316bbad8_29 e = outcome check_6e79316bbad8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e79316bbad8_29.context = .yes ∧ e.party check_6e79316bbad8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e79316bbad8_29.action = .yes ∧ qualification check_6e79316bbad8_29 e = .yes :=
  review_iff check_6e79316bbad8_29 e
example : tests check_6e79316bbad8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
