import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十条（节选）　任何单位和个人不得故意刁难、阻挠人才的合理流动。
事项及完整规范内容核对·禁止行为
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_16809ba9a83b_30 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "故意刁难、阻挠人才的合理流动", .ban⟩
theorem rule_16809ba9a83b_30 (e : Evidence) :
    review check_16809ba9a83b_30 e = outcome check_16809ba9a83b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_30.context = .yes ∧ e.party check_16809ba9a83b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_30.action = .yes ∧ qualification check_16809ba9a83b_30 e = .yes :=
  review_iff check_16809ba9a83b_30 e
example : tests check_16809ba9a83b_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十三条（节选）　确需迁移电力设施或者采取必要保护措施的，建设单位应当与电力企业达成协议后，方可进行。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_cde6c0e0527e_13 : Rule :=
  ⟨"确需迁移电力设施或者采取必要保护措施的", "建设单位", "", "与电力企业达成协议后，方可进行", .duty⟩
theorem rule_cde6c0e0527e_13 (e : Evidence) :
    review check_cde6c0e0527e_13 e = outcome check_cde6c0e0527e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_13.context = .yes ∧ e.party check_cde6c0e0527e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_13.action = .yes ∧ qualification check_cde6c0e0527e_13 e = .yes :=
  review_iff check_cde6c0e0527e_13 e
example : tests check_cde6c0e0527e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第四条（节选）　防沙治沙工作应当坚持科学统一规划，因地制宜，突出重点，防治并重，综合治理，合理利用，生态、经济和社会效益相统一，保障防沙治沙者合法权益的原则。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_e821804081ee_4 : Rule :=
  ⟨"防沙治沙工作", "防沙治沙工作", "", "坚持科学统一规划，因地制宜，突出重点，防治并重，综合治理，合理利用，生态、经济和社会效益相统一，保障防沙治沙者合法权益的原则", .duty⟩
theorem rule_e821804081ee_4 (e : Evidence) :
    review check_e821804081ee_4 e = outcome check_e821804081ee_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e821804081ee_4.context = .yes ∧ e.party check_e821804081ee_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e821804081ee_4.action = .yes ∧ qualification check_e821804081ee_4 e = .yes :=
  review_iff check_e821804081ee_4 e
example : tests check_e821804081ee_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
