import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第六条（节选）　禁止饲养、出售的烈性犬、大型犬的具体名录，由市公安机关会同市农业农村主管部门确定，报经市人民政府批准后向社会公布。
分句前提与独立禁止事项核查
-/
def check_c6901a439bd2_6 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "饲养、出售的烈性犬、大型犬的具体名录", .ban⟩
theorem rule_c6901a439bd2_6 (e : Evidence) :
    review check_c6901a439bd2_6 e = outcome check_c6901a439bd2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6901a439bd2_6.context = .yes ∧ e.party check_c6901a439bd2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6901a439bd2_6.action = .yes ∧ qualification check_c6901a439bd2_6 e = .yes :=
  review_iff check_c6901a439bd2_6 e
example : tests check_c6901a439bd2_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第二十四条（节选）　公园内涉及人身安全的游乐、康乐项目竣工后，应当报经园林、公安、市场监督管理等部门验收合格方可使用，并定期组织检测，经营者负责维修保养。
分句前提与独立义务核查
-/
def check_2312fd1bb6b7_24 : Rule :=
  ⟨"公园内涉及人身安全的游乐、康乐项目竣工后，", "本分句依上下文确定的适用主体", "", "报经园林、公安、市场监督管理等部门验收合格方可使用", .duty⟩
theorem rule_2312fd1bb6b7_24 (e : Evidence) :
    review check_2312fd1bb6b7_24 e = outcome check_2312fd1bb6b7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2312fd1bb6b7_24.context = .yes ∧ e.party check_2312fd1bb6b7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2312fd1bb6b7_24.action = .yes ∧ qualification check_2312fd1bb6b7_24 e = .yes :=
  review_iff check_2312fd1bb6b7_24 e
example : tests check_2312fd1bb6b7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第二十五条（节选）　公园内的设备、设施操作人员，应当经有关主管部门业务培训合格并持有上岗证方可操作。
分句前提与独立义务核查
-/
def check_2312fd1bb6b7_25 : Rule :=
  ⟨"公园内的设备、设施操作人员，", "本分句依上下文确定的适用主体", "", "经有关主管部门业务培训合格并持有上岗证方可操作", .duty⟩
theorem rule_2312fd1bb6b7_25 (e : Evidence) :
    review check_2312fd1bb6b7_25 e = outcome check_2312fd1bb6b7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2312fd1bb6b7_25.context = .yes ∧ e.party check_2312fd1bb6b7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2312fd1bb6b7_25.action = .yes ∧ qualification check_2312fd1bb6b7_25 e = .yes :=
  review_iff check_2312fd1bb6b7_25 e
example : tests check_2312fd1bb6b7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第十六条（节选）　城市绿化建设应当注重生态功能，地形坡度、标高和密实度等应当符合技术标准和规范，城市绿地内的硬铺装应当优先采用透气、透水的环保材料。
分句前提与独立义务核查
-/
def check_141d63126827_16 : Rule :=
  ⟨"本条适用范围与共同条件", "城市绿化建设", "", "注重生态功能", .duty⟩
theorem rule_141d63126827_16 (e : Evidence) :
    review check_141d63126827_16 e = outcome check_141d63126827_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_141d63126827_16.context = .yes ∧ e.party check_141d63126827_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_141d63126827_16.action = .yes ∧ qualification check_141d63126827_16 e = .yes :=
  review_iff check_141d63126827_16 e
example : tests check_141d63126827_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十一条（节选）　旅游景区（点）内或者周围不得擅自摆摊设点，妨碍旅游者观光、摄影，不得强买强卖商品，不得强迫他人提供或者接受服务。
分句前提与独立禁止事项核查
-/
def check_8ae7d6606ffe_31 : Rule :=
  ⟨"旅游景区（点）内或者周围", "本分句依上下文确定的适用主体", "擅自", "摆摊设点", .ban⟩
theorem rule_8ae7d6606ffe_31 (e : Evidence) :
    review check_8ae7d6606ffe_31 e = outcome check_8ae7d6606ffe_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ae7d6606ffe_31.context = .yes ∧ e.party check_8ae7d6606ffe_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ae7d6606ffe_31.action = .yes ∧ qualification check_8ae7d6606ffe_31 e = .yes :=
  review_iff check_8ae7d6606ffe_31 e
example : tests check_8ae7d6606ffe_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第十五条（节选）　公安机关应当加强禁止游泳区域的治安管理。
分句前提与独立义务核查
-/
def check_8cc97f50a3f3_15 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "加强禁止游泳区域的治安管理", .duty⟩
theorem rule_8cc97f50a3f3_15 (e : Evidence) :
    review check_8cc97f50a3f3_15 e = outcome check_8cc97f50a3f3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc97f50a3f3_15.context = .yes ∧ e.party check_8cc97f50a3f3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc97f50a3f3_15.action = .yes ∧ qualification check_8cc97f50a3f3_15 e = .yes :=
  review_iff check_8cc97f50a3f3_15 e
example : tests check_8cc97f50a3f3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第四十条（节选）　未依法成立业主大会、选举产生业主委员会的住宅物业管理区域，可以由物业所在地的居（村）民委员会在街道办事处、乡镇人民政府的指导和监督下，代行业主委员会的职责。
分句前提与独立选择许可核查
-/
def check_e20e554c4e88_40 : Rule :=
  ⟨"未依法成立业主大会、选举产生业主委员会的住宅物业管理区域，", "本分句依上下文确定的适用主体", "", "由物业所在地的居（村）民委员会在街道办事处、乡镇人民政府的指导和监督下", .choice⟩
theorem rule_e20e554c4e88_40 (e : Evidence) :
    review check_e20e554c4e88_40 e = outcome check_e20e554c4e88_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e20e554c4e88_40.context = .yes ∧ e.party check_e20e554c4e88_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e20e554c4e88_40.action = .yes ∧ qualification check_e20e554c4e88_40 e = .yes :=
  review_iff check_e20e554c4e88_40 e
example : tests check_e20e554c4e88_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
