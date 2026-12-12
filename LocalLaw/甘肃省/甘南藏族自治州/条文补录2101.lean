import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第七条（节选）　自治州人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例。
行使条件与依据
-/
def check_e170ceb835b4_7 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "依照当地民族的政治、经济和文化的特点", "制定自治条例和单行条例"⟩
theorem rule_e170ceb835b4_7 (e : Evidence) :
    review check_e170ceb835b4_7 e = .entitled ↔ established check_e170ceb835b4_7 e :=
  established_iff check_e170ceb835b4_7 e
example : tests check_e170ceb835b4_7 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第八条（节选）　自治州人民代表大会及其常务委员会可以根据本州实际需要，在同宪法、法律、行政法规和甘肃省地方性法规不相抵触的前提下，对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规。
许可条件与依据
-/
def check_e170ceb835b4_8 : Rule := ⟨.may, none, some "自治州人民代表大会及其常务委员会", .basis "根据本州实际需要", "在同宪法、法律、行政法规和甘肃省地方性法规不相抵触的前提下，对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规"⟩
theorem rule_e170ceb835b4_8 (e : Evidence) :
    review check_e170ceb835b4_8 e = .allowed ↔ established check_e170ceb835b4_8 e :=
  established_iff check_e170ceb835b4_8 e
example : tests check_e170ceb835b4_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
