import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第五条（节选）　代表可以围绕全市政治、经济、文化、生态文明建设和社会生活中的重大问题以及人民群众普遍关心关注的问题，在深入了解人民群众意见、要求以及有关情况的基础上，对市人民代表大会及其常务委员会，市人民政府及其部门、市监察委员会、市中级人民法院、市人民检察院和其他机关、组织的工作提出建议、批评和意见。
许可条件与完整事项
-/
def check_521b9a902060_5 : Rule := ⟨.may, none, some "代表", .none, "围绕全市政治、经济、文化、生态文明建设和社会生活中的重大问题以及人民群众普遍关心关注的问题，在深入了解人民群众意见、要求以及有关情况的基础上，对市人民代表大会及其常务委员会，市人民政府及其部门、市监察委员会、市中级人民法院、市人民检察院和其他机关、组织的工作提出建议、批评和意见"⟩
theorem rule_521b9a902060_5 (e : Evidence) :
    review check_521b9a902060_5 e = .allowed ↔ established check_521b9a902060_5 e :=
  established_iff check_521b9a902060_5 e
example : tests check_521b9a902060_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第十六条（节选）　业主户数超过三百户的，可以成立业主代表大会，履行业主大会的职责。
许可条件与完整事项
-/
def check_80715d826da0_16 : Rule := ⟨.may, some "业主户数超过三百户的", none, .none, "成立业主代表大会，履行业主大会的职责"⟩
theorem rule_80715d826da0_16 (e : Evidence) :
    review check_80715d826da0_16 e = .allowed ↔ established check_80715d826da0_16 e :=
  established_iff check_80715d826da0_16 e
example : tests check_80715d826da0_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第二十四条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_c2deb917b3d7_24 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_c2deb917b3d7_24 (e : Evidence) :
    review check_c2deb917b3d7_24 e = .allowed ↔ established check_c2deb917b3d7_24 e :=
  established_iff check_c2deb917b3d7_24 e
example : tests check_c2deb917b3d7_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第六十四条（节选）　常务委员会可以与淮海经济区相关城市建立区域协同立法工作机制，协同开展立法项目立项论证、调研起草、征求意见、草案修改、执法检查、立法后评估等工作。
许可条件与完整事项
-/
def check_c2deb917b3d7_64 : Rule := ⟨.may, none, some "常务委员会", .none, "与淮海经济区相关城市建立区域协同立法工作机制，协同开展立法项目立项论证、调研起草、征求意见、草案修改、执法检查、立法后评估等工作"⟩
theorem rule_c2deb917b3d7_64 (e : Evidence) :
    review check_c2deb917b3d7_64 e = .allowed ↔ established check_c2deb917b3d7_64 e :=
  established_iff check_c2deb917b3d7_64 e
example : tests check_c2deb917b3d7_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第七十一条（节选）　常务委员会可以聘请具有专业知识和实践经验的专家，针对立法涉及的重大利益调整、制度设计和其他专业问题，提出咨询论证意见。
许可条件与完整事项
-/
def check_c2deb917b3d7_71 : Rule := ⟨.may, none, some "常务委员会", .none, "聘请具有专业知识和实践经验的专家，针对立法涉及的重大利益调整、制度设计和其他专业问题，提出咨询论证意见"⟩
theorem rule_c2deb917b3d7_71 (e : Evidence) :
    review check_c2deb917b3d7_71 e = .allowed ↔ established check_c2deb917b3d7_71 e :=
  established_iff check_c2deb917b3d7_71 e
example : tests check_c2deb917b3d7_71 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第十二条（节选）　自然资源和规划主管部门和其他有关部门可以依据城市、镇总体规划，编制有关专项规划，报本级人民政府审批。
许可条件与依据
-/
def check_759c76a728db_12 : Rule := ⟨.may, none, some "自然资源和规划主管部门和其他有关部门", .basis "依据城市、镇总体规划", "编制有关专项规划，报本级人民政府审批"⟩
theorem rule_759c76a728db_12 (e : Evidence) :
    review check_759c76a728db_12 e = .allowed ↔ established check_759c76a728db_12 e :=
  established_iff check_759c76a728db_12 e
example : tests check_759c76a728db_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四十四条（节选）　快递行业工会组织、企业代表组织可以就快递从业人员最低劳动报酬标准和劳动报酬调整幅度等，依法开展行业性集体协商。
许可条件与完整事项
-/
def check_6d93102ff9e3_44 : Rule := ⟨.may, none, some "快递行业工会组织、企业代表组织", .none, "就快递从业人员最低劳动报酬标准和劳动报酬调整幅度等，依法开展行业性集体协商"⟩
theorem rule_6d93102ff9e3_44 (e : Evidence) :
    review check_6d93102ff9e3_44 e = .allowed ↔ established check_6d93102ff9e3_44 e :=
  established_iff check_6d93102ff9e3_44 e
example : tests check_6d93102ff9e3_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第三十六条（节选）　市、县（市）、区人民政府可以设立消防公益资金，用于开展消防公益活动，补助因参加灭火、应急救援而受伤、患病、致残的人员和死亡人员亲属。
许可条件与完整事项
-/
def check_87418de26d2b_36 : Rule := ⟨.may, none, some "市、县（市）、区人民政府", .none, "设立消防公益资金，用于开展消防公益活动，补助因参加灭火、应急救援而受伤、患病、致残的人员和死亡人员亲属"⟩
theorem rule_87418de26d2b_36 (e : Evidence) :
    review check_87418de26d2b_36 e = .allowed ↔ established check_87418de26d2b_36 e :=
  established_iff check_87418de26d2b_36 e
example : tests check_87418de26d2b_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十五条（节选）　管理责任人可以根据可回收物、有害垃圾的种类和处理利用需要，细化设置收集容器。
许可条件与依据
-/
def check_ccf36245318f_25 : Rule := ⟨.may, none, some "管理责任人", .basis "根据可回收物、有害垃圾的种类和处理利用需要", "细化设置收集容器"⟩
theorem rule_ccf36245318f_25 (e : Evidence) :
    review check_ccf36245318f_25 e = .allowed ↔ established check_ccf36245318f_25 e :=
  established_iff check_ccf36245318f_25 e
example : tests check_ccf36245318f_25 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第三十六条（节选）　市、县（市）、区人民政府及其有关部门可以与淮海经济区相关市、县级人民政府及其有关部门协商建立跨行政区域生活垃圾管理工作机制，统筹规划制定、设施建设、生活垃圾转移等工作。
许可条件与完整事项
-/
def check_ccf36245318f_36 : Rule := ⟨.may, none, some "市、县（市）、区人民政府及其有关部门", .none, "与淮海经济区相关市、县级人民政府及其有关部门协商建立跨行政区域生活垃圾管理工作机制，统筹规划制定、设施建设、生活垃圾转移等工作"⟩
theorem rule_ccf36245318f_36 (e : Evidence) :
    review check_ccf36245318f_36 e = .allowed ↔ established check_ccf36245318f_36 e :=
  established_iff check_ccf36245318f_36 e
example : tests check_ccf36245318f_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第六条（节选）　政府法制工作机构可以根据实际需要聘请行政执法特邀监督员，并明确特邀监督员的监督职责。
许可条件与完整事项
-/
def check_e3947e19bafc_6 : Rule := ⟨.may, none, some "政府法制工作机构", .none, "根据实际需要聘请行政执法特邀监督员，并明确特邀监督员的监督职责"⟩
theorem rule_e3947e19bafc_6 (e : Evidence) :
    review check_e3947e19bafc_6 e = .allowed ↔ established check_e3947e19bafc_6 e :=
  established_iff check_e3947e19bafc_6 e
example : tests check_e3947e19bafc_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
