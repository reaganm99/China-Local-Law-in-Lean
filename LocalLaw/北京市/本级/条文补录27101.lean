import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十二条（节选）　临时警戒线未经人民警察许可，任何人不得逾越。
整句前提与禁止行为
-/
def check_9b2965b41970_12 : Rule :=
  ⟨"临时警戒线未经人民警察许可", "任何人", "", "逾越", .ban⟩
theorem rule_9b2965b41970_12 (e : Evidence) :
    review check_9b2965b41970_12 e = outcome check_9b2965b41970_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b2965b41970_12.context = .yes ∧ e.party check_9b2965b41970_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b2965b41970_12.action = .yes ∧ qualification check_9b2965b41970_12 e = .yes :=
  review_iff check_9b2965b41970_12 e
example : tests check_9b2965b41970_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第三十二条（节选）　对拒不履行献血动员组织义务的单位，市卫生健康部门可以进行约谈，督促其整改。
整句前提与选择办理
-/
def check_04091771d681_32 : Rule :=
  ⟨"对拒不履行献血动员组织义务的单位", "市卫生健康部门", "", "进行约谈，督促其整改", .choice⟩
theorem rule_04091771d681_32 (e : Evidence) :
    review check_04091771d681_32 e = outcome check_04091771d681_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_04091771d681_32.context = .yes ∧ e.party check_04091771d681_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04091771d681_32.action = .yes ∧ qualification check_04091771d681_32 e = .yes :=
  review_iff check_04091771d681_32 e
example : tests check_04091771d681_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第十四条（节选）　新参加工作和临时参加工作的人员必须进行健康检查，方可上岗。
整句前提与履行义务
-/
def check_9760137ced04_14 : Rule :=
  ⟨"新参加工作和临时参加工作的人员", "新参加工作和临时参加工作的人员", "", "进行健康检查，方可上岗", .duty⟩
theorem rule_9760137ced04_14 (e : Evidence) :
    review check_9760137ced04_14 e = outcome check_9760137ced04_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9760137ced04_14.context = .yes ∧ e.party check_9760137ced04_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9760137ced04_14.action = .yes ∧ qualification check_9760137ced04_14 e = .yes :=
  review_iff check_9760137ced04_14 e
example : tests check_9760137ced04_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第三十八条（节选）　自动驾驶汽车生产、车联网软件提供、通信运营等相关企业应当依法落实网络安全等级保护制度，建立网络安全风险管控机制，制定网络安全事件应急预案，按照有关规定及时优化升级自动驾驶系统软件，依法落实网络安全相关管理要求。
整句前提与履行义务
-/
def check_ef82b6b0f7fb_38 : Rule :=
  ⟨"自动驾驶汽车生产、车联网软件提供、通信运营等相关企业", "自动驾驶汽车生产、车联网软件提供、通信运营等相关企业", "依法", "落实网络安全等级保护制度，建立网络安全风险管控机制，制定网络安全事件应急预案，按照有关规定及时优化升级自动驾驶系统软件，依法落实网络安全相关管理要求", .duty⟩
theorem rule_ef82b6b0f7fb_38 (e : Evidence) :
    review check_ef82b6b0f7fb_38 e = outcome check_ef82b6b0f7fb_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef82b6b0f7fb_38.context = .yes ∧ e.party check_ef82b6b0f7fb_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef82b6b0f7fb_38.action = .yes ∧ qualification check_ef82b6b0f7fb_38 e = .yes :=
  review_iff check_ef82b6b0f7fb_38 e
example : tests check_ef82b6b0f7fb_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
