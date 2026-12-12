import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第二十七条（节选）　上级工会可以指导、帮助产业工人建立工会。
许可条件与完整事项
-/
def check_9dd47e6b6c41_27 : Rule := ⟨.may, none, some "上级工会", .none, "指导、帮助产业工人建立工会"⟩
theorem rule_9dd47e6b6c41_27 (e : Evidence) :
    review check_9dd47e6b6c41_27 e = .allowed ↔ established check_9dd47e6b6c41_27 e :=
  established_iff check_9dd47e6b6c41_27 e
example : tests check_9dd47e6b6c41_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第十四条（节选）　主任会议可以根据经济社会发展、全面深化改革要求、国家和省立法情况以及代表议案、建议等对立法规划、立法计划进行调整。
许可条件与完整事项
-/
def check_293e5007a7be_14 : Rule := ⟨.may, none, some "主任会议", .none, "根据经济社会发展、全面深化改革要求、国家和省立法情况以及代表议案、建议等对立法规划、立法计划进行调整"⟩
theorem rule_293e5007a7be_14 (e : Evidence) :
    review check_293e5007a7be_14 e = .allowed ↔ established check_293e5007a7be_14 e :=
  established_iff check_293e5007a7be_14 e
example : tests check_293e5007a7be_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第二十四条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_293e5007a7be_24 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_293e5007a7be_24 (e : Evidence) :
    review check_293e5007a7be_24 e = .allowed ↔ established check_293e5007a7be_24 e :=
  established_iff check_293e5007a7be_24 e
example : tests check_293e5007a7be_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第六条（节选）　安全生产委员会可以根据需要设立专业委员会，对重点行业、领域安全生产工作实施统筹、协调、指导。
许可条件与完整事项
-/
def check_e7605cb52c4c_6 : Rule := ⟨.may, none, some "安全生产委员会", .none, "根据需要设立专业委员会，对重点行业、领域安全生产工作实施统筹、协调、指导"⟩
theorem rule_e7605cb52c4c_6 (e : Evidence) :
    review check_e7605cb52c4c_6 e = .allowed ↔ established check_e7605cb52c4c_6 e :=
  established_iff check_e7605cb52c4c_6 e
example : tests check_e7605cb52c4c_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第四十五条（节选）　负有安全生产监督管理职责的部门可以通过购买服务的方式，聘请具备相应资质的单位、专业技术人员，参与安全生产监督检查、事故隐患排查治理等工作。
许可条件与方式
-/
def check_e7605cb52c4c_45 : Rule := ⟨.may, none, some "负有安全生产监督管理职责的部门", .method "通过购买服务的方式", "聘请具备相应资质的单位、专业技术人员，参与安全生产监督检查、事故隐患排查治理等工作"⟩
theorem rule_e7605cb52c4c_45 (e : Evidence) :
    review check_e7605cb52c4c_45 e = .allowed ↔ established check_e7605cb52c4c_45 e :=
  established_iff check_e7605cb52c4c_45 e
example : tests check_e7605cb52c4c_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第十三条（节选）　市社会信用综合管理部门可以会同行业领域信用管理部门依据本市地方性法规的规定，编制适用于本市的地方公共信用信息补充目录，提请社会信用体系建设领导小组会议审定后向社会公布。
许可条件与完整事项
-/
def check_5079ded6f420_13 : Rule := ⟨.may, none, some "市社会信用综合管理部门", .none, "会同行业领域信用管理部门依据本市地方性法规的规定，编制适用于本市的地方公共信用信息补充目录，提请社会信用体系建设领导小组会议审定后向社会公布"⟩
theorem rule_5079ded6f420_13 (e : Evidence) :
    review check_5079ded6f420_13 e = .allowed ↔ established check_5079ded6f420_13 e :=
  established_iff check_5079ded6f420_13 e
example : tests check_5079ded6f420_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
