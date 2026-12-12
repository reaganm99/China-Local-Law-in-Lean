import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第二十六条（节选）　主任会议可以先交有关的专门委员会审议，提出报告，再决定列入常务委员会会议议程。
许可条件与完整事项
-/
def check_c1a3abfdb4f8_26 : Rule := ⟨.may, none, some "主任会议", .none, "先交有关的专门委员会审议，提出报告，再决定列入常务委员会会议议程"⟩
theorem rule_c1a3abfdb4f8_26 (e : Evidence) :
    review check_c1a3abfdb4f8_26 e = .allowed ↔ established check_c1a3abfdb4f8_26 e :=
  established_iff check_c1a3abfdb4f8_26 e
example : tests check_c1a3abfdb4f8_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
