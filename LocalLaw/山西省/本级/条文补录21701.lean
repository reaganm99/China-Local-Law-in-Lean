import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十五条（节选）　受主席团委托，大会秘书处可以根据各代表团的审议意见和专题审议的情况，提出关于常务委员会、省人民政府、省高级人民法院、省人民检察院工作报告的决议草案，经主席团会议通过后提交各代表团审议，并提请大会全体会议表决。
局部规范选项与范围
-/
def check_0e2a86c0d302_35 : Rule :=
  ⟨"受主席团委托，大会秘书处", "本分句依上下文确定的适用主体", "", "根据各代表团的审议意见和专题审议的情况，提出关于常务委员会、省人民政府、省高级人民法院、省人民检察院工作报告的决议草案，经主席团会议通过后提交各代表团审议，并提请大会全体会议表决", .choice⟩
theorem rule_0e2a86c0d302_35 (e : Evidence) :
    review check_0e2a86c0d302_35 e = outcome check_0e2a86c0d302_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e2a86c0d302_35.context = .yes ∧ e.party check_0e2a86c0d302_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e2a86c0d302_35.action = .yes ∧ qualification check_0e2a86c0d302_35 e = .yes :=
  review_iff check_0e2a86c0d302_35 e
example : tests check_0e2a86c0d302_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十八条（节选）　科协应对在科学技术工作中做出突出贡献的组织和个人给予表彰和奖励，向各级人民政府和社会各界举荐优秀人才。
局部规范明示行为与前置范围
-/
def check_07071f8c04c6_18 : Rule :=
  ⟨"科协", "本分句依上下文确定的适用主体", "", "对在科学技术工作中做出突出贡献的组织和个人给予表彰和奖励，向各级人民政府和社会各界举荐优秀人才", .duty⟩
theorem rule_07071f8c04c6_18 (e : Evidence) :
    review check_07071f8c04c6_18 e = outcome check_07071f8c04c6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_07071f8c04c6_18.context = .yes ∧ e.party check_07071f8c04c6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07071f8c04c6_18.action = .yes ∧ qualification check_07071f8c04c6_18 e = .yes :=
  review_iff check_07071f8c04c6_18 e
example : tests check_07071f8c04c6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
