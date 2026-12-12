import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第九条（节选）　市、县（区）人民政府可以根据城市功能定位、发展规划以及环保安全等相关规定，按照规定的权限和程序制定产业引导政策，并向社会公布。
许可条件与依据
-/
def check_4042fff46363_9 : Rule := ⟨.may, none, some "市、县（区）人民政府", .basis "根据城市功能定位、发展规划以及环保安全等相关规定", "按照规定的权限和程序制定产业引导政策，并向社会公布"⟩
theorem rule_4042fff46363_9 (e : Evidence) :
    review check_4042fff46363_9 e = .allowed ↔ established check_4042fff46363_9 e :=
  established_iff check_4042fff46363_9 e
example : tests check_4042fff46363_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十九条（节选）　市、县（区）人民代表大会常务委员会可以通过听取和审议专项工作报告、规范性文件备案审查、专题询问、质询、特定问题调查等方式，对优化营商环境工作进行监督。
许可条件与方式
-/
def check_4042fff46363_59 : Rule := ⟨.may, none, some "市、县（区）人民代表大会常务委员会", .method "通过听取和审议专项工作报告、规范性文件备案审查、专题询问、质询、特定问题调查等方式", "对优化营商环境工作进行监督"⟩
theorem rule_4042fff46363_59 (e : Evidence) :
    review check_4042fff46363_59 e = .allowed ↔ established check_4042fff46363_59 e :=
  established_iff check_4042fff46363_59 e
example : tests check_4042fff46363_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第二十七条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_a839ff582847_27 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_a839ff582847_27 (e : Evidence) :
    review check_a839ff582847_27 e = .allowed ↔ established check_a839ff582847_27 e :=
  established_iff check_a839ff582847_27 e
example : tests check_a839ff582847_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第四十五条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_a839ff582847_45 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_a839ff582847_45 (e : Evidence) :
    review check_a839ff582847_45 e = .allowed ↔ established check_a839ff582847_45 e :=
  established_iff check_a839ff582847_45 e
example : tests check_a839ff582847_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第七条（节选）　任何单位和个人有权对污染大气环境的行为，以及不依法履行大气污染防治监督管理职责的行为进行举报。
行使条件与完整事项
-/
def check_e9af02c37e22_7 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对污染大气环境的行为，以及不依法履行大气污染防治监督管理职责的行为进行举报"⟩
theorem rule_e9af02c37e22_7 (e : Evidence) :
    review check_e9af02c37e22_7 e = .entitled ↔ established check_e9af02c37e22_7 e :=
  established_iff check_e9af02c37e22_7 e
example : tests check_e9af02c37e22_7 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第二十五条（节选）　市人民政府可以划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大高污染燃料禁燃区范围。
许可条件与完整事项
-/
def check_e9af02c37e22_25 : Rule := ⟨.may, none, some "市人民政府", .none, "划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大高污染燃料禁燃区范围"⟩
theorem rule_e9af02c37e22_25 (e : Evidence) :
    review check_e9af02c37e22_25 e = .allowed ↔ established check_e9af02c37e22_25 e :=
  established_iff check_e9af02c37e22_25 e
example : tests check_e9af02c37e22_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第四十条（节选）　业主委员会可以根据业主满意度测评情况，组织召开业主大会依法解聘、更换物业服务人。
许可条件与依据
-/
def check_690be2bd64f6_40 : Rule := ⟨.may, none, some "业主委员会", .basis "根据业主满意度测评情况", "组织召开业主大会依法解聘、更换物业服务人"⟩
theorem rule_690be2bd64f6_40 (e : Evidence) :
    review check_690be2bd64f6_40 e = .allowed ↔ established check_690be2bd64f6_40 e :=
  established_iff check_690be2bd64f6_40 e
example : tests check_690be2bd64f6_40 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
