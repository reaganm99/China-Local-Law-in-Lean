import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十四条（节选）　公民、法人或者其他组织对保护责任人的确定提出异议的，应当进行调查，并将处理结果书面告知当事人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b5aa0d8d87f_24 : Rule :=
  ⟨"公民、法人或者其他组织对保护责任人的确定提出异议的，", "本分句依上下文确定的适用主体", "", "进行调查，并将处理结果书面告知当事人", .duty⟩
theorem rule_4b5aa0d8d87f_24 (e : Evidence) :
    review check_4b5aa0d8d87f_24 e = outcome check_4b5aa0d8d87f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b5aa0d8d87f_24.context = .yes ∧ e.party check_4b5aa0d8d87f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b5aa0d8d87f_24.action = .yes ∧ qualification check_4b5aa0d8d87f_24 e = .yes :=
  review_iff check_4b5aa0d8d87f_24 e
example : tests check_4b5aa0d8d87f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第十二条（节选）　对符合要求的养犬登记申请，公安机关应当即时办理登记手续，采集养犬人和犬只信息，发放智能犬牌和识别标识。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_72061826798d_12 : Rule :=
  ⟨"对符合要求的养犬登记申请", "公安机关", "", "即时办理登记手续，采集养犬人和犬只信息，发放智能犬牌和识别标识", .duty⟩
theorem rule_72061826798d_12 (e : Evidence) :
    review check_72061826798d_12 e = outcome check_72061826798d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_72061826798d_12.context = .yes ∧ e.party check_72061826798d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72061826798d_12.action = .yes ∧ qualification check_72061826798d_12 e = .yes :=
  review_iff check_72061826798d_12 e
example : tests check_72061826798d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十条（节选）　居家养老服务用房应当与其他公共服务用房统筹设置，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_422c45febc0c_10 : Rule :=
  ⟨"居家养老服务用房", "本分句依上下文确定的适用主体", "", "与其他公共服务用房统筹设置", .duty⟩
theorem rule_422c45febc0c_10 (e : Evidence) :
    review check_422c45febc0c_10 e = outcome check_422c45febc0c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_422c45febc0c_10.context = .yes ∧ e.party check_422c45febc0c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_422c45febc0c_10.action = .yes ∧ qualification check_422c45febc0c_10 e = .yes :=
  review_iff check_422c45febc0c_10 e
example : tests check_422c45febc0c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
