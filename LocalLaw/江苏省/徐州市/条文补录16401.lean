import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第九条（节选）　原已建设的，应当按照风景区规划进行改造或者限期迁出。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1cd05361d3a9_9 : Rule :=
  ⟨"原已建设的，", "本分句依上下文确定的适用主体", "", "按照风景区规划进行改造或者限期迁出", .duty⟩
theorem rule_1cd05361d3a9_9 (e : Evidence) :
    review check_1cd05361d3a9_9 e = outcome check_1cd05361d3a9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd05361d3a9_9.context = .yes ∧ e.party check_1cd05361d3a9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd05361d3a9_9.action = .yes ∧ qualification check_1cd05361d3a9_9 e = .yes :=
  review_iff check_1cd05361d3a9_9 e
example : tests check_1cd05361d3a9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第十九条（节选）　公安、交通等部门应当为跨区作业提供通行便利和服务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_98023ace6ed6_19 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、交通等部门", "", "为跨区作业提供通行便利和服务", .duty⟩
theorem rule_98023ace6ed6_19 (e : Evidence) :
    review check_98023ace6ed6_19 e = outcome check_98023ace6ed6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_98023ace6ed6_19.context = .yes ∧ e.party check_98023ace6ed6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98023ace6ed6_19.action = .yes ∧ qualification check_98023ace6ed6_19 e = .yes :=
  review_iff check_98023ace6ed6_19 e
example : tests check_98023ace6ed6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十五条（节选）　本市落实国家关于人工智能大模型数据安全风险评估、安全审计等相关规定，推动人工智能大模型数据来源的合法性核验，禁止使用未依法取得授权或者超出授权范围的训练数据。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bbd1aecc70a7_45 : Rule :=
  ⟨"本市落实国家关于人工智能大模型数据安全风险评估、安全审计等相关规定，推动人工智能大模型数据来源的合法性核验，", "本分句依上下文确定的适用主体", "", "使用未依法取得授权或者超出授权范围的训练数据", .ban⟩
theorem rule_bbd1aecc70a7_45 (e : Evidence) :
    review check_bbd1aecc70a7_45 e = outcome check_bbd1aecc70a7_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbd1aecc70a7_45.context = .yes ∧ e.party check_bbd1aecc70a7_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbd1aecc70a7_45.action = .yes ∧ qualification check_bbd1aecc70a7_45 e = .yes :=
  review_iff check_bbd1aecc70a7_45 e
example : tests check_bbd1aecc70a7_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第四十条（节选）　未经消防救援机构同意，任何人不得擅自进入火灾现场，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87418de26d2b_40 : Rule :=
  ⟨"未经消防救援机构同意，任何人", "本分句依上下文确定的适用主体", "", "擅自进入火灾现场", .ban⟩
theorem rule_87418de26d2b_40 (e : Evidence) :
    review check_87418de26d2b_40 e = outcome check_87418de26d2b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_87418de26d2b_40.context = .yes ∧ e.party check_87418de26d2b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87418de26d2b_40.action = .yes ∧ qualification check_87418de26d2b_40 e = .yes :=
  review_iff check_87418de26d2b_40 e
example : tests check_87418de26d2b_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第十一条（节选）　养殖规模、品种和密度，应当符合水生态环境保护规划和骆马湖有关养殖水域滩涂规划。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1933e621584d_11 : Rule :=
  ⟨"养殖规模、品种和密度，", "本分句依上下文确定的适用主体", "", "符合水生态环境保护规划和骆马湖有关养殖水域滩涂规划", .duty⟩
theorem rule_1933e621584d_11 (e : Evidence) :
    review check_1933e621584d_11 e = outcome check_1933e621584d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1933e621584d_11.context = .yes ∧ e.party check_1933e621584d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1933e621584d_11.action = .yes ∧ qualification check_1933e621584d_11 e = .yes :=
  review_iff check_1933e621584d_11 e
example : tests check_1933e621584d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
