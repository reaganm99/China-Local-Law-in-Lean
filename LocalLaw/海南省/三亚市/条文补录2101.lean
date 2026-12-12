import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第三十一条（节选）　有关专门委员会可以对列入大会议程的地方性法规案进行审议，向主席团提出审议意见，印发会议。
许可条件与完整事项
-/
def check_f499fe853f4c_31 : Rule := ⟨.may, none, some "有关专门委员会", .none, "对列入大会议程的地方性法规案进行审议，向主席团提出审议意见，印发会议"⟩
theorem rule_f499fe853f4c_31 (e : Evidence) :
    review check_f499fe853f4c_31 e = .allowed ↔ established check_f499fe853f4c_31 e :=
  established_iff check_f499fe853f4c_31 e
example : tests check_f499fe853f4c_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第九条（节选）　征信机构可以依法采集旅游市场严重失信主体名单信息，并向金融机构提供查询。
许可条件与完整事项
-/
def check_d585718991e0_9 : Rule := ⟨.may, none, some "征信机构", .none, "依法采集旅游市场严重失信主体名单信息，并向金融机构提供查询"⟩
theorem rule_d585718991e0_9 (e : Evidence) :
    review check_d585718991e0_9 e = .allowed ↔ established check_d585718991e0_9 e :=
  established_iff check_d585718991e0_9 e
example : tests check_d585718991e0_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第八条（节选）　市人民代表大会常务委员会可以听取和审议市人民政府关于白鹭公园规划管理的专项工作报告，常务委员会组成人员的审议意见交由市人民政府研究处理。
许可条件与完整事项
-/
def check_0ceddbb4cf84_8 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "听取和审议市人民政府关于白鹭公园规划管理的专项工作报告，常务委员会组成人员的审议意见交由市人民政府研究处理"⟩
theorem rule_0ceddbb4cf84_8 (e : Evidence) :
    review check_0ceddbb4cf84_8 e = .allowed ↔ established check_0ceddbb4cf84_8 e :=
  established_iff check_0ceddbb4cf84_8 e
example : tests check_0ceddbb4cf84_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第八条（节选）　市环境卫生主管部门可以根据经济社会发展需求，以及有关法人和其他组织提出的特许经营项目建议等，提出餐厨垃圾收运、处置项目特许经营实施方案。
许可条件与依据
-/
def check_fcd175a53953_8 : Rule := ⟨.may, none, some "市环境卫生主管部门", .basis "根据经济社会发展需求", "以及有关法人和其他组织提出的特许经营项目建议等，提出餐厨垃圾收运、处置项目特许经营实施方案"⟩
theorem rule_fcd175a53953_8 (e : Evidence) :
    review check_fcd175a53953_8 e = .allowed ↔ established check_fcd175a53953_8 e :=
  established_iff check_fcd175a53953_8 e
example : tests check_fcd175a53953_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第九条（节选）　常务委员会会议举行前，市人民代表大会有关专门委员会和常务委员会工作机构可以组织调研、视察等活动，并根据需要邀请常务委员会组成人员、市人民代表大会代表参加，为常务委员会会议审议做好准备。
许可条件与完整事项
-/
def check_5c7e6830570b_9 : Rule := ⟨.may, some "常务委员会会议举行前", some "市人民代表大会有关专门委员会和常务委员会工作机构", .none, "组织调研、视察等活动，并根据需要邀请常务委员会组成人员、市人民代表大会代表参加，为常务委员会会议审议做好准备"⟩
theorem rule_5c7e6830570b_9 (e : Evidence) :
    review check_5c7e6830570b_9 e = .allowed ↔ established check_5c7e6830570b_9 e :=
  established_iff check_5c7e6830570b_9 e
example : tests check_5c7e6830570b_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
