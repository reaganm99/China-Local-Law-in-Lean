import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第九条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_de56739a2c3a_9 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_de56739a2c3a_9 (e : Evidence) :
    review check_de56739a2c3a_9 e = .allowed ↔ established check_de56739a2c3a_9 e :=
  established_iff check_de56739a2c3a_9 e
example : tests check_de56739a2c3a_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十九条（节选）　县级人民政府城乡容貌和环境卫生治理主管部门可以聘请城乡容貌和环境卫生治理监督员进行日常巡查和监督，并保障其正常开展活动。
许可条件与完整事项
-/
def check_0ed34c737008_49 : Rule := ⟨.may, none, some "县级人民政府城乡容貌和环境卫生治理主管部门", .none, "聘请城乡容貌和环境卫生治理监督员进行日常巡查和监督，并保障其正常开展活动"⟩
theorem rule_0ed34c737008_49 (e : Evidence) :
    review check_0ed34c737008_49 e = .allowed ↔ established check_0ed34c737008_49 e :=
  established_iff check_0ed34c737008_49 e
example : tests check_0ed34c737008_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第三十七条（节选）　精神文明建设工作机构可以聘请文明行为监督员，对公民不文明行为进行监督。
许可条件与完整事项
-/
def check_04fb399c6b68_37 : Rule := ⟨.may, none, some "精神文明建设工作机构", .none, "聘请文明行为监督员，对公民不文明行为进行监督"⟩
theorem rule_04fb399c6b68_37 (e : Evidence) :
    review check_04fb399c6b68_37 e = .allowed ↔ established check_04fb399c6b68_37 e :=
  established_iff check_04fb399c6b68_37 e
example : tests check_04fb399c6b68_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
