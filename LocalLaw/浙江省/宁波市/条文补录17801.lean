import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第十四条（节选）　物业管理区域内规划用于停放机动车的车位、车库不能满足业主、物业使用人需要的，经业主大会决定，可以按照有关规定占用业主共有的道路或者其他场地设置停车泊位，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b4d71d310d83_14 : Rule :=
  ⟨"物业管理区域内规划用于停放机动车的车位、车库不能满足业主、物业使用人需要的，经业主大会决定，", "本分句依上下文确定的适用主体", "", "按照有关规定占用业主共有的道路或者其他场地设置停车泊位", .choice⟩
theorem rule_b4d71d310d83_14 (e : Evidence) :
    review check_b4d71d310d83_14 e = outcome check_b4d71d310d83_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d71d310d83_14.context = .yes ∧ e.party check_b4d71d310d83_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d71d310d83_14.action = .yes ∧ qualification check_b4d71d310d83_14 e = .yes :=
  review_iff check_b4d71d310d83_14 e
example : tests check_b4d71d310d83_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第十四条（节选）　台湾同胞投资企业可以向境内的金融机构借款，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3009c9eba3c9_14 : Rule :=
  ⟨"本条适用范围与共同条件", "台湾同胞投资企业", "", "向境内的金融机构借款", .choice⟩
theorem rule_3009c9eba3c9_14 (e : Evidence) :
    review check_3009c9eba3c9_14 e = outcome check_3009c9eba3c9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3009c9eba3c9_14.context = .yes ∧ e.party check_3009c9eba3c9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3009c9eba3c9_14.action = .yes ∧ qualification check_3009c9eba3c9_14 e = .yes :=
  review_iff check_3009c9eba3c9_14 e
example : tests check_3009c9eba3c9_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第六十条（节选）　从事房屋建筑工程勘察、设计、施工、监理的单位和房屋装修的企业、个人，受委托进行房屋安全鉴定或者房屋检测、测绘、设计复核的单位，以及物业服务企业、房屋使用安全责任人或者其他责任人违反房屋使用安全法律、法规和本条例行为的不良信息，应当予以公告后纳入相关信用信息数据库。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2106932b6914_60 : Rule :=
  ⟨"从事房屋建筑工程勘察、设计、施工、监理的单位和房屋装修的企业、个人，受委托进行房屋安全鉴定或者房屋检测、测绘、设计复核的单位，以及物业服务企业、房屋使用安全责任人或者其他责任人违反房屋使用安全法律、法规和本条例行为的不良信息，", "本分句依上下文确定的适用主体", "", "予以公告后纳入相关信用信息数据库", .duty⟩
theorem rule_2106932b6914_60 (e : Evidence) :
    review check_2106932b6914_60 e = outcome check_2106932b6914_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_2106932b6914_60.context = .yes ∧ e.party check_2106932b6914_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2106932b6914_60.action = .yes ∧ qualification check_2106932b6914_60 e = .yes :=
  review_iff check_2106932b6914_60 e
example : tests check_2106932b6914_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第十五条（节选）　禁止任何单位和个人生产、销售、使用急性剧毒灭鼠药。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6189c2d16e07_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人生产、销售、使用急性剧毒灭鼠药", .ban⟩
theorem rule_6189c2d16e07_15 (e : Evidence) :
    review check_6189c2d16e07_15 e = outcome check_6189c2d16e07_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6189c2d16e07_15.context = .yes ∧ e.party check_6189c2d16e07_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6189c2d16e07_15.action = .yes ∧ qualification check_6189c2d16e07_15 e = .yes :=
  review_iff check_6189c2d16e07_15 e
example : tests check_6189c2d16e07_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第十四条（节选）　发生自然灾害、重大事故等突发事件，出现需要大量用血的紧急情况，市和区县（市）人民政府可以指定有关单位组织公民应急献血，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_34e2718ac47e_14 : Rule :=
  ⟨"发生自然灾害、重大事故等突发事件，出现需要大量用血的紧急情况", "市和区县（市）人民政府", "", "指定有关单位组织公民应急献血", .choice⟩
theorem rule_34e2718ac47e_14 (e : Evidence) :
    review check_34e2718ac47e_14 e = outcome check_34e2718ac47e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_34e2718ac47e_14.context = .yes ∧ e.party check_34e2718ac47e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34e2718ac47e_14.action = .yes ∧ qualification check_34e2718ac47e_14 e = .yes :=
  review_iff check_34e2718ac47e_14 e
example : tests check_34e2718ac47e_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第十六条（节选）　任何单位和个人不得恶意拨打“120”急救呼叫号码和谎报急救信息。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_459dbc8a5f25_16 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "恶意拨打“120”急救呼叫号码和谎报急救信息", .ban⟩
theorem rule_459dbc8a5f25_16 (e : Evidence) :
    review check_459dbc8a5f25_16 e = outcome check_459dbc8a5f25_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_459dbc8a5f25_16.context = .yes ∧ e.party check_459dbc8a5f25_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_459dbc8a5f25_16.action = .yes ∧ qualification check_459dbc8a5f25_16 e = .yes :=
  review_iff check_459dbc8a5f25_16 e
example : tests check_459dbc8a5f25_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
