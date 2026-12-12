import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_661ebb005e7d_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_661ebb005e7d_12 (e : Evidence) :
    review check_661ebb005e7d_12 e = .allowed ↔ established check_661ebb005e7d_12 e :=
  established_iff check_661ebb005e7d_12 e
example : tests check_661ebb005e7d_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第二十九条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_661ebb005e7d_29 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_661ebb005e7d_29 (e : Evidence) :
    review check_661ebb005e7d_29 e = .allowed ↔ established check_661ebb005e7d_29 e :=
  established_iff check_661ebb005e7d_29 e
example : tests check_661ebb005e7d_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第四十三条（节选）　经业主大会同意，可以存放在街道办事处、乡镇人民政府指定的银行账户，并接受业主监督。
许可条件与完整事项
-/
def check_e2d60c21cc54_43 : Rule := ⟨.may, some "经业主大会同意", none, .none, "存放在街道办事处、乡镇人民政府指定的银行账户，并接受业主监督"⟩
theorem rule_e2d60c21cc54_43 (e : Evidence) :
    review check_e2d60c21cc54_43 e = .allowed ↔ established check_e2d60c21cc54_43 e :=
  established_iff check_e2d60c21cc54_43 e
example : tests check_e2d60c21cc54_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第三十条（节选）　市人民政府可以就电动自行车登记上牌和限期退出等事项，制定具体管理办法。
许可条件与完整事项
-/
def check_86e94c4effaf_30 : Rule := ⟨.may, none, some "市人民政府", .none, "就电动自行车登记上牌和限期退出等事项，制定具体管理办法"⟩
theorem rule_86e94c4effaf_30 (e : Evidence) :
    review check_86e94c4effaf_30 e = .allowed ↔ established check_86e94c4effaf_30 e :=
  established_iff check_86e94c4effaf_30 e
example : tests check_86e94c4effaf_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
