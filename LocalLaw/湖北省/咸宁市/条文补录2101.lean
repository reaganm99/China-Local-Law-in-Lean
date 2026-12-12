import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十九条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_e2c60e2ae236_19 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_e2c60e2ae236_19 (e : Evidence) :
    review check_e2c60e2ae236_19 e = .allowed ↔ established check_e2c60e2ae236_19 e :=
  established_iff check_e2c60e2ae236_19 e
example : tests check_e2c60e2ae236_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第三十六条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员、人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_e2c60e2ae236_36 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员、人民代表大会代表列席会议，发表意见"⟩
theorem rule_e2c60e2ae236_36 (e : Evidence) :
    review check_e2c60e2ae236_36 e = .allowed ↔ established check_e2c60e2ae236_36 e :=
  established_iff check_e2c60e2ae236_36 e
example : tests check_e2c60e2ae236_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第五十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县（市、区）人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_e2c60e2ae236_51 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_e2c60e2ae236_51 (e : Evidence) :
    review check_e2c60e2ae236_51 e = .allowed ↔ established check_e2c60e2ae236_51 e :=
  established_iff check_e2c60e2ae236_51 e
example : tests check_e2c60e2ae236_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十五条（节选）　村（居）民委员会可以依法组织村（居）民制定村规民约（居民公约），对生活垃圾清扫责任、源头减量、分类投放以及奖惩措施等作出规定。
许可条件与完整事项
-/
def check_1e8ce9ade0f5_15 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "依法组织村（居）民制定村规民约（居民公约），对生活垃圾清扫责任、源头减量、分类投放以及奖惩措施等作出规定"⟩
theorem rule_1e8ce9ade0f5_15 (e : Evidence) :
    review check_1e8ce9ade0f5_15 e = .allowed ↔ established check_1e8ce9ade0f5_15 e :=
  established_iff check_1e8ce9ade0f5_15 e
example : tests check_1e8ce9ade0f5_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第三十八条（节选）　市、县（市、区）人民政府根据城市管理的需要，可以依法对废品回收、车辆维修和清洗、石材加工、金属加工、殡葬用品、物流等经营项目进行统筹协调、合理布局。
许可条件与完整事项
-/
def check_750efd66a66d_38 : Rule := ⟨.may, some "市、县（市、区）人民政府根据城市管理的需要", none, .none, "依法对废品回收、车辆维修和清洗、石材加工、金属加工、殡葬用品、物流等经营项目进行统筹协调、合理布局"⟩
theorem rule_750efd66a66d_38 (e : Evidence) :
    review check_750efd66a66d_38 e = .allowed ↔ established check_750efd66a66d_38 e :=
  established_iff check_750efd66a66d_38 e
example : tests check_750efd66a66d_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
