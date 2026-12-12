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

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十六条（节选）　评估发现问题的，应当及时督促相关单位实施整改落实。
分句条件义务
-/
def check_5f7d6001e15f_26 : Branch := ⟨.d, "评估发现问题的", "", "及时督促相关单位实施整改落实", ""⟩
theorem rule_5f7d6001e15f_26 (e) :
    evaluate check_5f7d6001e15f_26 e = .opposed ↔ Violated check_5f7d6001e15f_26 e :=
  conflict_iff _ _
example : tests check_5f7d6001e15f_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第三十二条（节选）　对生物遗传资源进行收集研究和开发利用的，不得影响野生生物种群的遗传完整性，不得损害生态安全和生物多样性。
条件下的两项禁止
-/
def check_5f7d6001e15f_32 : Branch := ⟨.bb, "对生物遗传资源进行收集研究和开发利用的", "", "影响野生生物种群的遗传完整性", "损害生态安全和生物多样性"⟩
theorem rule_5f7d6001e15f_32 (e) :
    evaluate check_5f7d6001e15f_32 e = .opposed ↔ Violated check_5f7d6001e15f_32 e :=
  conflict_iff _ _
example : tests check_5f7d6001e15f_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
