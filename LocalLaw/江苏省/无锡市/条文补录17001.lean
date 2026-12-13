import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十二条（节选）　工业和信息化、公安、交通运输、农业农村、市场监管等部门应当按照职责，对车辆生产、销售、改装、维修企业和货运车辆、农业机械实施监督检查，依法查处生产、销售不符合国家安全技术标准、行业标准车辆和非法改装、拼装车辆等违法行为。
同一主体整组行为的履行义务
-/
def check_583625fa1c80_52 : Rule :=
  ⟨"本条适用范围与共同条件", "工业和信息化、公安、交通运输、农业农村、市场监管等部门", "", "按照职责，对车辆生产、销售、改装、维修企业和货运车辆、农业机械实施监督检查，依法查处生产、销售不符合国家安全技术标准、行业标准车辆和非法改装、拼装车辆等违法行为", .duty⟩
theorem rule_583625fa1c80_52 (e : Evidence) :
    review check_583625fa1c80_52 e = outcome check_583625fa1c80_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_583625fa1c80_52.context = .yes ∧ e.party check_583625fa1c80_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_583625fa1c80_52.action = .yes ∧ qualification check_583625fa1c80_52 e = .yes :=
  review_iff check_583625fa1c80_52 e
example : tests check_583625fa1c80_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四十四条（节选）　化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场（危险废物填埋场）、垃圾填埋场等的运营、管理单位，应当按照规定开展地下水水质监测，保存原始监测记录，采取防渗漏等措施，防止地下水污染。
同一主体整组行为的履行义务
-/
def check_163d6b0a7b41_44 : Rule :=
  ⟨"本条适用范围与共同条件", "化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场（危险废物填埋场）、垃圾填埋场等的运营、管理单位", "", "按照规定开展地下水水质监测，保存原始监测记录，采取防渗漏等措施，防止地下水污染", .duty⟩
theorem rule_163d6b0a7b41_44 (e : Evidence) :
    review check_163d6b0a7b41_44 e = outcome check_163d6b0a7b41_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_163d6b0a7b41_44.context = .yes ∧ e.party check_163d6b0a7b41_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_163d6b0a7b41_44.action = .yes ∧ qualification check_163d6b0a7b41_44 e = .yes :=
  review_iff check_163d6b0a7b41_44 e
example : tests check_163d6b0a7b41_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第二十八条（节选）　电梯存在严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的，电梯使用单位应当依法履行报废义务，采取必要措施消除电梯使用功能，并向原登记的市场监督管理部门办理使用登记证书注销手续。
同一主体整组行为的履行义务
-/
def check_899c1a097606_28 : Rule :=
  ⟨"电梯存在严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的", "电梯使用单位", "", "依法履行报废义务，采取必要措施消除电梯使用功能，并向原登记的市场监督管理部门办理使用登记证书注销手续", .duty⟩
theorem rule_899c1a097606_28 (e : Evidence) :
    review check_899c1a097606_28 e = outcome check_899c1a097606_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_899c1a097606_28.context = .yes ∧ e.party check_899c1a097606_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_899c1a097606_28.action = .yes ∧ qualification check_899c1a097606_28 e = .yes :=
  review_iff check_899c1a097606_28 e
example : tests check_899c1a097606_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第八条（节选）　各级人民政府、街道办事处应当培育和引导禁毒志愿者、禁毒志愿者服务组织和其他社会组织参与社区戒毒康复工作。
同一主体整组行为的履行义务
-/
def check_53e35a4c877b_8 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府、街道办事处", "", "培育和引导禁毒志愿者、禁毒志愿者服务组织和其他社会组织参与社区戒毒康复工作", .duty⟩
theorem rule_53e35a4c877b_8 (e : Evidence) :
    review check_53e35a4c877b_8 e = outcome check_53e35a4c877b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e35a4c877b_8.context = .yes ∧ e.party check_53e35a4c877b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e35a4c877b_8.action = .yes ∧ qualification check_53e35a4c877b_8 e = .yes :=
  review_iff check_53e35a4c877b_8 e
example : tests check_53e35a4c877b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
