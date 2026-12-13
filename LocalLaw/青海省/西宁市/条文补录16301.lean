import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十二条（节选）　直接用于绿化生产服务的设施包括：（一）培育、生产种子、苗木的设施；（二）贮存种子、苗木、木材的设施；
按引导语核对前两项的归属
-/
def check_313ea1f1c963_12 : Rule :=
  ⟨"直接用于绿化生产服务的设施包括", .member, "培育、生产种子、苗木的设施", "贮存种子、苗木、木材的设施"⟩
theorem rule_313ea1f1c963_12 (e : Evidence) (i : Position) :
    review check_313ea1f1c963_12 e i = .listed ↔
    e.applies check_313ea1f1c963_12 i (words check_313ea1f1c963_12 i) = .yes ∧
    e.fact check_313ea1f1c963_12 i (words check_313ea1f1c963_12 i) = .yes :=
  positive_iff check_313ea1f1c963_12 e i
example : tests check_313ea1f1c963_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十八条（节选）　任何单位和个人不得从事下列损害供水设施或者影响供水设施使用功能的行为：（一）擅自将自建供水管网与城市公共供水管网连接；（二）擅自在供水管道安装水泵等取水设备；
按引导语核对前两项禁止事项
-/
def check_a9b90ffd6e59_18 : Rule :=
  ⟨"任何单位和个人不得从事下列损害供水设施或者影响供水设施使用功能的行为", .ban, "擅自将自建供水管网与城市公共供水管网连接", "擅自在供水管道安装水泵等取水设备"⟩
theorem rule_a9b90ffd6e59_18 (e : Evidence) (i : Position) :
    review check_a9b90ffd6e59_18 e i = .prohibited ↔
    e.applies check_a9b90ffd6e59_18 i (words check_a9b90ffd6e59_18 i) = .yes ∧
    e.fact check_a9b90ffd6e59_18 i (words check_a9b90ffd6e59_18 i) = .yes :=
  positive_iff check_a9b90ffd6e59_18 e i
example : tests check_a9b90ffd6e59_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第二十六条（节选）　管廊安全保护范围内禁止从事下列影响管廊及管线安全运行的行为：（一）损坏、擅自占用管廊；（二）擅自进入管廊；
按引导语核对前两项禁止事项
-/
def check_fc1a75d9e9cf_26 : Rule :=
  ⟨"管廊安全保护范围内禁止从事下列影响管廊及管线安全运行的行为", .ban, "损坏、擅自占用管廊", "擅自进入管廊"⟩
theorem rule_fc1a75d9e9cf_26 (e : Evidence) (i : Position) :
    review check_fc1a75d9e9cf_26 e i = .prohibited ↔
    e.applies check_fc1a75d9e9cf_26 i (words check_fc1a75d9e9cf_26 i) = .yes ∧
    e.fact check_fc1a75d9e9cf_26 i (words check_fc1a75d9e9cf_26 i) = .yes :=
  positive_iff check_fc1a75d9e9cf_26 e i
example : tests check_fc1a75d9e9cf_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第九条（节选）　土地使用权出让或者划拨前，市、县人民政府自然资源规划和住房保障房产主管部门应当对下列事项提出书面意见，作为土地使用权出让或者划拨的依据之一：（一）房地产开发项目的性质、规模和开发期限；（二）城市规划设计条件；
按引导语核对前两项的归属
-/
def check_9fb75a0608cc_9 : Rule :=
  ⟨"土地使用权出让或者划拨前，市、县人民政府自然资源规划和住房保障房产主管部门应当对下列事项提出书面意见，作为土地使用权出让或者划拨的依据之一", .member, "房地产开发项目的性质、规模和开发期限", "城市规划设计条件"⟩
theorem rule_9fb75a0608cc_9 (e : Evidence) (i : Position) :
    review check_9fb75a0608cc_9 e i = .listed ↔
    e.applies check_9fb75a0608cc_9 i (words check_9fb75a0608cc_9 i) = .yes ∧
    e.fact check_9fb75a0608cc_9 i (words check_9fb75a0608cc_9 i) = .yes :=
  positive_iff check_9fb75a0608cc_9 e i
example : tests check_9fb75a0608cc_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第七条（节选）　生产经营单位应当建立健全和实施下列安全生产规章制度：（一）全员安全生产责任制度；（二）安全生产会议制度；
按引导语核对前两项的归属
-/
def check_19e1887cc19d_7 : Rule :=
  ⟨"生产经营单位应当建立健全和实施下列安全生产规章制度", .member, "全员安全生产责任制度", "安全生产会议制度"⟩
theorem rule_19e1887cc19d_7 (e : Evidence) (i : Position) :
    review check_19e1887cc19d_7 e i = .listed ↔
    e.applies check_19e1887cc19d_7 i (words check_19e1887cc19d_7 i) = .yes ∧
    e.fact check_19e1887cc19d_7 i (words check_19e1887cc19d_7 i) = .yes :=
  positive_iff check_19e1887cc19d_7 e i
example : tests check_19e1887cc19d_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十一条（节选）　爱护公共环境卫生，遵守下列规定：（一）主动减少日常生活废弃物对环境造成的损害，按照规定对生活垃圾进行分类投放；（二）不得随地吐痰、便溺；
按引导语核对前两项的归属
-/
def check_c36ce0762149_11 : Rule :=
  ⟨"爱护公共环境卫生，遵守下列规定", .member, "主动减少日常生活废弃物对环境造成的损害，按照规定对生活垃圾进行分类投放", "不得随地吐痰、便溺"⟩
theorem rule_c36ce0762149_11 (e : Evidence) (i : Position) :
    review check_c36ce0762149_11 e i = .listed ↔
    e.applies check_c36ce0762149_11 i (words check_c36ce0762149_11 i) = .yes ∧
    e.fact check_c36ce0762149_11 i (words check_c36ce0762149_11 i) = .yes :=
  positive_iff check_c36ce0762149_11 e i
example : tests check_c36ce0762149_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第四十五条（节选）　物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定：（一）提供物业服务符合有关规定的标准、规范；（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_0e50ab69a8e7_45 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定", .member, "提供物业服务符合有关规定的标准、规范", "及时向业主、物业使用人告知安全、合理使用物业的注意事项"⟩
theorem rule_0e50ab69a8e7_45 (e : Evidence) (i : Position) :
    review check_0e50ab69a8e7_45 e i = .listed ↔
    e.applies check_0e50ab69a8e7_45 i (words check_0e50ab69a8e7_45 i) = .yes ∧
    e.fact check_0e50ab69a8e7_45 i (words check_0e50ab69a8e7_45 i) = .yes :=
  positive_iff check_0e50ab69a8e7_45 e i
example : tests check_0e50ab69a8e7_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
