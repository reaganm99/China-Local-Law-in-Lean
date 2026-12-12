import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第十四条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_7e740532c39c_14 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_7e740532c39c_14 (e : Evidence) :
    review check_7e740532c39c_14 e = .allowed ↔ established check_7e740532c39c_14 e :=
  established_iff check_7e740532c39c_14 e
example : tests check_7e740532c39c_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第六条（节选）　任何单位和个人有权对城乡规划的制定、实施、修改和监督检查提出意见和建议，就涉及其利害关系的建设活动是否符合城乡规划要求，向市县人民政府自然资源规划主管部门查询。
行使条件与完整事项
-/
def check_162beafa22b5_6 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对城乡规划的制定、实施、修改和监督检查提出意见和建议，就涉及其利害关系的建设活动是否符合城乡规划要求，向市县人民政府自然资源规划主管部门查询"⟩
theorem rule_162beafa22b5_6 (e : Evidence) :
    review check_162beafa22b5_6 e = .entitled ↔ established check_162beafa22b5_6 e :=
  established_iff check_162beafa22b5_6 e
example : tests check_162beafa22b5_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第二十一条（节选）　市、县（区）市政设施行政主管部门可以引入市政设施养护维修市场竞争机制，通过市场竞争机制确定的市政设施养护维修单位负责市政设施养护维修工作。
许可条件与完整事项
-/
def check_972e51a6eb71_21 : Rule := ⟨.may, none, some "市、县（区）市政设施行政主管部门", .none, "引入市政设施养护维修市场竞争机制，通过市场竞争机制确定的市政设施养护维修单位负责市政设施养护维修工作"⟩
theorem rule_972e51a6eb71_21 (e : Evidence) :
    review check_972e51a6eb71_21 e = .allowed ↔ established check_972e51a6eb71_21 e :=
  established_iff check_972e51a6eb71_21 e
example : tests check_972e51a6eb71_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第四十三条（节选）　因不可抗力致使树木严重危及城市道路照明设施安全运行的，市、县（区）市政设施管理维护机构和养护维修单位可以采取紧急措施进行修剪，并及时报告园林绿化主管部门。
许可条件与完整事项
-/
def check_972e51a6eb71_43 : Rule := ⟨.may, some "因不可抗力致使树木严重危及城市道路照明设施安全运行的", some "市、县（区）市政设施管理维护机构和养护维修单位", .none, "采取紧急措施进行修剪，并及时报告园林绿化主管部门"⟩
theorem rule_972e51a6eb71_43 (e : Evidence) :
    review check_972e51a6eb71_43 e = .allowed ↔ established check_972e51a6eb71_43 e :=
  established_iff check_972e51a6eb71_43 e
example : tests check_972e51a6eb71_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第三十四条（节选）　物业管理区域分期开发的，可以在分期开发期间成立业主大会，选举产生业主委员会，并为后期开发的物业预留业主委员会委员名额。
许可条件与完整事项
-/
def check_0e50ab69a8e7_34 : Rule := ⟨.may, some "物业管理区域分期开发的", none, .none, "在分期开发期间成立业主大会，选举产生业主委员会，并为后期开发的物业预留业主委员会委员名额"⟩
theorem rule_0e50ab69a8e7_34 (e : Evidence) :
    review check_0e50ab69a8e7_34 e = .allowed ↔ established check_0e50ab69a8e7_34 e :=
  established_iff check_0e50ab69a8e7_34 e
example : tests check_0e50ab69a8e7_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
