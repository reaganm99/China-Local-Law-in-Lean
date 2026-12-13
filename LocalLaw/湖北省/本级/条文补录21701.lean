import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第二十条（节选）　承包合同、土地承包经营权证登记薄、土地承包经营权证记载的事项应当一致；
局部规范明示行为与前置范围
-/
def check_5f82e110aae9_20 : Rule :=
  ⟨"本条适用范围与共同条件", "承包合同、土地承包经营权证登记薄、土地承包经营权证记载的事项", "", "一致", .duty⟩
theorem rule_5f82e110aae9_20 (e : Evidence) :
    review check_5f82e110aae9_20 e = outcome check_5f82e110aae9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f82e110aae9_20.context = .yes ∧ e.party check_5f82e110aae9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f82e110aae9_20.action = .yes ∧ qualification check_5f82e110aae9_20 e = .yes :=
  review_iff check_5f82e110aae9_20 e
example : tests check_5f82e110aae9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十四条（节选）　华侨对继承或者接受遗赠和赠与获得的财产，依法享有占有、使用、收益和处分的权利，任何组织和个人不得侵犯。
局部禁止事项与适用对象
-/
def check_e4b29cf23f13_14 : Rule :=
  ⟨"华侨对继承或者接受遗赠和赠与获得的财产，依法享有占有、使用、收益和处分的权利", "任何组织和个人", "", "侵犯", .ban⟩
theorem rule_e4b29cf23f13_14 (e : Evidence) :
    review check_e4b29cf23f13_14 e = outcome check_e4b29cf23f13_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4b29cf23f13_14.context = .yes ∧ e.party check_e4b29cf23f13_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4b29cf23f13_14.action = .yes ∧ qualification check_e4b29cf23f13_14 e = .yes :=
  review_iff check_e4b29cf23f13_14 e
example : tests check_e4b29cf23f13_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十三条（节选）　志愿者可以自行在志愿服务信息平台注册，或者经本人同意，由其所属的志愿服务组织代为注册，成为注册志愿者。
局部规范选项与范围
-/
def check_2ea001829bc1_13 : Rule :=
  ⟨"志愿者", "本分句依上下文确定的适用主体", "自行", "在志愿服务信息平台注册，或者经本人同意", .choice⟩
theorem rule_2ea001829bc1_13 (e : Evidence) :
    review check_2ea001829bc1_13 e = outcome check_2ea001829bc1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ea001829bc1_13.context = .yes ∧ e.party check_2ea001829bc1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ea001829bc1_13.action = .yes ∧ qualification check_2ea001829bc1_13 e = .yes :=
  review_iff check_2ea001829bc1_13 e
example : tests check_2ea001829bc1_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第二十四条（节选）　生产经营者应当配合。
局部规范明示行为与前置范围
-/
def check_1b3e925060c1_24 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营者", "", "配合", .duty⟩
theorem rule_1b3e925060c1_24 (e : Evidence) :
    review check_1b3e925060c1_24 e = outcome check_1b3e925060c1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b3e925060c1_24.context = .yes ∧ e.party check_1b3e925060c1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b3e925060c1_24.action = .yes ∧ qualification check_1b3e925060c1_24 e = .yes :=
  review_iff check_1b3e925060c1_24 e
example : tests check_1b3e925060c1_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十七条（节选）　对非自然保护区的珍稀野生动物植物和有特殊保护价值的树木以及林木良种资源，应采取必要的保护性措施。
局部规范明示行为与前置范围
-/
def check_f689939c800a_17 : Rule :=
  ⟨"对非自然保护区的珍稀野生动物植物和有特殊保护价值的树木以及林木良种资源，", "本分句依上下文确定的适用主体", "", "采取必要的保护性措施", .duty⟩
theorem rule_f689939c800a_17 (e : Evidence) :
    review check_f689939c800a_17 e = outcome check_f689939c800a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f689939c800a_17.context = .yes ∧ e.party check_f689939c800a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f689939c800a_17.action = .yes ∧ qualification check_f689939c800a_17 e = .yes :=
  review_iff check_f689939c800a_17 e
example : tests check_f689939c800a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
