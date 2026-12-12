import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第二条（节选）　根据区域协调发展的需要，市人民代表大会及其常务委员会可以适时开展协同立法。
许可条件与完整事项
-/
def check_d5f91d80b5c7_2 : Rule := ⟨.may, some "根据区域协调发展的需要", some "市人民代表大会及其常务委员会", .none, "适时开展协同立法"⟩
theorem rule_d5f91d80b5c7_2 (e : Evidence) :
    review check_d5f91d80b5c7_2 e = .allowed ↔ established check_d5f91d80b5c7_2 e :=
  established_iff check_d5f91d80b5c7_2 e
example : tests check_d5f91d80b5c7_2 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第八条（节选）　主任会议可以根据涉及范围和内容需要成立起草小组。
许可条件与完整事项
-/
def check_d5f91d80b5c7_8 : Rule := ⟨.may, none, some "主任会议", .none, "根据涉及范围和内容需要成立起草小组"⟩
theorem rule_d5f91d80b5c7_8 (e : Evidence) :
    review check_d5f91d80b5c7_8 e = .allowed ↔ established check_d5f91d80b5c7_8 e :=
  established_iff check_d5f91d80b5c7_8 e
example : tests check_d5f91d80b5c7_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十二条（节选）　市、县（市、区）人民政府可以制定改造计划，安排专项资金统筹予以补助，并组织实施。
许可条件与完整事项
-/
def check_c0ab153d938a_12 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "制定改造计划，安排专项资金统筹予以补助，并组织实施"⟩
theorem rule_c0ab153d938a_12 (e : Evidence) :
    review check_c0ab153d938a_12 e = .allowed ↔ established check_c0ab153d938a_12 e :=
  established_iff check_c0ab153d938a_12 e
example : tests check_c0ab153d938a_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十六条（节选）　街道办事处、居民委员会可以从热心公益的人员中聘请文明行为协管员、监督员，在车站、道路、广场等公共场所开展文明行为监督、引导工作，协助做好文明行为宣传和不文明行为劝阻、制止、纠正等工作。
许可条件与完整事项
-/
def check_bc072e6bf9dd_36 : Rule := ⟨.may, none, some "街道办事处、居民委员会", .none, "从热心公益的人员中聘请文明行为协管员、监督员，在车站、道路、广场等公共场所开展文明行为监督、引导工作，协助做好文明行为宣传和不文明行为劝阻、制止、纠正等工作"⟩
theorem rule_bc072e6bf9dd_36 (e : Evidence) :
    review check_bc072e6bf9dd_36 e = .allowed ↔ established check_bc072e6bf9dd_36 e :=
  established_iff check_bc072e6bf9dd_36 e
example : tests check_bc072e6bf9dd_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
