import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第十七条（节选）　该遗体或骸骨应当在公墓安葬。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f739e30f605d_17 : Rule :=
  ⟨"该遗体或骸骨", "本分句依上下文确定的适用主体", "", "在公墓安葬", .duty⟩
theorem rule_f739e30f605d_17 (e : Evidence) :
    review check_f739e30f605d_17 e = outcome check_f739e30f605d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f739e30f605d_17.context = .yes ∧ e.party check_f739e30f605d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f739e30f605d_17.action = .yes ∧ qualification check_f739e30f605d_17 e = .yes :=
  review_iff check_f739e30f605d_17 e
example : tests check_f739e30f605d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第二十七条（节选）　禁止在市、县城市道路或公共场所搭设灵堂（棚），开设道场，焚烧花圈、遗物，高音播放或吹奏祭奠乐曲，抛撒丧葬迷信用品；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f739e30f605d_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在市、县城市道路或公共场所搭设灵堂（棚），开设道场，焚烧花圈、遗物，高音播放或吹奏祭奠乐曲，抛撒丧葬迷信用品", .ban⟩
theorem rule_f739e30f605d_27 (e : Evidence) :
    review check_f739e30f605d_27 e = outcome check_f739e30f605d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f739e30f605d_27.context = .yes ∧ e.party check_f739e30f605d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f739e30f605d_27.action = .yes ∧ qualification check_f739e30f605d_27 e = .yes :=
  review_iff check_f739e30f605d_27 e
example : tests check_f739e30f605d_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
