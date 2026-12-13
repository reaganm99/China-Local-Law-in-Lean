import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第三十条（节选）　生产经营单位的生产区域、生活区域、储存区域之间的安全距离以及与周边的安全防护距离，应当符合国家标准或者行业标准。
同一事项的主体范围与履行义务
-/
def check_c565314c7ae0_30 : Rule :=
  ⟨"生产经营单位的生产区域、生活区域、储存区域之间的安全距离以及与周边的安全防护距离", "依原条核实的行为主体或事项", "", "符合国家标准或者行业标准", .duty⟩
theorem rule_c565314c7ae0_30 (e : Evidence) :
    review check_c565314c7ae0_30 e = outcome check_c565314c7ae0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_30.context = .yes ∧ e.party check_c565314c7ae0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_30.action = .yes ∧ qualification check_c565314c7ae0_30 e = .yes :=
  review_iff check_c565314c7ae0_30 e
example : tests check_c565314c7ae0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十五条（节选）　（九）销售处理品、残次品、等外品等商品应当标明而未标明;
同一事项的主体范围与履行义务
-/
def check_eb986fca3ed3_15 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（九）销售处理品、残次品、等外品等商品", "", "标明而未标明", .duty⟩
theorem rule_eb986fca3ed3_15 (e : Evidence) :
    review check_eb986fca3ed3_15 e = outcome check_eb986fca3ed3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb986fca3ed3_15.context = .yes ∧ e.party check_eb986fca3ed3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb986fca3ed3_15.action = .yes ∧ qualification check_eb986fca3ed3_15 e = .yes :=
  review_iff check_eb986fca3ed3_15 e
example : tests check_eb986fca3ed3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第二十五条（节选）　经批准的文物藏品出入库，应当在备案的同时，及时录入文物相关信息。
同一事项的主体范围与履行义务
-/
def check_bc75d3aab00d_25 : Rule :=
  ⟨"经批准的文物藏品出入库", "依原条核实的行为主体或事项", "", "在备案的同时，及时录入文物相关信息", .duty⟩
theorem rule_bc75d3aab00d_25 (e : Evidence) :
    review check_bc75d3aab00d_25 e = outcome check_bc75d3aab00d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc75d3aab00d_25.context = .yes ∧ e.party check_bc75d3aab00d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc75d3aab00d_25.action = .yes ∧ qualification check_bc75d3aab00d_25 e = .yes :=
  review_iff check_bc75d3aab00d_25 e
example : tests check_bc75d3aab00d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第四十二条（节选）　机场飞行区、围界、通道口和排水沟出口应当能够防止动物侵入机场飞行区。
同一事项的主体范围与履行义务
-/
def check_655d09f74285_42 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "机场飞行区、围界、通道口和排水沟出口", "", "能够防止动物侵入机场飞行区", .duty⟩
theorem rule_655d09f74285_42 (e : Evidence) :
    review check_655d09f74285_42 e = outcome check_655d09f74285_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_655d09f74285_42.context = .yes ∧ e.party check_655d09f74285_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655d09f74285_42.action = .yes ∧ qualification check_655d09f74285_42 e = .yes :=
  review_iff check_655d09f74285_42 e
example : tests check_655d09f74285_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六十五条（节选）　消防救援机构、公安派出所可以通过适当方式，向社会公告消防监督检查的结果。
同一事项的主体范围与选择办理
-/
def check_a62c00e7ea04_65 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "消防救援机构、公安派出所", "", "通过适当方式，向社会公告消防监督检查的结果", .choice⟩
theorem rule_a62c00e7ea04_65 (e : Evidence) :
    review check_a62c00e7ea04_65 e = outcome check_a62c00e7ea04_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_a62c00e7ea04_65.context = .yes ∧ e.party check_a62c00e7ea04_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a62c00e7ea04_65.action = .yes ∧ qualification check_a62c00e7ea04_65 e = .yes :=
  review_iff check_a62c00e7ea04_65 e
example : tests check_a62c00e7ea04_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
