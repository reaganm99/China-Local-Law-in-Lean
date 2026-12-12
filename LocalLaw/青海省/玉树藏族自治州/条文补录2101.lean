import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第九条（节选）　自治州人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例。
行使条件与依据
-/
def check_210033aa5c82_9 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "依照当地民族的政治、经济和文化的特点", "制定自治条例和单行条例"⟩
theorem rule_210033aa5c82_9 (e : Evidence) :
    review check_210033aa5c82_9 e = .entitled ↔ established check_210033aa5c82_9 e :=
  established_iff check_210033aa5c82_9 e
example : tests check_210033aa5c82_9 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第十八条（节选）　专门委员会审议自治条例、单行条例、地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_210033aa5c82_18 : Rule := ⟨.may, some "专门委员会审议自治条例、单行条例、地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_210033aa5c82_18 (e : Evidence) :
    review check_210033aa5c82_18 e = .allowed ↔ established check_210033aa5c82_18 e :=
  established_iff check_210033aa5c82_18 e
example : tests check_210033aa5c82_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第二十三条（节选）　法制委员会对自治条例、单行条例、地方性法规案进行统一审议时，可以邀请有关的专门委员会、常务委员会工作机构和自治州人民政府司法行政部门、起草单位负责人列席会议，听取意见，并根据要求介绍情况、回答询问。
许可条件与完整事项
-/
def check_210033aa5c82_23 : Rule := ⟨.may, some "法制委员会对自治条例、单行条例、地方性法规案进行统一审议时", none, .none, "邀请有关的专门委员会、常务委员会工作机构和自治州人民政府司法行政部门、起草单位负责人列席会议，听取意见，并根据要求介绍情况、回答询问"⟩
theorem rule_210033aa5c82_23 (e : Evidence) :
    review check_210033aa5c82_23 e = .allowed ↔ established check_210033aa5c82_23 e :=
  established_iff check_210033aa5c82_23 e
example : tests check_210033aa5c82_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第五十七条（节选）　常务委员会可以从州内外聘请立法等相关领域专家，注重发挥其作用和专业优势，为立法提供智力支持。
许可条件与完整事项
-/
def check_210033aa5c82_57 : Rule := ⟨.may, none, some "常务委员会", .none, "从州内外聘请立法等相关领域专家，注重发挥其作用和专业优势，为立法提供智力支持"⟩
theorem rule_210033aa5c82_57 (e : Evidence) :
    review check_210033aa5c82_57 e = .allowed ↔ established check_210033aa5c82_57 e :=
  established_iff check_210033aa5c82_57 e
example : tests check_210033aa5c82_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
