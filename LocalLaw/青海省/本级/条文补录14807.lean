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

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第二十三条（节选）　任何单位和个人不得侵占或者毁坏防汛、水文监测、水文地质和环境监测等工程设施，不得侵占或者毁坏水工程和水工程管理范围内的堤防、护岸、护堤护岸林木及其他附着物。
两项禁止
-/
def check_df3cae04d503_23 : Branch := ⟨.bb, "", "任何单位和个人", "侵占或者毁坏防汛、水文监测、水文地质和环境监测等工程设施", "侵占或者毁坏水工程和水工程管理范围内的堤防、护岸、护堤护岸林木及其他附着物"⟩
theorem rule_df3cae04d503_23 (e) :
    evaluate check_df3cae04d503_23 e = .opposed ↔ Violated check_df3cae04d503_23 e :=
  conflict_iff _ _
example : tests check_df3cae04d503_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
