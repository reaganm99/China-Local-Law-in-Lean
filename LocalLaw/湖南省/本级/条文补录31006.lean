import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第十五条（节选）　制定城市总体规划，应当依据国家颁布的地震烈度区划图或者地震动参数区划图，将重要建设项目避开地震危险地段和地震活动断裂带。
同一事项的主体范围与履行义务
-/
def check_119536dbe657_15 : Rule :=
  ⟨"制定城市总体规划", "依原条核实的行为主体或事项", "", "依据国家颁布的地震烈度区划图或者地震动参数区划图，将重要建设项目避开地震危险地段和地震活动断裂带", .duty⟩
theorem rule_119536dbe657_15 (e : Evidence) :
    review check_119536dbe657_15 e = outcome check_119536dbe657_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_119536dbe657_15.context = .yes ∧ e.party check_119536dbe657_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_119536dbe657_15.action = .yes ∧ qualification check_119536dbe657_15 e = .yes :=
  review_iff check_119536dbe657_15 e
example : tests check_119536dbe657_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第二十一条（节选）　破坏性地震临震预报发布后，省人民政府可以宣布所预报的区域进入临震应急期，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_119536dbe657_21 : Rule :=
  ⟨"破坏性地震临震预报发布后", "省人民政府", "", "宣布所预报的区域进入临震应急期", .choice⟩
theorem rule_119536dbe657_21 (e : Evidence) :
    review check_119536dbe657_21 e = outcome check_119536dbe657_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_119536dbe657_21.context = .yes ∧ e.party check_119536dbe657_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_119536dbe657_21.action = .yes ∧ qualification check_119536dbe657_21 e = .yes :=
  review_iff check_119536dbe657_21 e
example : tests check_119536dbe657_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
