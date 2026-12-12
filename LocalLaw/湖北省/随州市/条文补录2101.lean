import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_fa2edce6597d_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_fa2edce6597d_12 (e : Evidence) :
    review check_fa2edce6597d_12 e = .allowed ↔ established check_fa2edce6597d_12 e :=
  established_iff check_fa2edce6597d_12 e
example : tests check_fa2edce6597d_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第二十六条（节选）　有关专门委员会审议法规案时，可以邀请其他常务委员会组成人员列席会议，发表意见。
许可条件与完整事项
-/
def check_fa2edce6597d_26 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他常务委员会组成人员列席会议，发表意见"⟩
theorem rule_fa2edce6597d_26 (e : Evidence) :
    review check_fa2edce6597d_26 e = .allowed ↔ established check_fa2edce6597d_26 e :=
  established_iff check_fa2edce6597d_26 e
example : tests check_fa2edce6597d_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第十五条（节选）　待建土地、空闲厂区、边角空地等场所闲置的，可以由城市管理执法部门负责组织协调，建设临时停车设施。
许可条件与完整事项
-/
def check_daadd49ada24_15 : Rule := ⟨.may, some "待建土地、空闲厂区、边角空地等场所闲置的", none, .none, "由城市管理执法部门负责组织协调，建设临时停车设施"⟩
theorem rule_daadd49ada24_15 (e : Evidence) :
    review check_daadd49ada24_15 e = .allowed ↔ established check_daadd49ada24_15 e :=
  established_iff check_daadd49ada24_15 e
example : tests check_daadd49ada24_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第二十八条（节选）　居住小区的停车设施在满足本居住小区居民停车需要的情况下，可以向社会开放，实行有偿使用。
许可条件与完整事项
-/
def check_daadd49ada24_28 : Rule := ⟨.may, some "居住小区的停车设施在满足本居住小区居民停车需要的情况下", none, .none, "向社会开放，实行有偿使用"⟩
theorem rule_daadd49ada24_28 (e : Evidence) :
    review check_daadd49ada24_28 e = .allowed ↔ established check_daadd49ada24_28 e :=
  established_iff check_daadd49ada24_28 e
example : tests check_daadd49ada24_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
