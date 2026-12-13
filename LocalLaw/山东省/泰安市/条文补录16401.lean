import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第十九条（节选）　居民住宅区等人口密集区域和医院、学校、幼儿园、养老机构等其他需要特殊保护的区域，禁止使用纳入高挥发性有机物含量产品目录的产品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e8a7e200f7a_19 : Rule :=
  ⟨"居民住宅区等人口密集区域和医院、学校、幼儿园、养老机构等其他需要特殊保护的区域，", "本分句依上下文确定的适用主体", "", "使用纳入高挥发性有机物含量产品目录的产品", .ban⟩
theorem rule_0e8a7e200f7a_19 (e : Evidence) :
    review check_0e8a7e200f7a_19 e = outcome check_0e8a7e200f7a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e8a7e200f7a_19.context = .yes ∧ e.party check_0e8a7e200f7a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e8a7e200f7a_19.action = .yes ∧ qualification check_0e8a7e200f7a_19 e = .yes :=
  review_iff check_0e8a7e200f7a_19 e
example : tests check_0e8a7e200f7a_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十六条（节选）　拆除房屋或者其他建（构）筑物时应当设置围挡，采取持续加压喷淋等措施，抑制扬尘产生。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e8a7e200f7a_26 : Rule :=
  ⟨"拆除房屋或者其他建（构）筑物时", "本分句依上下文确定的适用主体", "", "设置围挡，采取持续加压喷淋等措施，抑制扬尘产生", .duty⟩
theorem rule_0e8a7e200f7a_26 (e : Evidence) :
    review check_0e8a7e200f7a_26 e = outcome check_0e8a7e200f7a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e8a7e200f7a_26.context = .yes ∧ e.party check_0e8a7e200f7a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e8a7e200f7a_26.action = .yes ∧ qualification check_0e8a7e200f7a_26 e = .yes :=
  review_iff check_0e8a7e200f7a_26 e
example : tests check_0e8a7e200f7a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十二条（节选）　文明就医，尊重医学规律和医务人员，不得干扰医务人员正常工作，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b547e52de0d2_22 : Rule :=
  ⟨"文明就医，尊重医学规律和医务人员，", "本分句依上下文确定的适用主体", "", "干扰医务人员正常工作", .ban⟩
theorem rule_b547e52de0d2_22 (e : Evidence) :
    review check_b547e52de0d2_22 e = outcome check_b547e52de0d2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b547e52de0d2_22.context = .yes ∧ e.party check_b547e52de0d2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b547e52de0d2_22.action = .yes ∧ qualification check_b547e52de0d2_22 e = .yes :=
  review_iff check_b547e52de0d2_22 e
example : tests check_b547e52de0d2_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十七条（节选）　禁止松类植物及其制品进入泰山景区。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5d28ef99fd9b_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "松类植物及其制品进入泰山景区", .ban⟩
theorem rule_5d28ef99fd9b_17 (e : Evidence) :
    review check_5d28ef99fd9b_17 e = outcome check_5d28ef99fd9b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d28ef99fd9b_17.context = .yes ∧ e.party check_5d28ef99fd9b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d28ef99fd9b_17.action = .yes ∧ qualification check_5d28ef99fd9b_17 e = .yes :=
  review_iff check_5d28ef99fd9b_17 e
example : tests check_5d28ef99fd9b_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
