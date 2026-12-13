import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第二十二条（节选）　市、县级人民政府及其有关部门应当指导农业生产经营者合理施用农药、化肥等农业投入品，科学处置农用薄膜、农药和化肥包装物等农业生产废弃物;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cbef9b900c60_22 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级人民政府及其有关部门", "", "指导农业生产经营者合理施用农药、化肥等农业投入品，科学处置农用薄膜、农药和化肥包装物等农业生产废弃物", .duty⟩
theorem rule_cbef9b900c60_22 (e : Evidence) :
    review check_cbef9b900c60_22 e = outcome check_cbef9b900c60_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbef9b900c60_22.context = .yes ∧ e.party check_cbef9b900c60_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbef9b900c60_22.action = .yes ∧ qualification check_cbef9b900c60_22 e = .yes :=
  review_iff check_cbef9b900c60_22 e
example : tests check_cbef9b900c60_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第十六条（节选）　禁止利用道路、桥梁及公共场地摆放物品，或者利用临街建筑物、构筑物和公共场所电杆、护栏、路牌、树木等挂载物品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7241e41a0088_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用道路、桥梁及公共场地摆放物品，或者利用临街建筑物、构筑物和公共场所电杆、护栏、路牌、树木等挂载物品", .ban⟩
theorem rule_7241e41a0088_16 (e : Evidence) :
    review check_7241e41a0088_16 e = outcome check_7241e41a0088_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7241e41a0088_16.context = .yes ∧ e.party check_7241e41a0088_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7241e41a0088_16.action = .yes ∧ qualification check_7241e41a0088_16 e = .yes :=
  review_iff check_7241e41a0088_16 e
example : tests check_7241e41a0088_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第二十七条（节选）　禁止在城市建筑物、构筑物、地面和其他设施以及树木上涂写、刻画、喷涂或者擅自张贴、张挂宣传品等影响市容的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7241e41a0088_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在城市建筑物、构筑物、地面和其他设施以及树木上涂写、刻画、喷涂或者擅自张贴、张挂宣传品等影响市容的行为", .ban⟩
theorem rule_7241e41a0088_27 (e : Evidence) :
    review check_7241e41a0088_27 e = outcome check_7241e41a0088_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7241e41a0088_27.context = .yes ∧ e.party check_7241e41a0088_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7241e41a0088_27.action = .yes ∧ qualification check_7241e41a0088_27 e = .yes :=
  review_iff check_7241e41a0088_27 e
example : tests check_7241e41a0088_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第九条（节选）　经批准的停车场专项规划，任何单位和个人不得擅自变更;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7ffe1730425c_9 : Rule :=
  ⟨"经批准的停车场专项规划", "任何单位和个人", "", "擅自变更", .ban⟩
theorem rule_7ffe1730425c_9 (e : Evidence) :
    review check_7ffe1730425c_9 e = outcome check_7ffe1730425c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ffe1730425c_9.context = .yes ∧ e.party check_7ffe1730425c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ffe1730425c_9.action = .yes ∧ qualification check_7ffe1730425c_9 e = .yes :=
  review_iff check_7ffe1730425c_9 e
example : tests check_7ffe1730425c_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第二十六条（节选）　其工程建设方案未经审查同意，建设单位不得开工建设。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2d43a677dec4_26 : Rule :=
  ⟨"其工程建设方案未经审查同意", "建设单位", "", "开工建设", .ban⟩
theorem rule_2d43a677dec4_26 (e : Evidence) :
    review check_2d43a677dec4_26 e = outcome check_2d43a677dec4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d43a677dec4_26.context = .yes ∧ e.party check_2d43a677dec4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d43a677dec4_26.action = .yes ∧ qualification check_2d43a677dec4_26 e = .yes :=
  review_iff check_2d43a677dec4_26 e
example : tests check_2d43a677dec4_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
