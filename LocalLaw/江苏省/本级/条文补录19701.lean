import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第二十二条（节选）　公共交通经营者应当在经营场所、售票渠道公告禁止携带的物品目录。
分句前提与独立义务核查
-/
def check_fc8eb89f6135_22 : Rule :=
  ⟨"本条适用范围与共同条件", "公共交通经营者", "", "在经营场所、售票渠道公告禁止携带的物品目录", .duty⟩
theorem rule_fc8eb89f6135_22 (e : Evidence) :
    review check_fc8eb89f6135_22 e = outcome check_fc8eb89f6135_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_22.context = .yes ∧ e.party check_fc8eb89f6135_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_22.action = .yes ∧ qualification check_fc8eb89f6135_22 e = .yes :=
  review_iff check_fc8eb89f6135_22 e
example : tests check_fc8eb89f6135_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第二十七条（节选）　禁止进口、销售或者燃用未达到质量标准的煤炭，鼓励燃用优质煤炭。
分句前提与独立禁止事项核查
-/
def check_30fd59594ff7_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "进口、销售或者燃用未达到质量标准的煤炭", .ban⟩
theorem rule_30fd59594ff7_27 (e : Evidence) :
    review check_30fd59594ff7_27 e = outcome check_30fd59594ff7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_30fd59594ff7_27.context = .yes ∧ e.party check_30fd59594ff7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30fd59594ff7_27.action = .yes ∧ qualification check_30fd59594ff7_27 e = .yes :=
  review_iff check_30fd59594ff7_27 e
example : tests check_30fd59594ff7_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第十条（节选）　用人单位与劳动者应当在劳动合同中约定与其岗位相对应的工资分配及支付办法等事项，双方的约定不得违反本单位工资分配和支付制度、集体合同或者工资专项集体合同。
分句前提与独立义务核查
-/
def check_3a48a7636af6_10 : Rule :=
  ⟨"用人单位与劳动者", "本分句依上下文确定的适用主体", "", "在劳动合同中约定与其岗位相对应的工资分配及支付办法等事项", .duty⟩
theorem rule_3a48a7636af6_10 (e : Evidence) :
    review check_3a48a7636af6_10 e = outcome check_3a48a7636af6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a48a7636af6_10.context = .yes ∧ e.party check_3a48a7636af6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a48a7636af6_10.action = .yes ∧ qualification check_3a48a7636af6_10 e = .yes :=
  review_iff check_3a48a7636af6_10 e
example : tests check_3a48a7636af6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第三十七条（节选）　司法、公安、教育、劳动保障等行政部门和乡（镇）人民政府、街道办事处、居民委员会、村民委员会以及学校，应当按照各自职责做好被免予刑事处罚、判处非监禁刑罚以及刑罚执行完毕的未成年人的矫正、帮教、落户、复学、就业培训等工作。
分句前提与独立义务核查
-/
def check_46d6ebc11c89_37 : Rule :=
  ⟨"司法、公安、教育、劳动保障等行政部门和乡（镇）人民政府、街道办事处、居民委员会、村民委员会以及学校，", "本分句依上下文确定的适用主体", "", "按照各自职责做好被免予刑事处罚、判处非监禁刑罚以及刑罚执行完毕的未成年人的矫正、帮教、落户、复学、就业培训等工作", .duty⟩
theorem rule_46d6ebc11c89_37 (e : Evidence) :
    review check_46d6ebc11c89_37 e = outcome check_46d6ebc11c89_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d6ebc11c89_37.context = .yes ∧ e.party check_46d6ebc11c89_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d6ebc11c89_37.action = .yes ∧ qualification check_46d6ebc11c89_37 e = .yes :=
  review_iff check_46d6ebc11c89_37 e
example : tests check_46d6ebc11c89_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第二十六条（节选）　政府专职消防救援队、单位专职消防队、志愿消防队等消防组织的执勤消防车辆，按照特种车辆登记和管理，可以安装、使用警报器、标志灯具和消防专用标志；
分句前提与独立选择许可核查
-/
def check_01a9c73ee46d_26 : Rule :=
  ⟨"政府专职消防救援队、单位专职消防队、志愿消防队等消防组织的执勤消防车辆，按照特种车辆登记和管理，", "本分句依上下文确定的适用主体", "", "安装、使用警报器、标志灯具和消防专用标志", .choice⟩
theorem rule_01a9c73ee46d_26 (e : Evidence) :
    review check_01a9c73ee46d_26 e = outcome check_01a9c73ee46d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_26.context = .yes ∧ e.party check_01a9c73ee46d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_26.action = .yes ∧ qualification check_01a9c73ee46d_26 e = .yes :=
  review_iff check_01a9c73ee46d_26 e
example : tests check_01a9c73ee46d_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
