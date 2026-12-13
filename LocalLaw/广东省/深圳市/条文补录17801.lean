import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三十九条（节选）　按照前款规定，学生在非教育教学时间段内留校或者入校的，应当遵守有关管理规定。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_63f3a9233628_39 : Rule :=
  ⟨"按照前款规定，学生在非教育教学时间段内留校或者入校的，", "本分句依上下文确定的适用主体", "", "遵守有关管理规定", .duty⟩
theorem rule_63f3a9233628_39 (e : Evidence) :
    review check_63f3a9233628_39 e = outcome check_63f3a9233628_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_63f3a9233628_39.context = .yes ∧ e.party check_63f3a9233628_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63f3a9233628_39.action = .yes ∧ qualification check_63f3a9233628_39 e = .yes :=
  review_iff check_63f3a9233628_39 e
example : tests check_63f3a9233628_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第三十一条（节选）　委托有专业资质的单位进行前款作业的，应当与该单位签订安全生产管理协议，并在协议中明确各自的安全生产职责。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_622b7411ad0a_31 : Rule :=
  ⟨"委托有专业资质的单位进行前款作业的，", "本分句依上下文确定的适用主体", "", "与该单位签订安全生产管理协议，并在协议中明确各自的安全生产职责", .duty⟩
theorem rule_622b7411ad0a_31 (e : Evidence) :
    review check_622b7411ad0a_31 e = outcome check_622b7411ad0a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_622b7411ad0a_31.context = .yes ∧ e.party check_622b7411ad0a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_622b7411ad0a_31.action = .yes ∧ qualification check_622b7411ad0a_31 e = .yes :=
  review_iff check_622b7411ad0a_31 e
example : tests check_622b7411ad0a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四十八条（节选）　其他生产经营单位和提供公共服务单位应当制定事故应急预案，并指定专、兼职的应急救援人员，或者与周边应急救援组织签订应急救援协议，负责应急预案的实施。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_622b7411ad0a_48 : Rule :=
  ⟨"本条适用范围与共同条件", "其他生产经营单位和提供公共服务单位", "", "制定事故应急预案，并指定专、兼职的应急救援人员，或者与周边应急救援组织签订应急救援协议，负责应急预案的实施", .duty⟩
theorem rule_622b7411ad0a_48 (e : Evidence) :
    review check_622b7411ad0a_48 e = outcome check_622b7411ad0a_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_622b7411ad0a_48.context = .yes ∧ e.party check_622b7411ad0a_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_622b7411ad0a_48.action = .yes ∧ qualification check_622b7411ad0a_48 e = .yes :=
  review_iff check_622b7411ad0a_48 e
example : tests check_622b7411ad0a_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
