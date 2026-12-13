import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第二十七条（节选）　不得破坏、盗窃和擅自拆除、改装、迁移、占压城市供水设施。
分句前提与独立禁止事项核查
-/
def check_fa176c358cbc_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "破坏、盗窃和擅自拆除、改装、迁移、占压城市供水设施", .ban⟩
theorem rule_fa176c358cbc_27 (e : Evidence) :
    review check_fa176c358cbc_27 e = outcome check_fa176c358cbc_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa176c358cbc_27.context = .yes ∧ e.party check_fa176c358cbc_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa176c358cbc_27.action = .yes ∧ qualification check_fa176c358cbc_27 e = .yes :=
  review_iff check_fa176c358cbc_27 e
example : tests check_fa176c358cbc_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十三条（节选）　禁止在主城区内饲养大型犬、烈性犬和鸡、鸭、鹅、兔、羊、猪等家禽家畜；
分句前提与独立禁止事项核查
-/
def check_2b7615f24642_53 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在主城区内饲养大型犬、烈性犬和鸡、鸭、鹅、兔、羊、猪等家禽家畜", .ban⟩
theorem rule_2b7615f24642_53 (e : Evidence) :
    review check_2b7615f24642_53 e = outcome check_2b7615f24642_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b7615f24642_53.context = .yes ∧ e.party check_2b7615f24642_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b7615f24642_53.action = .yes ∧ qualification check_2b7615f24642_53 e = .yes :=
  review_iff check_2b7615f24642_53 e
example : tests check_2b7615f24642_53 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第二十条（节选）　新建机井必须统一规划，合理布局，并由具备相应施工资质的凿井施工单位，按照县级以上人民政府水行政主管部门批准的取水许可定位施工。
分句前提与独立义务核查
-/
def check_5c1e708df34f_20 : Rule :=
  ⟨"新建机井", "本分句依上下文确定的适用主体", "", "统一规划", .duty⟩
theorem rule_5c1e708df34f_20 (e : Evidence) :
    review check_5c1e708df34f_20 e = outcome check_5c1e708df34f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c1e708df34f_20.context = .yes ∧ e.party check_5c1e708df34f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c1e708df34f_20.action = .yes ∧ qualification check_5c1e708df34f_20 e = .yes :=
  review_iff check_5c1e708df34f_20 e
example : tests check_5c1e708df34f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十一条（节选）　修建铁路、公路，开办矿山、电力和其他大中型企业以及易造成水土流失的各类小型企业应当尽量减少损坏植被，排弃的砂、石、土、尾矿、废渣等必须堆放在规定的专门存放地，不得向专门存放地以外的沟渠倾倒。
分句前提与独立义务核查
-/
def check_77b68d9072af_11 : Rule :=
  ⟨"修建铁路、公路", "开办矿山、电力和其他大中型企业以及易造成水土流失的各类小型企业", "", "尽量减少损坏植被", .duty⟩
theorem rule_77b68d9072af_11 (e : Evidence) :
    review check_77b68d9072af_11 e = outcome check_77b68d9072af_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_77b68d9072af_11.context = .yes ∧ e.party check_77b68d9072af_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77b68d9072af_11.action = .yes ∧ qualification check_77b68d9072af_11 e = .yes :=
  review_iff check_77b68d9072af_11 e
example : tests check_77b68d9072af_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第十七条（节选）　烈士纪念设施保护单位应当在烈士纪念设施保护范围内设置禁止或者警示标识，保持烈士纪念设施庄严、肃穆、清净的环境和氛围。
分句前提与独立义务核查
-/
def check_25cd46befd3f_17 : Rule :=
  ⟨"本条适用范围与共同条件", "烈士纪念设施保护单位", "", "在烈士纪念设施保护范围内设置禁止或者警示标识", .duty⟩
theorem rule_25cd46befd3f_17 (e : Evidence) :
    review check_25cd46befd3f_17 e = outcome check_25cd46befd3f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_25cd46befd3f_17.context = .yes ∧ e.party check_25cd46befd3f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25cd46befd3f_17.action = .yes ∧ qualification check_25cd46befd3f_17 e = .yes :=
  review_iff check_25cd46befd3f_17 e
example : tests check_25cd46befd3f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
