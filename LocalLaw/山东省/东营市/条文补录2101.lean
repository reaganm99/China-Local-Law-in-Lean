import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第十九条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_797c8ad1598d_19 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_797c8ad1598d_19 (e : Evidence) :
    review check_797c8ad1598d_19 e = .allowed ↔ established check_797c8ad1598d_19 e :=
  established_iff check_797c8ad1598d_19 e
example : tests check_797c8ad1598d_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第三十三条（节选）　有关的专门委员会审议地方性法规案时，可以邀请法制委员会和其他有关的专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_797c8ad1598d_33 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请法制委员会和其他有关的专门委员会的成员列席会议，发表意见"⟩
theorem rule_797c8ad1598d_33 (e : Evidence) :
    review check_797c8ad1598d_33 e = .allowed ↔ established check_797c8ad1598d_33 e :=
  established_iff check_797c8ad1598d_33 e
example : tests check_797c8ad1598d_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第五十四条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县区人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出地方性法规解释要求。
许可条件与完整事项
-/
def check_797c8ad1598d_54 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县区人民代表大会常务委员会", .none, "向市人民代表大会常务委员会书面提出地方性法规解释要求"⟩
theorem rule_797c8ad1598d_54 (e : Evidence) :
    review check_797c8ad1598d_54 e = .allowed ↔ established check_797c8ad1598d_54 e :=
  established_iff check_797c8ad1598d_54 e
example : tests check_797c8ad1598d_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第三十一条（节选）　市、县（区）人民政府可以通过购买服务等方式，鼓励引导社会资本参与生活垃圾分类投放、收集、运输、处理以及资源化利用。
许可条件与方式
-/
def check_6c99f1471f73_31 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "通过购买服务等方式", "鼓励引导社会资本参与生活垃圾分类投放、收集、运输、处理以及资源化利用"⟩
theorem rule_6c99f1471f73_31 (e : Evidence) :
    review check_6c99f1471f73_31 e = .allowed ↔ established check_6c99f1471f73_31 e :=
  established_iff check_6c99f1471f73_31 e
example : tests check_6c99f1471f73_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处和管理责任人可以通过奖励、表扬、积分等方式，鼓励家庭和个人开展生活垃圾源头减量和分类。
许可条件与方式
-/
def check_6c99f1471f73_32 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处和管理责任人", .method "通过奖励、表扬、积分等方式", "鼓励家庭和个人开展生活垃圾源头减量和分类"⟩
theorem rule_6c99f1471f73_32 (e : Evidence) :
    review check_6c99f1471f73_32 e = .allowed ↔ established check_6c99f1471f73_32 e :=
  established_iff check_6c99f1471f73_32 e
example : tests check_6c99f1471f73_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
