import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_90a8829823c6_68 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_90a8829823c6_68 (e : Evidence) :
    review check_90a8829823c6_68 e = .allowed ↔ established check_90a8829823c6_68 e :=
  established_iff check_90a8829823c6_68 e
example : tests check_90a8829823c6_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第二十八条（节选）　监管单位对举报的违法行为进行查实并依法处理后，可以根据举报人的贡献大小，给予相应奖励，具体办法由城市生活垃圾管理主管部门制定并向社会公布。
许可条件与完整事项
-/
def check_6192db53dcf2_28 : Rule := ⟨.may, some "监管单位对举报的违法行为进行查实并依法处理后", none, .none, "根据举报人的贡献大小，给予相应奖励，具体办法由城市生活垃圾管理主管部门制定并向社会公布"⟩
theorem rule_6192db53dcf2_28 (e : Evidence) :
    review check_6192db53dcf2_28 e = .allowed ↔ established check_6192db53dcf2_28 e :=
  established_iff check_6192db53dcf2_28 e
example : tests check_6192db53dcf2_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第十六条（节选）　市、县（市、区）人民代表大会常务委员会可以通过听取专项工作报告、开展执法检查等方式，加强对本行政区域内文明行为促进工作的监督。
许可条件与方式
-/
def check_d5f9d5512713_16 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", .method "通过听取专项工作报告、开展执法检查等方式", "加强对本行政区域内文明行为促进工作的监督"⟩
theorem rule_d5f9d5512713_16 (e : Evidence) :
    review check_d5f9d5512713_16 e = .allowed ↔ established check_d5f9d5512713_16 e :=
  established_iff check_d5f9d5512713_16 e
example : tests check_d5f9d5512713_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
