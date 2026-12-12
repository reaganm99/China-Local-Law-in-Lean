import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第二十条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_0e62c40738f6_20 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_0e62c40738f6_20 (e : Evidence) :
    review check_0e62c40738f6_20 e = .allowed ↔ established check_0e62c40738f6_20 e :=
  established_iff check_0e62c40738f6_20 e
example : tests check_0e62c40738f6_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第五十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及区人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_0e62c40738f6_52 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及区人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_0e62c40738f6_52 (e : Evidence) :
    review check_0e62c40738f6_52 e = .allowed ↔ established check_0e62c40738f6_52 e :=
  established_iff check_0e62c40738f6_52 e
example : tests check_0e62c40738f6_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三十条（节选）　因重大庆典、大型群众性活动、重污染天气等管理需要，城市管理主管部门可以按照有关规定拟定限制处理建筑垃圾的时间和区域，报同级人民政府批准后实施。
许可条件与完整事项
-/
def check_e953b6735b21_30 : Rule := ⟨.may, some "因重大庆典、大型群众性活动、重污染天气等管理需要", some "城市管理主管部门", .none, "按照有关规定拟定限制处理建筑垃圾的时间和区域，报同级人民政府批准后实施"⟩
theorem rule_e953b6735b21_30 (e : Evidence) :
    review check_e953b6735b21_30 e = .allowed ↔ established check_e953b6735b21_30 e :=
  established_iff check_e953b6735b21_30 e
example : tests check_e953b6735b21_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
