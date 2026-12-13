import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第二十五条（节选）　在网络电信方面，重点治理下列不文明行为：（一）编造、发布和传播虚假、低级庸俗、封建迷信等不良信息；（二）擅自泄露他人信息和隐私；（三）拨打骚扰电话，发送骚扰短信；（四）以发帖、跟帖、转发、评论等方式侮辱、诽谤他人；（五）其他利用网络实施的严重损害公共利益，侵害公民合法权益的不文明行为。
列举事项的分项归属
-/
def check_26b1e29f03cf_25 : Rule :=
  ⟨"在网络电信方面，重点治理下列不文明行为：", .candidate, ["编造、发布和传播虚假、低级庸俗、封建迷信等不良信息", "擅自泄露他人信息和隐私", "拨打骚扰电话，发送骚扰短信", "以发帖、跟帖、转发、评论等方式侮辱、诽谤他人", "其他利用网络实施的严重损害公共利益，侵害公民合法权益的不文明行为"]⟩
theorem rule_26b1e29f03cf_25 (e : Evidence) :
    confirmed check_26b1e29f03cf_25 e = true ↔ e.sameCase = true ∧ e.common check_26b1e29f03cf_25.head = .yes ∧
      (∃ s ∈ check_26b1e29f03cf_25.items, matched check_26b1e29f03cf_25 e s = true) ∧
      (requiresAll check_26b1e29f03cf_25.mode = true → ∀ s ∈ check_26b1e29f03cf_25.items, accounted check_26b1e29f03cf_25 e s = true) :=
  confirmed_iff check_26b1e29f03cf_25 e
set_option maxRecDepth 4096 in
example : tests check_26b1e29f03cf_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
