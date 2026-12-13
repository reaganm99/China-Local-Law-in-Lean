import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十五条（节选）　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e89b130f6b0_25 : Rule :=
  ⟨"政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等", "本分句依上下文确定的适用主体", "", "发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务", .duty⟩
theorem rule_7e89b130f6b0_25 (e : Evidence) :
    review check_7e89b130f6b0_25 e = outcome check_7e89b130f6b0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e89b130f6b0_25.context = .yes ∧ e.party check_7e89b130f6b0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e89b130f6b0_25.action = .yes ∧ qualification check_7e89b130f6b0_25 e = .yes :=
  review_iff check_7e89b130f6b0_25 e
example : tests check_7e89b130f6b0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第二十三条（节选）　旅行社、旅游住宿企业、旅游车（船）企业等旅游经营者，以及本条例第二十条规定的高风险旅游项目的经营者，应当依法投保相应责任险，提示旅游者购买人身意外伤害保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d62a4ddcdbe3_23 : Rule :=
  ⟨"旅行社、旅游住宿企业、旅游车（船）企业等旅游经营者，以及本条例第二十条规定的高风险旅游项目的经营者，", "本分句依上下文确定的适用主体", "依法", "投保相应责任险，提示旅游者购买人身意外伤害保险", .duty⟩
theorem rule_d62a4ddcdbe3_23 (e : Evidence) :
    review check_d62a4ddcdbe3_23 e = outcome check_d62a4ddcdbe3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d62a4ddcdbe3_23.context = .yes ∧ e.party check_d62a4ddcdbe3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d62a4ddcdbe3_23.action = .yes ∧ qualification check_d62a4ddcdbe3_23 e = .yes :=
  review_iff check_d62a4ddcdbe3_23 e
example : tests check_d62a4ddcdbe3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
