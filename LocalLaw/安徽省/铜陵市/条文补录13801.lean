import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第二十七条（节选）　企业事业单位和其他生产经营者生产作业活动产生的扬尘造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，生态环境行政主管部门和其他负有扬尘污染防治监督管理职责的部门，可以对有关设施、设备、物品依法采取查封、扣押等行政强制措施。
适用语境与选择办理
-/
def check_94eb813a40e6_27 : Rule :=
  ⟨"企业事业单位和其他生产经营者生产作业活动产生的扬尘造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，生态环境行政主管部门和其他负有扬尘污染防治监督管理职责的部门", "企业事业单位和其他生产经营者生产作业活动产生的扬尘造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，生态环境行政主管部门和其他负有扬尘污染防治监督管理职责的部门", "", "对有关设施、设备、物品依法采取查封、扣押等行政强制措施", .choice⟩
theorem rule_94eb813a40e6_27 (e : Evidence) :
    review check_94eb813a40e6_27 e = outcome check_94eb813a40e6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_94eb813a40e6_27.context = .yes ∧ e.party check_94eb813a40e6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94eb813a40e6_27.action = .yes ∧ qualification check_94eb813a40e6_27 e = .yes :=
  review_iff check_94eb813a40e6_27 e
example : tests check_94eb813a40e6_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第八条（节选）　本市在用的机动车和非道路移动机械排放大气污染物不得超过本市执行的排放标准。
适用语境与禁止行为
-/
def check_d9ed3b481b33_8 : Rule :=
  ⟨"本市在用的机动车和非道路移动机械排放大气污染物", "本市在用的机动车和非道路移动机械排放大气污染物", "", "超过本市执行的排放标准", .ban⟩
theorem rule_d9ed3b481b33_8 (e : Evidence) :
    review check_d9ed3b481b33_8 e = outcome check_d9ed3b481b33_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ed3b481b33_8.context = .yes ∧ e.party check_d9ed3b481b33_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ed3b481b33_8.action = .yes ∧ qualification check_d9ed3b481b33_8 e = .yes :=
  review_iff check_d9ed3b481b33_8 e
example : tests check_d9ed3b481b33_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《铜陵市燃放经营烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d
原文节选
第十一条（节选）　村（居）民委员会、业主委员会或者物业服务企业应当遵守本规定，组织属地管理或者责任范围内的居民、单位以及宾馆、酒店等服务企业制定公约，诚信自律。
适用语境与履行义务
-/
def check_349555d1f05d_11 : Rule :=
  ⟨"村（居）民委员会、业主委员会或者物业服务企业", "村（居）民委员会、业主委员会或者物业服务企业", "", "遵守本规定，组织属地管理或者责任范围内的居民、单位以及宾馆、酒店等服务企业制定公约，诚信自律", .duty⟩
theorem rule_349555d1f05d_11 (e : Evidence) :
    review check_349555d1f05d_11 e = outcome check_349555d1f05d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_349555d1f05d_11.context = .yes ∧ e.party check_349555d1f05d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_349555d1f05d_11.action = .yes ∧ qualification check_349555d1f05d_11 e = .yes :=
  review_iff check_349555d1f05d_11 e
example : tests check_349555d1f05d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
