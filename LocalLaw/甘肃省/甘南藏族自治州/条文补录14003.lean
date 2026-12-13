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

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十三条（节选）　已造成沙化、盐碱化、荒漠化的，应当限期治理。
分句条件义务
-/
def check_276f5d20afaa_23 : Branch := ⟨.d, "已造成沙化、盐碱化、荒漠化的", "", "限期治理", ""⟩
theorem rule_276f5d20afaa_23 (e) :
    evaluate check_276f5d20afaa_23 e = .opposed ↔ Violated check_276f5d20afaa_23 e :=
  conflict_iff _ _
example : tests check_276f5d20afaa_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
