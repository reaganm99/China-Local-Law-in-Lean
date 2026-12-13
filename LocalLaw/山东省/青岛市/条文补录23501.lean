import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二十七条（节选）　（二）对地下管线进行日常巡查和定期维护，做好巡查和维护记录，发现地下管线破损、老化、缺失的应当及时修复；
同一事项的主体范围与履行义务
-/
def check_73108cbece54_27 : Rule :=
  ⟨"（二）对地下管线进行日常巡查和定期维护，做好巡查和维护记录，发现地下管线破损、老化、缺失的", "依原条核实的行为主体或事项", "", "及时修复", .duty⟩
theorem rule_73108cbece54_27 (e : Evidence) :
    review check_73108cbece54_27 e = outcome check_73108cbece54_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_73108cbece54_27.context = .yes ∧ e.party check_73108cbece54_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73108cbece54_27.action = .yes ∧ qualification check_73108cbece54_27 e = .yes :=
  review_iff check_73108cbece54_27 e
example : tests check_73108cbece54_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三十条（节选）　（三）启用本级人民政府设置的财政预备费和储备的应急救援物资，必要时可以依法临时征用单位和个人的设施、设备、交通运输工具和场地等；
同一事项的主体范围与选择办理
-/
def check_b8060134f688_30 : Rule :=
  ⟨"（三）启用本级人民政府设置的财政预备费和储备的应急救援物资，必要时", "依原条核实的行为主体或事项", "依法", "临时征用单位和个人的设施、设备、交通运输工具和场地等", .choice⟩
theorem rule_b8060134f688_30 (e : Evidence) :
    review check_b8060134f688_30 e = outcome check_b8060134f688_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8060134f688_30.context = .yes ∧ e.party check_b8060134f688_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8060134f688_30.action = .yes ∧ qualification check_b8060134f688_30 e = .yes :=
  review_iff check_b8060134f688_30 e
example : tests check_b8060134f688_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十三条（节选）　物业服务人应当对物业管理区域内的电梯、消防设施、消防通道等重要设施设备和重点部位加强日常巡查和定期养护，对发现的安全隐患及时进行处理并设置警示标志；
同一事项的主体范围与履行义务
-/
def check_8eaa158c8689_73 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "物业服务人", "", "对物业管理区域内的电梯、消防设施、消防通道等重要设施设备和重点部位加强日常巡查和定期养护，对发现的安全隐患及时进行处理并设置警示标志", .duty⟩
theorem rule_8eaa158c8689_73 (e : Evidence) :
    review check_8eaa158c8689_73 e = outcome check_8eaa158c8689_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eaa158c8689_73.context = .yes ∧ e.party check_8eaa158c8689_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eaa158c8689_73.action = .yes ∧ qualification check_8eaa158c8689_73 e = .yes :=
  review_iff check_8eaa158c8689_73 e
example : tests check_8eaa158c8689_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第十六条（节选）　(二)不得投掷危及人身安全的物品；
同一事项的主体范围与禁止行为
-/
def check_17611a428358_16 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "(二)", "", "投掷危及人身安全的物品", .ban⟩
theorem rule_17611a428358_16 (e : Evidence) :
    review check_17611a428358_16 e = outcome check_17611a428358_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_17611a428358_16.context = .yes ∧ e.party check_17611a428358_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17611a428358_16.action = .yes ∧ qualification check_17611a428358_16 e = .yes :=
  review_iff check_17611a428358_16 e
example : tests check_17611a428358_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
