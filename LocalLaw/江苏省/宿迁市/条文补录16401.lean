import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第二十一条（节选）　禁止在重点管理区内销售大型犬、烈性犬。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c80d78761488_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在重点管理区内销售大型犬、烈性犬", .ban⟩
theorem rule_c80d78761488_21 (e : Evidence) :
    review check_c80d78761488_21 e = outcome check_c80d78761488_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80d78761488_21.context = .yes ∧ e.party check_c80d78761488_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80d78761488_21.action = .yes ∧ qualification check_c80d78761488_21 e = .yes :=
  review_iff check_c80d78761488_21 e
example : tests check_c80d78761488_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第十八条（节选）　与道路工程同步建设的管线，应当与道路工程一并办理规划许可手续。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2321b96cf4fd_18 : Rule :=
  ⟨"与道路工程同步建设的管线，", "本分句依上下文确定的适用主体", "", "与道路工程一并办理规划许可手续", .duty⟩
theorem rule_2321b96cf4fd_18 (e : Evidence) :
    review check_2321b96cf4fd_18 e = outcome check_2321b96cf4fd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2321b96cf4fd_18.context = .yes ∧ e.party check_2321b96cf4fd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2321b96cf4fd_18.action = .yes ∧ qualification check_2321b96cf4fd_18 e = .yes :=
  review_iff check_2321b96cf4fd_18 e
example : tests check_2321b96cf4fd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第二十八条（节选）　已经建成的，应当采取措施，消除危险。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7605cb52c4c_28 : Rule :=
  ⟨"已经建成的，", "本分句依上下文确定的适用主体", "", "采取措施，消除危险", .duty⟩
theorem rule_e7605cb52c4c_28 (e : Evidence) :
    review check_e7605cb52c4c_28 e = outcome check_e7605cb52c4c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_28.context = .yes ∧ e.party check_e7605cb52c4c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_28.action = .yes ∧ qualification check_e7605cb52c4c_28 e = .yes :=
  review_iff check_e7605cb52c4c_28 e
example : tests check_e7605cb52c4c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三十一条（节选）　禁止在可燃性粉尘作业场所违规使用明火。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7605cb52c4c_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在可燃性粉尘作业场所违规使用明火", .ban⟩
theorem rule_e7605cb52c4c_31 (e : Evidence) :
    review check_e7605cb52c4c_31 e = outcome check_e7605cb52c4c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_31.context = .yes ∧ e.party check_e7605cb52c4c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_31.action = .yes ∧ qualification check_e7605cb52c4c_31 e = .yes :=
  review_iff check_e7605cb52c4c_31 e
example : tests check_e7605cb52c4c_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第四十三条（节选）　未取得旅行社业务经营许可的单位和个人，不得利用网络社交工具、行业组织、学会、车友会、驴友会、俱乐部等形式，从事旅行社经营业务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7bd1d74e24e6_43 : Rule :=
  ⟨"未取得旅行社业务经营许可的单位和个人，", "本分句依上下文确定的适用主体", "", "利用网络社交工具、行业组织、学会、车友会、驴友会、俱乐部等形式，从事旅行社经营业务", .ban⟩
theorem rule_7bd1d74e24e6_43 (e : Evidence) :
    review check_7bd1d74e24e6_43 e = outcome check_7bd1d74e24e6_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bd1d74e24e6_43.context = .yes ∧ e.party check_7bd1d74e24e6_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bd1d74e24e6_43.action = .yes ∧ qualification check_7bd1d74e24e6_43 e = .yes :=
  review_iff check_7bd1d74e24e6_43 e
example : tests check_7bd1d74e24e6_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二十四条（节选）　依法不能公开的公共信用信息，经社会信用主体书面授权可以查询，并按照约定的用途使用；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5079ded6f420_24 : Rule :=
  ⟨"依法不能公开的公共信用信息，经社会信用主体书面授权", "本分句依上下文确定的适用主体", "", "查询，并按照约定的用途使用", .choice⟩
theorem rule_5079ded6f420_24 (e : Evidence) :
    review check_5079ded6f420_24 e = outcome check_5079ded6f420_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5079ded6f420_24.context = .yes ∧ e.party check_5079ded6f420_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5079ded6f420_24.action = .yes ∧ qualification check_5079ded6f420_24 e = .yes :=
  review_iff check_5079ded6f420_24 e
example : tests check_5079ded6f420_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
