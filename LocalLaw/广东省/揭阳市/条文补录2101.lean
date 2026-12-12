import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第十条（节选）　任何单位和个人有权对破坏揭阳古城的行为进行劝阻和向有关部门投诉举报，对揭阳古城保护提出意见和建议。
行使条件与完整事项
-/
def check_be9b879c95b4_10 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对破坏揭阳古城的行为进行劝阻和向有关部门投诉举报，对揭阳古城保护提出意见和建议"⟩
theorem rule_be9b879c95b4_10 (e : Evidence) :
    review check_be9b879c95b4_10 e = .entitled ↔ established check_be9b879c95b4_10 e :=
  established_iff check_be9b879c95b4_10 e
example : tests check_be9b879c95b4_10 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第四十三条（节选）　业主大会决定选聘物业服务人提供物业服务的，可以通过招标等方式选聘物业服务人，鼓励通过政府公共资源招标平台，以公开招标的方式选聘物业服务人。
许可条件与完整事项
-/
def check_a0526a89e243_43 : Rule := ⟨.may, some "业主大会决定选聘物业服务人提供物业服务的", none, .none, "通过招标等方式选聘物业服务人，鼓励通过政府公共资源招标平台，以公开招标的方式选聘物业服务人"⟩
theorem rule_a0526a89e243_43 (e : Evidence) :
    review check_a0526a89e243_43 e = .allowed ↔ established check_a0526a89e243_43 e :=
  established_iff check_a0526a89e243_43 e
example : tests check_a0526a89e243_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第九条（节选）　市、县（市、区）绿化委员会及有条件的单位可以因地制宜，建立义务植树基地。
许可条件与完整事项
-/
def check_1c6400d2e016_9 : Rule := ⟨.may, none, some "市、县（市、区）绿化委员会及有条件的单位", .none, "因地制宜，建立义务植树基地"⟩
theorem rule_1c6400d2e016_9 (e : Evidence) :
    review check_1c6400d2e016_9 e = .allowed ↔ established check_1c6400d2e016_9 e :=
  established_iff check_1c6400d2e016_9 e
example : tests check_1c6400d2e016_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第二十五条（节选）　有关专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_7c8889f3aa24_25 : Rule := ⟨.may, some "有关专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_7c8889f3aa24_25 (e : Evidence) :
    review check_7c8889f3aa24_25 e = .allowed ↔ established check_7c8889f3aa24_25 e :=
  established_iff check_7c8889f3aa24_25 e
example : tests check_7c8889f3aa24_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第六十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_7c8889f3aa24_69 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_7c8889f3aa24_69 (e : Evidence) :
    review check_7c8889f3aa24_69 e = .allowed ↔ established check_7c8889f3aa24_69 e :=
  established_iff check_7c8889f3aa24_69 e
example : tests check_7c8889f3aa24_69 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第八十条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_7c8889f3aa24_80 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_7c8889f3aa24_80 (e : Evidence) :
    review check_7c8889f3aa24_80 e = .allowed ↔ established check_7c8889f3aa24_80 e :=
  established_iff check_7c8889f3aa24_80 e
example : tests check_7c8889f3aa24_80 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第六条（节选）　根据市容管理工作需要，市人民政府可以结合本地具体情况，依法制定严于国家规定的本市城市容貌标准，并向社会公布。
许可条件与依据
-/
def check_08d869833df1_6 : Rule := ⟨.may, some "根据市容管理工作需要", some "市人民政府", .basis "结合本地具体情况", "依法制定严于国家规定的本市城市容貌标准，并向社会公布"⟩
theorem rule_08d869833df1_6 (e : Evidence) :
    review check_08d869833df1_6 e = .allowed ↔ established check_08d869833df1_6 e :=
  established_iff check_08d869833df1_6 e
example : tests check_08d869833df1_6 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第九条（节选）　根据潮剧资源调查情况和实际工作需要，市人民政府可以建立潮剧资源保护清单，将能够体现潮剧优秀传统文化并具有较高历史、文学、艺术价值的项目，列入清单加强保护。
许可条件与完整事项
-/
def check_2b20791d0025_9 : Rule := ⟨.may, some "根据潮剧资源调查情况和实际工作需要", some "市人民政府", .none, "建立潮剧资源保护清单，将能够体现潮剧优秀传统文化并具有较高历史、文学、艺术价值的项目，列入清单加强保护"⟩
theorem rule_2b20791d0025_9 (e : Evidence) :
    review check_2b20791d0025_9 e = .allowed ↔ established check_2b20791d0025_9 e :=
  established_iff check_2b20791d0025_9 e
example : tests check_2b20791d0025_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
