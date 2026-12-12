import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第二十四条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_c7b1e84ae1de_24 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_c7b1e84ae1de_24 (e : Evidence) :
    review check_c7b1e84ae1de_24 e = .allowed ↔ established check_c7b1e84ae1de_24 e :=
  established_iff check_c7b1e84ae1de_24 e
example : tests check_c7b1e84ae1de_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第三十六条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_c7b1e84ae1de_36 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_c7b1e84ae1de_36 (e : Evidence) :
    review check_c7b1e84ae1de_36 e = .allowed ↔ established check_c7b1e84ae1de_36 e :=
  established_iff check_c7b1e84ae1de_36 e
example : tests check_c7b1e84ae1de_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第八条（节选）　县（市、区）人民政府可以通过支持供水、供电、供气、道路、通信、污水和垃圾集中处理等配套设施建设，引导村民适度集中建设住房。
许可条件与完整事项
-/
def check_a48e59a5e5f7_8 : Rule := ⟨.may, none, some "县（市、区）人民政府", .none, "通过支持供水、供电、供气、道路、通信、污水和垃圾集中处理等配套设施建设，引导村民适度集中建设住房"⟩
theorem rule_a48e59a5e5f7_8 (e : Evidence) :
    review check_a48e59a5e5f7_8 e = .allowed ↔ established check_a48e59a5e5f7_8 e :=
  established_iff check_a48e59a5e5f7_8 e
example : tests check_a48e59a5e5f7_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
