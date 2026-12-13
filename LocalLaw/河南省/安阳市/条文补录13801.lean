import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第三十一条（节选）　市、县人民政府应当对不符合国家、省规定水质标准的河段进行治理，修复生态环境。
适用语境与履行义务
-/
def check_47cf90c40795_31 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "对不符合国家、省规定水质标准的河段进行治理，修复生态环境", .duty⟩
theorem rule_47cf90c40795_31 (e : Evidence) :
    review check_47cf90c40795_31 e = outcome check_47cf90c40795_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_47cf90c40795_31.context = .yes ∧ e.party check_47cf90c40795_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47cf90c40795_31.action = .yes ∧ qualification check_47cf90c40795_31 e = .yes :=
  review_iff check_47cf90c40795_31 e
example : tests check_47cf90c40795_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十三条（节选）　在符合安全规范要求、保障安全的基础上，可以经依法批准后合理利用厂房内部空间进行加层改造。
适用语境与选择办理
-/
def check_5c2b80da91fe_23 : Rule :=
  ⟨"在符合安全规范要求、保障安全的基础上", "在符合安全规范要求、保障安全的基础上", "", "经依法批准后合理利用厂房内部空间进行加层改造", .choice⟩
theorem rule_5c2b80da91fe_23 (e : Evidence) :
    review check_5c2b80da91fe_23 e = outcome check_5c2b80da91fe_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c2b80da91fe_23.context = .yes ∧ e.party check_5c2b80da91fe_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c2b80da91fe_23.action = .yes ∧ qualification check_5c2b80da91fe_23 e = .yes :=
  review_iff check_5c2b80da91fe_23 e
example : tests check_5c2b80da91fe_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动。
适用语境与履行义务
-/
def check_69e1f0ff1adc_36 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动", .duty⟩
theorem rule_69e1f0ff1adc_36 (e : Evidence) :
    review check_69e1f0ff1adc_36 e = outcome check_69e1f0ff1adc_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_69e1f0ff1adc_36.context = .yes ∧ e.party check_69e1f0ff1adc_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69e1f0ff1adc_36.action = .yes ∧ qualification check_69e1f0ff1adc_36 e = .yes :=
  review_iff check_69e1f0ff1adc_36 e
example : tests check_69e1f0ff1adc_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
