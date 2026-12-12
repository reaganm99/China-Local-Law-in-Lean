import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会，建立区域协同立法工作机制，开展协同立法。
许可条件与完整事项
-/
def check_a86f31bf00d7_12 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市、自治州的人民代表大会及其常务委员会，建立区域协同立法工作机制，开展协同立法"⟩
theorem rule_a86f31bf00d7_12 (e : Evidence) :
    review check_a86f31bf00d7_12 e = .allowed ↔ established check_a86f31bf00d7_12 e :=
  established_iff check_a86f31bf00d7_12 e
example : tests check_a86f31bf00d7_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第十八条（节选）　市、县（市、区）人民政府可以根据实际情况，对自建农村污水处理设施给予适当补贴。
许可条件与依据
-/
def check_7a56283a42de_18 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据实际情况", "对自建农村污水处理设施给予适当补贴"⟩
theorem rule_7a56283a42de_18 (e : Evidence) :
    review check_7a56283a42de_18 e = .allowed ↔ established check_7a56283a42de_18 e :=
  established_iff check_7a56283a42de_18 e
example : tests check_7a56283a42de_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第十七条（节选）　邓小平故里管理局可以根据保护工作实际需要，适时提出保护名录调整方案，报市人民政府确定。
许可条件与依据
-/
def check_23d23624f703_17 : Rule := ⟨.may, none, some "邓小平故里管理局", .basis "根据保护工作实际需要", "适时提出保护名录调整方案，报市人民政府确定"⟩
theorem rule_23d23624f703_17 (e : Evidence) :
    review check_23d23624f703_17 e = .allowed ↔ established check_23d23624f703_17 e :=
  established_iff check_23d23624f703_17 e
example : tests check_23d23624f703_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
