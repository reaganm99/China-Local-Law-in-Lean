import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第八条（节选）　市人民代表大会及其常务委员会可以根据区域、流域协调发展的需要，建立协同立法工作机制，协同制定地方性法规，在有关区域、流域内实施。
许可条件与依据
-/
def check_f063caa8ad81_8 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", .basis "根据区域、流域协调发展的需要", "建立协同立法工作机制，协同制定地方性法规，在有关区域、流域内实施"⟩
theorem rule_f063caa8ad81_8 (e : Evidence) :
    review check_f063caa8ad81_8 e = .allowed ↔ established check_f063caa8ad81_8 e :=
  established_iff check_f063caa8ad81_8 e
example : tests check_f063caa8ad81_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第十六条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_f063caa8ad81_16 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_f063caa8ad81_16 (e : Evidence) :
    review check_f063caa8ad81_16 e = .allowed ↔ established check_f063caa8ad81_16 e :=
  established_iff check_f063caa8ad81_16 e
example : tests check_f063caa8ad81_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第三十三条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员、人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_f063caa8ad81_33 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员、人民代表大会代表列席会议，发表意见"⟩
theorem rule_f063caa8ad81_33 (e : Evidence) :
    review check_f063caa8ad81_33 e = .allowed ↔ established check_f063caa8ad81_33 e :=
  established_iff check_f063caa8ad81_33 e
example : tests check_f063caa8ad81_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第四十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县（市、区）人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_f063caa8ad81_49 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_f063caa8ad81_49 (e : Evidence) :
    review check_f063caa8ad81_49 e = .allowed ↔ established check_f063caa8ad81_49 e :=
  established_iff check_f063caa8ad81_49 e
example : tests check_f063caa8ad81_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十三条（节选）　对危险房屋采取成片改造方式解危的，市、县（市、区）人民政府可以依照有关法律、法规的规定，有计划地组织实施。
许可条件与依据
-/
def check_706422380809_33 : Rule := ⟨.may, some "对危险房屋采取成片改造方式解危的", some "市、县（市、区）人民政府", .basis "依照有关法律、法规的规定", "有计划地组织实施"⟩
theorem rule_706422380809_33 (e : Evidence) :
    review check_706422380809_33 e = .allowed ↔ established check_706422380809_33 e :=
  established_iff check_706422380809_33 e
example : tests check_706422380809_33 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十六条（节选）　县（市、区）人民政府根据质量、价格和维护的相关要求，可以组织集中采购土建施工、电梯安装、工程监理和维护保养等服务，降低建设和维护成本。
许可条件与完整事项
-/
def check_5f2d3d3fe0f5_26 : Rule := ⟨.may, some "县（市、区）人民政府根据质量、价格和维护的相关要求", none, .none, "组织集中采购土建施工、电梯安装、工程监理和维护保养等服务，降低建设和维护成本"⟩
theorem rule_5f2d3d3fe0f5_26 (e : Evidence) :
    review check_5f2d3d3fe0f5_26 e = .allowed ↔ established check_5f2d3d3fe0f5_26 e :=
  established_iff check_5f2d3d3fe0f5_26 e
example : tests check_5f2d3d3fe0f5_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
