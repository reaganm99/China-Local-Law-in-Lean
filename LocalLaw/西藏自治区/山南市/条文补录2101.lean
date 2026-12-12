import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第十七条（节选）　城市管理主管部门根据辖区城市管理工作需要，可以划定临时设摊经营区，经本级人民政府批准后向社会公布。
许可条件与完整事项
-/
def check_45e070625b82_17 : Rule := ⟨.may, some "城市管理主管部门根据辖区城市管理工作需要", none, .none, "划定临时设摊经营区，经本级人民政府批准后向社会公布"⟩
theorem rule_45e070625b82_17 (e : Evidence) :
    review check_45e070625b82_17 e = .allowed ↔ established check_45e070625b82_17 e :=
  established_iff check_45e070625b82_17 e
example : tests check_45e070625b82_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第三十条（节选）　市、县（区）人民代表大会及其常务委员会可以通过听取和审议专项工作报告、执法检查、代表视察等方式，依法对本级人民政府文明行为促进工作开展监督。
许可条件与方式
-/
def check_7e072be06668_30 : Rule := ⟨.may, none, some "市、县（区）人民代表大会及其常务委员会", .method "通过听取和审议专项工作报告、执法检查、代表视察等方式", "依法对本级人民政府文明行为促进工作开展监督"⟩
theorem rule_7e072be06668_30 (e : Evidence) :
    review check_7e072be06668_30 e = .allowed ↔ established check_7e072be06668_30 e :=
  established_iff check_7e072be06668_30 e
example : tests check_7e072be06668_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第十七条（节选）　有关专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_c9885e79679d_17 : Rule := ⟨.may, some "有关专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_c9885e79679d_17 (e : Evidence) :
    review check_c9885e79679d_17 e = .allowed ↔ established check_c9885e79679d_17 e :=
  established_iff check_c9885e79679d_17 e
example : tests check_c9885e79679d_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三十四条（节选）　有关专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_c9885e79679d_34 : Rule := ⟨.may, some "有关专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_c9885e79679d_34 (e : Evidence) :
    review check_c9885e79679d_34 e = .allowed ↔ established check_c9885e79679d_34 e :=
  established_iff check_c9885e79679d_34 e
example : tests check_c9885e79679d_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第四十五条（节选）　经主任会议决定，可以将该重要条款提请常务委员会会议单独表决。
许可条件与完整事项
-/
def check_c9885e79679d_45 : Rule := ⟨.may, some "经主任会议决定", none, .none, "将该重要条款提请常务委员会会议单独表决"⟩
theorem rule_c9885e79679d_45 (e : Evidence) :
    review check_c9885e79679d_45 e = .allowed ↔ established check_c9885e79679d_45 e :=
  established_iff check_c9885e79679d_45 e
example : tests check_c9885e79679d_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
