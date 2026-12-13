import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第二十一条（节选）　禁止买卖、加工、随意弃置犬只尸体。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a9d12d9a9870_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "买卖、加工、随意弃置犬只尸体", .ban⟩
theorem rule_a9d12d9a9870_21 (e : Evidence) :
    review check_a9d12d9a9870_21 e = outcome check_a9d12d9a9870_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9d12d9a9870_21.context = .yes ∧ e.party check_a9d12d9a9870_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9d12d9a9870_21.action = .yes ∧ qualification check_a9d12d9a9870_21 e = .yes :=
  review_iff check_a9d12d9a9870_21 e
example : tests check_a9d12d9a9870_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第九条（节选）　对不能停止社会服务的学校、医院、卫生院、电视台(站)、广播电台(站)，拆迁时应当先建后拆；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e974e3eb899a_9 : Rule :=
  ⟨"对不能停止社会服务的学校、医院、卫生院、电视台(站)、广播电台(站)，拆迁时", "本分句依上下文确定的适用主体", "", "先建后拆", .duty⟩
theorem rule_e974e3eb899a_9 (e : Evidence) :
    review check_e974e3eb899a_9 e = outcome check_e974e3eb899a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e974e3eb899a_9.context = .yes ∧ e.party check_e974e3eb899a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e974e3eb899a_9.action = .yes ∧ qualification check_e974e3eb899a_9 e = .yes :=
  review_iff check_e974e3eb899a_9 e
example : tests check_e974e3eb899a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第十六条（节选）　禁止在阳台外和窗外搭建鸽舍。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_37220ab34002_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在阳台外和窗外搭建鸽舍", .ban⟩
theorem rule_37220ab34002_16 (e : Evidence) :
    review check_37220ab34002_16 e = outcome check_37220ab34002_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_37220ab34002_16.context = .yes ∧ e.party check_37220ab34002_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37220ab34002_16.action = .yes ∧ qualification check_37220ab34002_16 e = .yes :=
  review_iff check_37220ab34002_16 e
example : tests check_37220ab34002_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第六条（节选）　私营企业依法取得的营业执照，是从事生产经营活动的合法凭证，除工商行政管理机关依照法定程序可以扣缴或者吊销外，任何组织和个人无权扣缴或吊销。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_25865606be1a_6 : Rule :=
  ⟨"私营企业依法取得的营业执照，是从事生产经营活动的合法凭证", "除工商行政管理机关依照法定程序", "", "扣缴或者吊销外，任何组织和个人无权扣缴或吊销", .choice⟩
theorem rule_25865606be1a_6 (e : Evidence) :
    review check_25865606be1a_6 e = outcome check_25865606be1a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_25865606be1a_6.context = .yes ∧ e.party check_25865606be1a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25865606be1a_6.action = .yes ∧ qualification check_25865606be1a_6 e = .yes :=
  review_iff check_25865606be1a_6 e
example : tests check_25865606be1a_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十八条（节选）　禁止任何单位和个人擅自改变风景名胜区规划及其用地性质，侵占风景名胜区土地进行违章建设。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f0449ff03fe0_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人擅自改变风景名胜区规划及其用地性质，侵占风景名胜区土地进行违章建设", .ban⟩
theorem rule_f0449ff03fe0_18 (e : Evidence) :
    review check_f0449ff03fe0_18 e = outcome check_f0449ff03fe0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0449ff03fe0_18.context = .yes ∧ e.party check_f0449ff03fe0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0449ff03fe0_18.action = .yes ∧ qualification check_f0449ff03fe0_18 e = .yes :=
  review_iff check_f0449ff03fe0_18 e
example : tests check_f0449ff03fe0_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
