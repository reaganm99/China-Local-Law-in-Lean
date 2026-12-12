import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第十三条（节选）　供热行政主管部门可以根据气候变化情况，对采暖供热期作适当调整，按照程序报批后，向社会公布执行。
许可条件与依据
-/
def check_16409ff17925_13 : Rule := ⟨.may, none, some "供热行政主管部门", .basis "根据气候变化情况", "对采暖供热期作适当调整，按照程序报批后，向社会公布执行"⟩
theorem rule_16409ff17925_13 (e : Evidence) :
    review check_16409ff17925_13 e = .allowed ↔ established check_16409ff17925_13 e :=
  established_iff check_16409ff17925_13 e
example : tests check_16409ff17925_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第十九条（节选）　市人民代表大会专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_637dda4ef60e_19 : Rule := ⟨.may, some "市人民代表大会专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_637dda4ef60e_19 (e : Evidence) :
    review check_637dda4ef60e_19 e = .allowed ↔ established check_637dda4ef60e_19 e :=
  established_iff check_637dda4ef60e_19 e
example : tests check_637dda4ef60e_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第二十三条（节选）　市人民代表大会有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_637dda4ef60e_23 : Rule := ⟨.may, some "市人民代表大会有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_637dda4ef60e_23 (e : Evidence) :
    review check_637dda4ef60e_23 e = .allowed ↔ established check_637dda4ef60e_23 e :=
  established_iff check_637dda4ef60e_23 e
example : tests check_637dda4ef60e_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县级人民代表大会常务委员会可以向常务委员会提出地方性法规的解释要求。
许可条件与完整事项
-/
def check_637dda4ef60e_49 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县级人民代表大会常务委员会", .none, "向常务委员会提出地方性法规的解释要求"⟩
theorem rule_637dda4ef60e_49 (e : Evidence) :
    review check_637dda4ef60e_49 e = .allowed ↔ established check_637dda4ef60e_49 e :=
  established_iff check_637dda4ef60e_49 e
example : tests check_637dda4ef60e_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十一条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_637dda4ef60e_51 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_637dda4ef60e_51 (e : Evidence) :
    review check_637dda4ef60e_51 e = .allowed ↔ established check_637dda4ef60e_51 e :=
  established_iff check_637dda4ef60e_51 e
example : tests check_637dda4ef60e_51 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第六条（节选）　任何单位和个人有权对城市园林绿化工作提出意见建议，对破坏城市园林绿化及其设施的行为进行劝阻、投诉和举报。
行使条件与完整事项
-/
def check_5ffff0f50957_6 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对城市园林绿化工作提出意见建议，对破坏城市园林绿化及其设施的行为进行劝阻、投诉和举报"⟩
theorem rule_5ffff0f50957_6 (e : Evidence) :
    review check_5ffff0f50957_6 e = .entitled ↔ established check_5ffff0f50957_6 e :=
  established_iff check_5ffff0f50957_6 e
example : tests check_5ffff0f50957_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第二十三条（节选）　任何单位和个人有权对海绵城市建设管理工作提出意见建议，对破坏海绵城市设施的行为进行劝阻、投诉和举报。
行使条件与完整事项
-/
def check_fa3347508eea_23 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对海绵城市建设管理工作提出意见建议，对破坏海绵城市设施的行为进行劝阻、投诉和举报"⟩
theorem rule_fa3347508eea_23 (e : Evidence) :
    review check_fa3347508eea_23 e = .entitled ↔ established check_fa3347508eea_23 e :=
  established_iff check_fa3347508eea_23 e
example : tests check_fa3347508eea_23 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第二十五条（节选）　县级以上人民政府自然资源和规划、住房城乡建设、交通运输、水务等部门可以通过工程质量监督、技术审查等方式，对建设项目的海绵城市规划、设计、施工、竣工验收等环节进行监督管理。
许可条件与方式
-/
def check_fa3347508eea_25 : Rule := ⟨.may, none, some "县级以上人民政府自然资源和规划、住房城乡建设、交通运输、水务等部门", .method "通过工程质量监督、技术审查等方式", "对建设项目的海绵城市规划、设计、施工、竣工验收等环节进行监督管理"⟩
theorem rule_fa3347508eea_25 (e : Evidence) :
    review check_fa3347508eea_25 e = .allowed ↔ established check_fa3347508eea_25 e :=
  established_iff check_fa3347508eea_25 e
example : tests check_fa3347508eea_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第十九条（节选）　业主可以设立业主大会，选举业主委员会。
许可条件与完整事项
-/
def check_b1a783e046e3_19 : Rule := ⟨.may, none, some "业主", .none, "设立业主大会，选举业主委员会"⟩
theorem rule_b1a783e046e3_19 (e : Evidence) :
    review check_b1a783e046e3_19 e = .allowed ↔ established check_b1a783e046e3_19 e :=
  established_iff check_b1a783e046e3_19 e
example : tests check_b1a783e046e3_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
