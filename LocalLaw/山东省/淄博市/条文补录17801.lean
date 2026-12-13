import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第十二条（节选）　养犬人应当依法养犬、文明养犬，遵守有关法律、法规，尊重社会公德，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6b7c0005acd7_12 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "依法", "养犬、文明养犬，遵守有关法律、法规，尊重社会公德", .duty⟩
theorem rule_6b7c0005acd7_12 (e : Evidence) :
    review check_6b7c0005acd7_12 e = outcome check_6b7c0005acd7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b7c0005acd7_12.context = .yes ∧ e.party check_6b7c0005acd7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b7c0005acd7_12.action = .yes ∧ qualification check_6b7c0005acd7_12 e = .yes :=
  review_iff check_6b7c0005acd7_12 e
example : tests check_6b7c0005acd7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第四十条（节选）　城乡建设档案管理工作人员和查阅人应当遵守保密制度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_acc2d22a4989_40 : Rule :=
  ⟨"城乡建设档案管理工作人员和查阅人", "本分句依上下文确定的适用主体", "", "遵守保密制度", .duty⟩
theorem rule_acc2d22a4989_40 (e : Evidence) :
    review check_acc2d22a4989_40 e = outcome check_acc2d22a4989_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc2d22a4989_40.context = .yes ∧ e.party check_acc2d22a4989_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc2d22a4989_40.action = .yes ∧ qualification check_acc2d22a4989_40 e = .yes :=
  review_iff check_acc2d22a4989_40 e
example : tests check_acc2d22a4989_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十三条（节选）　设置牌匾时，应当使用准确规范的文字，与市容景观和周围环境相协调，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c37f3c31ecf_23 : Rule :=
  ⟨"设置牌匾时，", "本分句依上下文确定的适用主体", "", "使用准确规范的文字，与市容景观和周围环境相协调", .duty⟩
theorem rule_1c37f3c31ecf_23 (e : Evidence) :
    review check_1c37f3c31ecf_23 e = outcome check_1c37f3c31ecf_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c37f3c31ecf_23.context = .yes ∧ e.party check_1c37f3c31ecf_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c37f3c31ecf_23.action = .yes ∧ qualification check_1c37f3c31ecf_23 e = .yes :=
  review_iff check_1c37f3c31ecf_23 e
example : tests check_1c37f3c31ecf_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第八条（节选）　标志牌应当标明封山育林区的界限、封育时间、管护规定等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bba5986f57b5_8 : Rule :=
  ⟨"标志牌", "本分句依上下文确定的适用主体", "", "标明封山育林区的界限、封育时间、管护规定等", .duty⟩
theorem rule_bba5986f57b5_8 (e : Evidence) :
    review check_bba5986f57b5_8 e = outcome check_bba5986f57b5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bba5986f57b5_8.context = .yes ∧ e.party check_bba5986f57b5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bba5986f57b5_8.action = .yes ∧ qualification check_bba5986f57b5_8 e = .yes :=
  review_iff check_bba5986f57b5_8 e
example : tests check_bba5986f57b5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第十八条（节选）　从事生猪产品销售、加工的单位和个人以及饭店、宾馆、集体伙食单位，销售或者使用的生猪产品应当是定点屠宰厂（场）屠宰的生猪产品进入市场销售的生猪产品，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6c90f1998add_18 : Rule :=
  ⟨"从事生猪产品销售、加工的单位和个人以及饭店、宾馆、集体伙食单位", "销售或者使用的生猪产品", "", "是定点屠宰厂（场）屠宰的生猪产品进入市场销售的生猪产品", .duty⟩
theorem rule_6c90f1998add_18 (e : Evidence) :
    review check_6c90f1998add_18 e = outcome check_6c90f1998add_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c90f1998add_18.context = .yes ∧ e.party check_6c90f1998add_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c90f1998add_18.action = .yes ∧ qualification check_6c90f1998add_18 e = .yes :=
  review_iff check_6c90f1998add_18 e
example : tests check_6c90f1998add_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第四十三条（节选）　矛盾纠纷预防化解工作人员应当遵守数据安全、个人信息保护、保密管理等相关法律法规要求，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_20d9fd2edc59_43 : Rule :=
  ⟨"本条适用范围与共同条件", "矛盾纠纷预防化解工作人员", "", "遵守数据安全、个人信息保护、保密管理等相关法律法规要求", .duty⟩
theorem rule_20d9fd2edc59_43 (e : Evidence) :
    review check_20d9fd2edc59_43 e = outcome check_20d9fd2edc59_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_20d9fd2edc59_43.context = .yes ∧ e.party check_20d9fd2edc59_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20d9fd2edc59_43.action = .yes ∧ qualification check_20d9fd2edc59_43 e = .yes :=
  review_iff check_20d9fd2edc59_43 e
example : tests check_20d9fd2edc59_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
