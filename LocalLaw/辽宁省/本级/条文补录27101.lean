import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第二十四条（节选）　除直接涉及国家安全、生态环境保护和直接关系公民人身、重大财产安全的证明事项外，行政机关可以根据实际，在办理行政许可、行政确认和行政给付过程中，积极推行证明事项实行告知承诺制，并向社会公布。
整句前提与选择办理
-/
def check_40647c718fb4_24 : Rule :=
  ⟨"除直接涉及国家安全、生态环境保护和直接关系公民人身、重大财产安全的证明事项外", "行政机关", "", "根据实际，在办理行政许可、行政确认和行政给付过程中，积极推行证明事项实行告知承诺制，并向社会公布", .choice⟩
theorem rule_40647c718fb4_24 (e : Evidence) :
    review check_40647c718fb4_24 e = outcome check_40647c718fb4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_40647c718fb4_24.context = .yes ∧ e.party check_40647c718fb4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40647c718fb4_24.action = .yes ∧ qualification check_40647c718fb4_24 e = .yes :=
  review_iff check_40647c718fb4_24 e
example : tests check_40647c718fb4_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第二十条（节选）　在离婚诉讼期间，家庭暴力行为人以暴力妨碍妇女行使诉讼权利，受害妇女向公安机关投诉的，或者夫妻关系解除后，男方以侮辱、殴打、恐吓等形式侵害女方权益的，公安机关应当及时受理并依法处理。
整句前提与履行义务
-/
def check_41c4ef9adeeb_20 : Rule :=
  ⟨"在离婚诉讼期间，家庭暴力行为人以暴力妨碍妇女行使诉讼权利，受害妇女向公安机关投诉的，或者夫妻关系解除后，男方以侮辱、殴打、恐吓等形式侵害女方权益的", "公安机关", "及时", "受理并依法处理", .duty⟩
theorem rule_41c4ef9adeeb_20 (e : Evidence) :
    review check_41c4ef9adeeb_20 e = outcome check_41c4ef9adeeb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_41c4ef9adeeb_20.context = .yes ∧ e.party check_41c4ef9adeeb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41c4ef9adeeb_20.action = .yes ∧ qualification check_41c4ef9adeeb_20 e = .yes :=
  review_iff check_41c4ef9adeeb_20 e
example : tests check_41c4ef9adeeb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
