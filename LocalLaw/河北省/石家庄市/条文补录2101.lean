import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第七条（节选）　市人才工作综合主管部门、人力资源和社会保障部门可以委托第三方机构对全市人才发展情况进行综合评估，并根据评估结果及时调整优化人才政策。
许可条件与完整事项
-/
def check_39923fbda589_7 : Rule := ⟨.may, none, some "市人才工作综合主管部门、人力资源和社会保障部门", .none, "委托第三方机构对全市人才发展情况进行综合评估，并根据评估结果及时调整优化人才政策"⟩
theorem rule_39923fbda589_7 (e : Evidence) :
    review check_39923fbda589_7 e = .allowed ↔ established check_39923fbda589_7 e :=
  established_iff check_39923fbda589_7 e
example : tests check_39923fbda589_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第十九条（节选）　高等院校、科研院所等事业单位专业技术人员经所在单位同意，可以在本市离岗创业。
许可条件与完整事项
-/
def check_39923fbda589_19 : Rule := ⟨.may, some "高等院校、科研院所等事业单位专业技术人员经所在单位同意", none, .none, "在本市离岗创业"⟩
theorem rule_39923fbda589_19 (e : Evidence) :
    review check_39923fbda589_19 e = .allowed ↔ established check_39923fbda589_19 e :=
  established_iff check_39923fbda589_19 e
example : tests check_39923fbda589_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第三十五条（节选）　企业事业单位可以对高层次人才、高技能人才实行协议工资制、项目工资制和年薪制等多种分配形式，提高科研人员薪酬。
许可条件与完整事项
-/
def check_39923fbda589_35 : Rule := ⟨.may, none, some "企业事业单位", .none, "对高层次人才、高技能人才实行协议工资制、项目工资制和年薪制等多种分配形式，提高科研人员薪酬"⟩
theorem rule_39923fbda589_35 (e : Evidence) :
    review check_39923fbda589_35 e = .allowed ↔ established check_39923fbda589_35 e :=
  established_iff check_39923fbda589_35 e
example : tests check_39923fbda589_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十八条（节选）　市、县（市、区）人民政府和有关部门可以通过政府购买服务的方式，委托社会力量提供公共体育标准研究、统计分析、信息平台建设、设施运营与管理，以及体育运动竞赛组织与实施、公益性体育培训、健身指导等公共体育服务，组织承办体育交流与推广等公益性体育活动。
许可条件与方式
-/
def check_538ab0144956_38 : Rule := ⟨.may, none, some "市、县（市、区）人民政府和有关部门", .method "通过政府购买服务的方式", "委托社会力量提供公共体育标准研究、统计分析、信息平台建设、设施运营与管理，以及体育运动竞赛组织与实施、公益性体育培训、健身指导等公共体育服务，组织承办体育交流与推广等公益性体育活动"⟩
theorem rule_538ab0144956_38 (e : Evidence) :
    review check_538ab0144956_38 e = .allowed ↔ established check_538ab0144956_38 e :=
  established_iff check_538ab0144956_38 e
example : tests check_538ab0144956_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第十八条（节选）　再生资源回收经营者可以通过电话、互联网等方式与单位和个人建立联系，提供便民、快捷的回收服务。
许可条件与完整事项
-/
def check_ec3a1caf3f7f_18 : Rule := ⟨.may, none, some "再生资源回收经营者", .none, "通过电话、互联网等方式与单位和个人建立联系，提供便民、快捷的回收服务"⟩
theorem rule_ec3a1caf3f7f_18 (e : Evidence) :
    review check_ec3a1caf3f7f_18 e = .allowed ↔ established check_ec3a1caf3f7f_18 e :=
  established_iff check_ec3a1caf3f7f_18 e
example : tests check_ec3a1caf3f7f_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三十七条（节选）　有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_9c707c404940_37 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_9c707c404940_37 (e : Evidence) :
    review check_9c707c404940_37 e = .allowed ↔ established check_9c707c404940_37 e :=
  established_iff check_9c707c404940_37 e
example : tests check_9c707c404940_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十五条（节选）　人大法制委员会统一审议时，可以邀请有关的专门委员会、市政府法制工作机构和有关部门列席会议，发表意见。
许可条件与完整事项
-/
def check_9c707c404940_45 : Rule := ⟨.may, some "人大法制委员会统一审议时", none, .none, "邀请有关的专门委员会、市政府法制工作机构和有关部门列席会议，发表意见"⟩
theorem rule_9c707c404940_45 (e : Evidence) :
    review check_9c707c404940_45 e = .allowed ↔ established check_9c707c404940_45 e :=
  established_iff check_9c707c404940_45 e
example : tests check_9c707c404940_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第七十四条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_9c707c404940_74 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_9c707c404940_74 (e : Evidence) :
    review check_9c707c404940_74 e = .allowed ↔ established check_9c707c404940_74 e :=
  established_iff check_9c707c404940_74 e
example : tests check_9c707c404940_74 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第三十条（节选）　市城乡规划主管部门可以推行规划行政审批与技术审查分离，提高城乡规划管理工作效能。
许可条件与完整事项
-/
def check_c9f8eb2faa87_30 : Rule := ⟨.may, none, some "市城乡规划主管部门", .none, "推行规划行政审批与技术审查分离，提高城乡规划管理工作效能"⟩
theorem rule_c9f8eb2faa87_30 (e : Evidence) :
    review check_c9f8eb2faa87_30 e = .allowed ↔ established check_c9f8eb2faa87_30 e :=
  established_iff check_c9f8eb2faa87_30 e
example : tests check_c9f8eb2faa87_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第二十七条（节选）　负有车辆停放秩序管理的部门可以与互联网租赁车辆运营企业签订管理协议，并通过制定考核办法等措施，落实协议相关内容。
许可条件与完整事项
-/
def check_8483990dde02_27 : Rule := ⟨.may, none, some "负有车辆停放秩序管理的部门", .none, "与互联网租赁车辆运营企业签订管理协议，并通过制定考核办法等措施，落实协议相关内容"⟩
theorem rule_8483990dde02_27 (e : Evidence) :
    review check_8483990dde02_27 e = .allowed ↔ established check_8483990dde02_27 e :=
  established_iff check_8483990dde02_27 e
example : tests check_8483990dde02_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第十条（节选）　市人民政府可以根据城市管理需要，依法对城市管理综合执法事项进行调整。
许可条件与依据
-/
def check_9a37abb5fb9a_10 : Rule := ⟨.may, none, some "市人民政府", .basis "根据城市管理需要", "依法对城市管理综合执法事项进行调整"⟩
theorem rule_9a37abb5fb9a_10 (e : Evidence) :
    review check_9a37abb5fb9a_10 e = .allowed ↔ established check_9a37abb5fb9a_10 e :=
  established_iff check_9a37abb5fb9a_10 e
example : tests check_9a37abb5fb9a_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第三十六条（节选）　城市管理综合行政执法部门根据具体情况，可以对违法行为人采取信息提醒、媒体曝光等方式进行处理；
许可条件与完整事项
-/
def check_9a37abb5fb9a_36 : Rule := ⟨.may, some "城市管理综合行政执法部门根据具体情况", none, .none, "对违法行为人采取信息提醒、媒体曝光等方式进行处理"⟩
theorem rule_9a37abb5fb9a_36 (e : Evidence) :
    review check_9a37abb5fb9a_36 e = .allowed ↔ established check_9a37abb5fb9a_36 e :=
  established_iff check_9a37abb5fb9a_36 e
example : tests check_9a37abb5fb9a_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三十二条（节选）　职工二百人以上的企业、事业单位、社会组织的工会可以设专职工会主席；
许可条件与完整事项
-/
def check_43637c5b48e4_32 : Rule := ⟨.may, none, some "职工二百人以上的企业、事业单位、社会组织的工会", .none, "设专职工会主席"⟩
theorem rule_43637c5b48e4_32 (e : Evidence) :
    review check_43637c5b48e4_32 e = .allowed ↔ established check_43637c5b48e4_32 e :=
  established_iff check_43637c5b48e4_32 e
example : tests check_43637c5b48e4_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第二十三条（节选）　根据正定古城保护需要，可以有序疏解非古城功能。
许可条件与完整事项
-/
def check_705e708effef_23 : Rule := ⟨.may, some "根据正定古城保护需要", none, .none, "有序疏解非古城功能"⟩
theorem rule_705e708effef_23 (e : Evidence) :
    review check_705e708effef_23 e = .allowed ↔ established check_705e708effef_23 e :=
  established_iff check_705e708effef_23 e
example : tests check_705e708effef_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十八条（节选）　正定县人民政府可以确定正定古城标识、标志，加强标识、标志的保护和利用。
许可条件与完整事项
-/
def check_705e708effef_38 : Rule := ⟨.may, none, some "正定县人民政府", .none, "确定正定古城标识、标志，加强标识、标志的保护和利用"⟩
theorem rule_705e708effef_38 (e : Evidence) :
    review check_705e708effef_38 e = .allowed ↔ established check_705e708effef_38 e :=
  established_iff check_705e708effef_38 e
example : tests check_705e708effef_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第四十六条（节选）　县级以上人民政府生活垃圾分类主管部门可以向社会公开选聘生活垃圾分类管理社会监督员，参与生活垃圾分类全过程管理的监督工作。
许可条件与完整事项
-/
def check_675c1008128c_46 : Rule := ⟨.may, none, some "县级以上人民政府生活垃圾分类主管部门", .none, "向社会公开选聘生活垃圾分类管理社会监督员，参与生活垃圾分类全过程管理的监督工作"⟩
theorem rule_675c1008128c_46 (e : Evidence) :
    review check_675c1008128c_46 e = .allowed ↔ established check_675c1008128c_46 e :=
  established_iff check_675c1008128c_46 e
example : tests check_675c1008128c_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第三十八条（节选）　市场监督管理部门可以根据企业的需要选派知识产权专员，为企业提供知识产权政策宣讲、纠纷应对、维权指导等服务。
许可条件与完整事项
-/
def check_5e48f562cb68_38 : Rule := ⟨.may, none, some "市场监督管理部门", .none, "根据企业的需要选派知识产权专员，为企业提供知识产权政策宣讲、纠纷应对、维权指导等服务"⟩
theorem rule_5e48f562cb68_38 (e : Evidence) :
    review check_5e48f562cb68_38 e = .allowed ↔ established check_5e48f562cb68_38 e :=
  established_iff check_5e48f562cb68_38 e
example : tests check_5e48f562cb68_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第九条（节选）　高新区根据发展需要，可以在机构编制部门核定的机构限额内自主设立、调整内设机构，按照管理权限和程序报机构编制部门备案。
许可条件与完整事项
-/
def check_cddf7c614ada_9 : Rule := ⟨.may, some "高新区根据发展需要", none, .none, "在机构编制部门核定的机构限额内自主设立、调整内设机构，按照管理权限和程序报机构编制部门备案"⟩
theorem rule_cddf7c614ada_9 (e : Evidence) :
    review check_cddf7c614ada_9 e = .allowed ↔ established check_cddf7c614ada_9 e :=
  established_iff check_cddf7c614ada_9 e
example : tests check_cddf7c614ada_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十条（节选）　经市人民政府批准，市人民政府有关部门可以在高新区设立派驻机构，市人民政府有关部门和管委会对派驻机构实行双重领导。
许可条件与完整事项
-/
def check_cddf7c614ada_10 : Rule := ⟨.may, some "经市人民政府批准", some "市人民政府有关部门", .none, "在高新区设立派驻机构，市人民政府有关部门和管委会对派驻机构实行双重领导"⟩
theorem rule_cddf7c614ada_10 (e : Evidence) :
    review check_cddf7c614ada_10 e = .allowed ↔ established check_cddf7c614ada_10 e :=
  established_iff check_cddf7c614ada_10 e
example : tests check_cddf7c614ada_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
