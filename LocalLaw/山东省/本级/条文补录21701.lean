import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十五条（节选）　农业院校招收新生时，应对基层农业科技人员、农民技术员适当降低录取分数线。
局部规范明示行为与前置范围
-/
def check_207bebde888f_15 : Rule :=
  ⟨"农业院校招收新生时，", "本分句依上下文确定的适用主体", "", "对基层农业科技人员、农民技术员适当降低录取分数线", .duty⟩
theorem rule_207bebde888f_15 (e : Evidence) :
    review check_207bebde888f_15 e = outcome check_207bebde888f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_207bebde888f_15.context = .yes ∧ e.party check_207bebde888f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_207bebde888f_15.action = .yes ∧ qualification check_207bebde888f_15 e = .yes :=
  review_iff check_207bebde888f_15 e
example : tests check_207bebde888f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十五条（节选）　华侨对依法继承的遗产、接受的遗赠享有占有、使用、收益和处分的权利，任何组织和个人不得侵犯。
局部禁止事项与适用对象
-/
def check_bd37acf5fbc1_15 : Rule :=
  ⟨"华侨对依法继承的遗产、接受的遗赠享有占有、使用、收益和处分的权利", "任何组织和个人", "", "侵犯", .ban⟩
theorem rule_bd37acf5fbc1_15 (e : Evidence) :
    review check_bd37acf5fbc1_15 e = outcome check_bd37acf5fbc1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd37acf5fbc1_15.context = .yes ∧ e.party check_bd37acf5fbc1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd37acf5fbc1_15.action = .yes ∧ qualification check_bd37acf5fbc1_15 e = .yes :=
  review_iff check_bd37acf5fbc1_15 e
example : tests check_bd37acf5fbc1_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第二十一条（节选）　未成年人集中活动的场所，禁止吸烟。
局部禁止事项与适用对象
-/
def check_ed99be269c28_21 : Rule :=
  ⟨"未成年人集中活动的场所，", "本分句依上下文确定的适用主体", "", "吸烟", .ban⟩
theorem rule_ed99be269c28_21 (e : Evidence) :
    review check_ed99be269c28_21 e = outcome check_ed99be269c28_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed99be269c28_21.context = .yes ∧ e.party check_ed99be269c28_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed99be269c28_21.action = .yes ∧ qualification check_ed99be269c28_21 e = .yes :=
  review_iff check_ed99be269c28_21 e
example : tests check_ed99be269c28_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十八条（节选）　对拒不交纳物业服务费的业主，由业主委员会督促其交纳，并可以在物业服务区域内的显著位置予以公示。
局部规范选项与范围
-/
def check_4a45af942e52_48 : Rule :=
  ⟨"对拒不交纳物业服务费的业主，由业主委员会督促其交纳，并", "本分句依上下文确定的适用主体", "", "在物业服务区域内的显著位置予以公示", .choice⟩
theorem rule_4a45af942e52_48 (e : Evidence) :
    review check_4a45af942e52_48 e = outcome check_4a45af942e52_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a45af942e52_48.context = .yes ∧ e.party check_4a45af942e52_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a45af942e52_48.action = .yes ∧ qualification check_4a45af942e52_48 e = .yes :=
  review_iff check_4a45af942e52_48 e
example : tests check_4a45af942e52_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
