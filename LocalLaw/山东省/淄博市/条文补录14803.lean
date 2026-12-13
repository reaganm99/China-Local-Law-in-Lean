import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第七条（节选）　任何单位和个人不得违法限制或者排斥本地区、本系统以外的法人或者其他组织参加投标，不得以任何方式非法干涉招标投标活动。
两项禁止
-/
def check_c4f65ec0abb4_7 : Branch := ⟨.bb, "", "任何单位和个人", "违法限制或者排斥本地区、本系统以外的法人或者其他组织参加投标", "以任何方式非法干涉招标投标活动"⟩
theorem rule_c4f65ec0abb4_7 (e) :
    evaluate check_c4f65ec0abb4_7 e = .opposed ↔ Violated check_c4f65ec0abb4_7 e :=
  conflict_iff _ _
example : tests check_c4f65ec0abb4_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
