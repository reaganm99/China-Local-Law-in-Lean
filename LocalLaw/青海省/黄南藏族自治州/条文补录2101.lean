import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第十一条（节选）　自治州人民代表大会有权依照本州民族的政治、经济和文化的特点，制定自治条例和单行条例。
行使条件与依据
-/
def check_79f67560119f_11 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "依照本州民族的政治、经济和文化的特点", "制定自治条例和单行条例"⟩
theorem rule_79f67560119f_11 (e : Evidence) :
    review check_79f67560119f_11 e = .entitled ↔ established check_79f67560119f_11 e :=
  established_iff check_79f67560119f_11 e
example : tests check_79f67560119f_11 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第二十一条（节选）　专门委员会审议自治条例、单行条例、地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_79f67560119f_21 : Rule := ⟨.may, some "专门委员会审议自治条例、单行条例、地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_79f67560119f_21 (e : Evidence) :
    review check_79f67560119f_21 e = .allowed ↔ established check_79f67560119f_21 e :=
  established_iff check_79f67560119f_21 e
example : tests check_79f67560119f_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第六十条（节选）　常务委员会可以与高等院校、科研院所等有关机构合作建立地方立法研究评估与咨询服务基地，加强立法智库建设，注重发挥其作用和专业优势，为立法提供智力支持。
许可条件与完整事项
-/
def check_79f67560119f_60 : Rule := ⟨.may, none, some "常务委员会", .none, "与高等院校、科研院所等有关机构合作建立地方立法研究评估与咨询服务基地，加强立法智库建设，注重发挥其作用和专业优势，为立法提供智力支持"⟩
theorem rule_79f67560119f_60 (e : Evidence) :
    review check_79f67560119f_60 e = .allowed ↔ established check_79f67560119f_60 e :=
  established_iff check_79f67560119f_60 e
example : tests check_79f67560119f_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
