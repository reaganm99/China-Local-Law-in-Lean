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

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第四十六条（节选）　对违法行为依法需要实施行政处罚或者采取其他措施的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
分句条件义务
-/
def check_3156a40e9e32_46 : Branch := ⟨.d, "对违法行为依法需要实施行政处罚或者采取其他措施的", "", "与违法行为的事实、性质、情节以及社会危害程度相当", ""⟩
theorem rule_3156a40e9e32_46 (e) :
    evaluate check_3156a40e9e32_46 e = .opposed ↔ Violated check_3156a40e9e32_46 e :=
  conflict_iff _ _
example : tests check_3156a40e9e32_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
