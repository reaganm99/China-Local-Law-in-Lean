import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第四十七条（节选）　市应急管理部门应当会同市发展改革、教育、科技、工业和信息化、公安、生态环境、交通运输、卫生健康等部门，
首项明确行为的履行义务
-/
def check_3f1138a69e6d_47 : Rule :=
  ⟨"本条适用范围与共同条件", "市应急管理部门", "", "会同市发展改革、教育、科技、工业和信息化、公安、生态环境、交通运输、卫生健康等部门", .duty⟩
theorem rule_3f1138a69e6d_47 (e : Evidence) :
    review check_3f1138a69e6d_47 e = outcome check_3f1138a69e6d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_47.context = .yes ∧ e.party check_3f1138a69e6d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_47.action = .yes ∧ qualification check_3f1138a69e6d_47 e = .yes :=
  review_iff check_3f1138a69e6d_47 e
example : tests check_3f1138a69e6d_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第十三条（节选）　勘察单位应当按照法律、法规和工程建设强制性标准进行勘察，
首项明确行为的履行义务
-/
def check_ba9e1a2068c9_13 : Rule :=
  ⟨"本条适用范围与共同条件", "勘察单位", "", "按照法律、法规和工程建设强制性标准进行勘察", .duty⟩
theorem rule_ba9e1a2068c9_13 (e : Evidence) :
    review check_ba9e1a2068c9_13 e = outcome check_ba9e1a2068c9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9e1a2068c9_13.context = .yes ∧ e.party check_ba9e1a2068c9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9e1a2068c9_13.action = .yes ∧ qualification check_ba9e1a2068c9_13 e = .yes :=
  review_iff check_ba9e1a2068c9_13 e
example : tests check_ba9e1a2068c9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第三十二条（节选）　使用燃气的生产经营单位应当将燃气安全纳入本单位的安全生产管理工作，
首项明确行为的履行义务
-/
def check_4034f05c8b82_32 : Rule :=
  ⟨"本条适用范围与共同条件", "使用燃气的生产经营单位", "", "将燃气安全纳入本单位的安全生产管理工作", .duty⟩
theorem rule_4034f05c8b82_32 (e : Evidence) :
    review check_4034f05c8b82_32 e = outcome check_4034f05c8b82_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4034f05c8b82_32.context = .yes ∧ e.party check_4034f05c8b82_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4034f05c8b82_32.action = .yes ∧ qualification check_4034f05c8b82_32 e = .yes :=
  review_iff check_4034f05c8b82_32 e
example : tests check_4034f05c8b82_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第五十八条（节选）　城市商业综合体、集贸市场、物流园区等场所的产权单位或者管理单位，应当建立健全燃气安全管理制度，
首项明确行为的履行义务
-/
def check_4034f05c8b82_58 : Rule :=
  ⟨"城市商业综合体、集贸市场、物流园区等场所的产权单位或者管理单位，", "本分句依上下文确定的适用主体", "", "建立健全燃气安全管理制度", .duty⟩
theorem rule_4034f05c8b82_58 (e : Evidence) :
    review check_4034f05c8b82_58 e = outcome check_4034f05c8b82_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_4034f05c8b82_58.context = .yes ∧ e.party check_4034f05c8b82_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4034f05c8b82_58.action = .yes ∧ qualification check_4034f05c8b82_58 e = .yes :=
  review_iff check_4034f05c8b82_58 e
example : tests check_4034f05c8b82_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第六十二条（节选）　拆迁安置房小区应当成立物业管理委员会，
首项明确行为的履行义务
-/
def check_0ff0fc08b1af_62 : Rule :=
  ⟨"拆迁安置房小区", "本分句依上下文确定的适用主体", "", "成立物业管理委员会", .duty⟩
theorem rule_0ff0fc08b1af_62 (e : Evidence) :
    review check_0ff0fc08b1af_62 e = outcome check_0ff0fc08b1af_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff0fc08b1af_62.context = .yes ∧ e.party check_0ff0fc08b1af_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff0fc08b1af_62.action = .yes ∧ qualification check_0ff0fc08b1af_62 e = .yes :=
  review_iff check_0ff0fc08b1af_62 e
example : tests check_0ff0fc08b1af_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第十三条（节选）　社区戒毒康复社会工作者可以由各级人民政府、街道办事处通过招聘或者购买服务等方式产生，
首项明确行为的选择办理
-/
def check_53e35a4c877b_13 : Rule :=
  ⟨"社区戒毒康复社会工作者", "本分句依上下文确定的适用主体", "", "由各级人民政府、街道办事处通过招聘或者购买服务等方式产生", .choice⟩
theorem rule_53e35a4c877b_13 (e : Evidence) :
    review check_53e35a4c877b_13 e = outcome check_53e35a4c877b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e35a4c877b_13.context = .yes ∧ e.party check_53e35a4c877b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e35a4c877b_13.action = .yes ∧ qualification check_53e35a4c877b_13 e = .yes :=
  review_iff check_53e35a4c877b_13 e
example : tests check_53e35a4c877b_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第十四条（节选）　对违反本条例的行为，任何单位和个人都有权制止、举报，
首项明确行为的行使权利
-/
def check_9ef4363a3ad0_14 : Rule :=
  ⟨"对违反本条例的行为，任何单位和个人都", "本分句依上下文确定的适用主体", "", "制止、举报", .right⟩
theorem rule_9ef4363a3ad0_14 (e : Evidence) :
    review check_9ef4363a3ad0_14 e = outcome check_9ef4363a3ad0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ef4363a3ad0_14.context = .yes ∧ e.party check_9ef4363a3ad0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ef4363a3ad0_14.action = .yes ∧ qualification check_9ef4363a3ad0_14 e = .yes :=
  review_iff check_9ef4363a3ad0_14 e
example : tests check_9ef4363a3ad0_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
