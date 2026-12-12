import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第十六条（节选）　村（居）民委员会可以采取与村（居）民签订承诺书、开展示范创建活动等方式，调动村（居）民的积极性、主动性，指导、督促村（居）民参与乡村人居环境治理活动。
许可条件与方式
-/
def check_89e75b2d1ba3_16 : Rule := ⟨.may, none, some "村（居）民委员会", .method "采取与村（居）民签订承诺书、开展示范创建活动等方式", "调动村（居）民的积极性、主动性，指导、督促村（居）民参与乡村人居环境治理活动"⟩
theorem rule_89e75b2d1ba3_16 (e : Evidence) :
    review check_89e75b2d1ba3_16 e = .allowed ↔ established check_89e75b2d1ba3_16 e :=
  established_iff check_89e75b2d1ba3_16 e
example : tests check_89e75b2d1ba3_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第六条（节选）　市、县（市）区人民代表大会常务委员会、乡镇人民代表大会主席团可以与毗邻市同级人大工作机构协同开展执法检查、视察、专题调研等活动，加强对涉及辽河流域保护法律法规、政策措施实施情况的监督。
许可条件与完整事项
-/
def check_de4a95e35f95_6 : Rule := ⟨.may, none, some "市、县（市）区人民代表大会常务委员会、乡镇人民代表大会主席团", .none, "与毗邻市同级人大工作机构协同开展执法检查、视察、专题调研等活动，加强对涉及辽河流域保护法律法规、政策措施实施情况的监督"⟩
theorem rule_de4a95e35f95_6 (e : Evidence) :
    review check_de4a95e35f95_6 e = .allowed ↔ established check_de4a95e35f95_6 e :=
  established_iff check_de4a95e35f95_6 e
example : tests check_de4a95e35f95_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第七条（节选）　市、县（市）区人民法院、人民检察院可以与毗邻市同级人民法院、人民检察院建立跨行政区域协作机制，加大司法保护力度，共同预防和惩治破坏辽河流域水环境的违法犯罪活动。
许可条件与完整事项
-/
def check_de4a95e35f95_7 : Rule := ⟨.may, none, some "市、县（市）区人民法院、人民检察院", .none, "与毗邻市同级人民法院、人民检察院建立跨行政区域协作机制，加大司法保护力度，共同预防和惩治破坏辽河流域水环境的违法犯罪活动"⟩
theorem rule_de4a95e35f95_7 (e : Evidence) :
    review check_de4a95e35f95_7 e = .allowed ↔ established check_de4a95e35f95_7 e :=
  established_iff check_de4a95e35f95_7 e
example : tests check_de4a95e35f95_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
