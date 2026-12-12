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

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第三十五条（节选）　调整水价的，应当按照法定程序调整，并举行听证。
条件下的两项义务
-/
def check_c4b1c1c3b9c8_35 : Branch := ⟨.dd, "调整水价的", "", "按照法定程序调整", "举行听证"⟩
theorem rule_c4b1c1c3b9c8_35 (e) :
    evaluate check_c4b1c1c3b9c8_35 e = .opposed ↔ Violated check_c4b1c1c3b9c8_35 e :=
  conflict_iff _ _
example : tests check_c4b1c1c3b9c8_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十条（节选）　从事生产建设活动造成水土流失的，应当按照国家规定的水土流失防治相关标准进行治理，防治人为水土流失。
分句条件义务
-/
def check_0c516cd0c8c6_10 : Branch := ⟨.d, "从事生产建设活动造成水土流失的", "", "按照国家规定的水土流失防治相关标准进行治理，防治人为水土流失", ""⟩
theorem rule_0c516cd0c8c6_10 (e) :
    evaluate check_0c516cd0c8c6_10 e = .opposed ↔ Violated check_0c516cd0c8c6_10 e :=
  conflict_iff _ _
example : tests check_0c516cd0c8c6_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
