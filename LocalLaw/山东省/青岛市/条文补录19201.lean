import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十条（节选）　房产出租单位，要按规定期限完成维修任务，若超过期限，承租人有要求出租单位经济补偿的权利，
明文权利的行使记录
-/
def check_4b8f453a6c21_30 : Rule :=
  ⟨"房产出租单位，要按规定期限完成维修任务，若超过期限，承租人", "本分句依上下文确定的适用主体", "", "要求出租单位经济补偿", .right⟩
theorem rule_4b8f453a6c21_30 (e : Evidence) :
    review check_4b8f453a6c21_30 e = outcome check_4b8f453a6c21_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b8f453a6c21_30.context = .yes ∧ e.party check_4b8f453a6c21_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b8f453a6c21_30.action = .yes ∧ qualification check_4b8f453a6c21_30 e = .yes :=
  review_iff check_4b8f453a6c21_30 e
example : tests check_4b8f453a6c21_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第三十四条（节选）　向档案馆移交、捐赠档案的单位或个人,对该档案享有优先利用和免费利用的权利。
明文权利的行使记录
-/
def check_51c366a4ef51_34 : Rule :=
  ⟨"本条适用范围与共同条件", "向档案馆移交、捐赠档案的单位或个人,对该档案", "", "优先利用和免费利用", .right⟩
theorem rule_51c366a4ef51_34 (e : Evidence) :
    review check_51c366a4ef51_34 e = outcome check_51c366a4ef51_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c366a4ef51_34.context = .yes ∧ e.party check_51c366a4ef51_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c366a4ef51_34.action = .yes ∧ qualification check_51c366a4ef51_34 e = .yes :=
  review_iff check_51c366a4ef51_34 e
example : tests check_51c366a4ef51_34 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
