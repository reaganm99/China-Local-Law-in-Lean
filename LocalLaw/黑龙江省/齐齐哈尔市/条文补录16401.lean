import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十九条（节选）　未建城镇排水与污水处理设施的区域，应当因地制宜推进设施建设。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7ff7a4e0033_19 : Rule :=
  ⟨"未建城镇排水与污水处理设施的区域，", "本分句依上下文确定的适用主体", "", "因地制宜推进设施建设", .duty⟩
theorem rule_e7ff7a4e0033_19 (e : Evidence) :
    review check_e7ff7a4e0033_19 e = outcome check_e7ff7a4e0033_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7ff7a4e0033_19.context = .yes ∧ e.party check_e7ff7a4e0033_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7ff7a4e0033_19.action = .yes ∧ qualification check_e7ff7a4e0033_19 e = .yes :=
  review_iff check_e7ff7a4e0033_19 e
example : tests check_e7ff7a4e0033_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第五条（节选）　各民族应互相信任、互相尊重、互相学习、互相帮助，维护民族团结和社会稳定，严禁制造民族分裂和破坏民族团结的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9ebc8a4e6165_5 : Rule :=
  ⟨"各民族应互相信任、互相尊重、互相学习、互相帮助，维护民族团结和社会稳定，", "本分句依上下文确定的适用主体", "", "制造民族分裂和破坏民族团结的行为", .ban⟩
theorem rule_9ebc8a4e6165_5 (e : Evidence) :
    review check_9ebc8a4e6165_5 e = outcome check_9ebc8a4e6165_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ebc8a4e6165_5.context = .yes ∧ e.party check_9ebc8a4e6165_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ebc8a4e6165_5.action = .yes ∧ qualification check_9ebc8a4e6165_5 e = .yes :=
  review_iff check_9ebc8a4e6165_5 e
example : tests check_9ebc8a4e6165_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第二十一条（节选）　同时，县级以上土地管理部门应当根据土地管理规定给予处罚。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4c6156388635_21 : Rule :=
  ⟨"同时", "县级以上土地管理部门", "", "根据土地管理规定给予处罚", .duty⟩
theorem rule_4c6156388635_21 (e : Evidence) :
    review check_4c6156388635_21 e = outcome check_4c6156388635_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c6156388635_21.context = .yes ∧ e.party check_4c6156388635_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c6156388635_21.action = .yes ∧ qualification check_4c6156388635_21 e = .yes :=
  review_iff check_4c6156388635_21 e
example : tests check_4c6156388635_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
