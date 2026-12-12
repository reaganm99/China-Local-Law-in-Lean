import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第十四条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_64a97f9c26ef_14 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_64a97f9c26ef_14 (e : Evidence) :
    review check_64a97f9c26ef_14 e = .allowed ↔ established check_64a97f9c26ef_14 e :=
  established_iff check_64a97f9c26ef_14 e
example : tests check_64a97f9c26ef_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第三十条（节选）　根据需要，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_64a97f9c26ef_30 : Rule := ⟨.may, some "根据需要", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_64a97f9c26ef_30 (e : Evidence) :
    review check_64a97f9c26ef_30 e = .allowed ↔ established check_64a97f9c26ef_30 e :=
  established_iff check_64a97f9c26ef_30 e
example : tests check_64a97f9c26ef_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第四十五条（节选）　市人民政府有关部门在公开招聘乡镇人民政府、街道办事处事业单位工作人员时，可以按照相关规定设置一定数量的社区工作者专门岗位，用于定向招聘。
许可条件与完整事项
-/
def check_f0e6ee2ddbb1_45 : Rule := ⟨.may, some "市人民政府有关部门在公开招聘乡镇人民政府、街道办事处事业单位工作人员时", none, .none, "按照相关规定设置一定数量的社区工作者专门岗位，用于定向招聘"⟩
theorem rule_f0e6ee2ddbb1_45 (e : Evidence) :
    review check_f0e6ee2ddbb1_45 e = .allowed ↔ established check_f0e6ee2ddbb1_45 e :=
  established_iff check_f0e6ee2ddbb1_45 e
example : tests check_f0e6ee2ddbb1_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三十七条（节选）　市、县（区）人民政府及其有关部门可以通过政府购买服务等方式，支持符合条件的社会组织发挥专业服务功能，参与平安建设示范创建等工作。
许可条件与方式
-/
def check_f044ec505346_37 : Rule := ⟨.may, none, some "市、县（区）人民政府及其有关部门", .method "通过政府购买服务等方式", "支持符合条件的社会组织发挥专业服务功能，参与平安建设示范创建等工作"⟩
theorem rule_f044ec505346_37 (e : Evidence) :
    review check_f044ec505346_37 e = .allowed ↔ established check_f044ec505346_37 e :=
  established_iff check_f044ec505346_37 e
example : tests check_f044ec505346_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第二十五条（节选）　市、县（区）人民政府可以发起建立河湟文化保护基金，支持河湟文化保护事业。
许可条件与完整事项
-/
def check_1d37096abfea_25 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "发起建立河湟文化保护基金，支持河湟文化保护事业"⟩
theorem rule_1d37096abfea_25 (e : Evidence) :
    review check_1d37096abfea_25 e = .allowed ↔ established check_1d37096abfea_25 e :=
  established_iff check_1d37096abfea_25 e
example : tests check_1d37096abfea_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十九条（节选）　村民委员会可以通过与村民签订清洁美化责任书等方式，引导村民主动清洁美化村庄环境。
许可条件与方式
-/
def check_8935f8495fab_29 : Rule := ⟨.may, none, some "村民委员会", .method "通过与村民签订清洁美化责任书等方式", "引导村民主动清洁美化村庄环境"⟩
theorem rule_8935f8495fab_29 (e : Evidence) :
    review check_8935f8495fab_29 e = .allowed ↔ established check_8935f8495fab_29 e :=
  established_iff check_8935f8495fab_29 e
example : tests check_8935f8495fab_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
