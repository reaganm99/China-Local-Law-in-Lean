import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十一条（节选）　配套建设的社区养老服务设施应当与基本公共服务设施统筹规划、相对集中设置，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_43f60a68e5f4_11 : Rule :=
  ⟨"本条适用范围与共同条件", "配套建设的社区养老服务设施", "", "与基本公共服务设施统筹规划、相对集中设置", .duty⟩
theorem rule_43f60a68e5f4_11 (e : Evidence) :
    review check_43f60a68e5f4_11 e = outcome check_43f60a68e5f4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f60a68e5f4_11.context = .yes ∧ e.party check_43f60a68e5f4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f60a68e5f4_11.action = .yes ∧ qualification check_43f60a68e5f4_11 e = .yes :=
  review_iff check_43f60a68e5f4_11 e
example : tests check_43f60a68e5f4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第十四条（节选）　在文物保护单位的保护范围内，禁止攀爬、踩踏、刻划、涂污、损坏不可移动文物，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ccd1e62d2979_14 : Rule :=
  ⟨"在文物保护单位的保护范围内，", "本分句依上下文确定的适用主体", "", "攀爬、踩踏、刻划、涂污、损坏不可移动文物", .ban⟩
theorem rule_ccd1e62d2979_14 (e : Evidence) :
    review check_ccd1e62d2979_14 e = outcome check_ccd1e62d2979_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccd1e62d2979_14.context = .yes ∧ e.party check_ccd1e62d2979_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccd1e62d2979_14.action = .yes ∧ qualification check_ccd1e62d2979_14 e = .yes :=
  review_iff check_ccd1e62d2979_14 e
example : tests check_ccd1e62d2979_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第三十一条（节选）　电梯检验、检测机构在完成现场检验、检测后应当场出具是否允许电梯继续使用的检验、检测意见。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3c3275fb22f5_31 : Rule :=
  ⟨"电梯检验、检测机构在完成现场检验、检测后", "本分句依上下文确定的适用主体", "", "场出具是否允许电梯继续使用的检验、检测意见", .duty⟩
theorem rule_3c3275fb22f5_31 (e : Evidence) :
    review check_3c3275fb22f5_31 e = outcome check_3c3275fb22f5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c3275fb22f5_31.context = .yes ∧ e.party check_3c3275fb22f5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c3275fb22f5_31.action = .yes ∧ qualification check_3c3275fb22f5_31 e = .yes :=
  review_iff check_3c3275fb22f5_31 e
example : tests check_3c3275fb22f5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
