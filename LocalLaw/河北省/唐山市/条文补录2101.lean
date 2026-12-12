import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第十条（节选）　村民委员会和居民委员会可以建立健身点，加强健身活动骨干队伍建设，并根据各自特点，组织村民、居民开展小型多样的健身活动。
许可条件与完整事项
-/
def check_3a09da08384f_10 : Rule := ⟨.may, none, some "村民委员会和居民委员会", .none, "建立健身点，加强健身活动骨干队伍建设，并根据各自特点，组织村民、居民开展小型多样的健身活动"⟩
theorem rule_3a09da08384f_10 (e : Evidence) :
    review check_3a09da08384f_10 e = .allowed ↔ established check_3a09da08384f_10 e :=
  established_iff check_3a09da08384f_10 e
example : tests check_3a09da08384f_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十六条（节选）　法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_f42f8f9dbd44_16 : Rule := ⟨.may, some "法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_f42f8f9dbd44_16 (e : Evidence) :
    review check_f42f8f9dbd44_16 e = .allowed ↔ established check_f42f8f9dbd44_16 e :=
  established_iff check_f42f8f9dbd44_16 e
example : tests check_f42f8f9dbd44_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二十九条（节选）　鼓励国家机关、企业事业单位、社会组织为开展志愿服务提供场所和其他便利条件，可以利用本单位场所、设施设立爱心服务点，为环卫工人和其他户外工作人员等需要帮助的人员提供饮用水、加热饭菜、遮风避雨等便利服务。
许可条件与完整事项
-/
def check_0630051f09c8_29 : Rule := ⟨.may, some "鼓励国家机关、企业事业单位、社会组织为开展志愿服务提供场所和其他便利条件", none, .none, "利用本单位场所、设施设立爱心服务点，为环卫工人和其他户外工作人员等需要帮助的人员提供饮用水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_0630051f09c8_29 (e : Evidence) :
    review check_0630051f09c8_29 e = .allowed ↔ established check_0630051f09c8_29 e :=
  established_iff check_0630051f09c8_29 e
example : tests check_0630051f09c8_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十四条（节选）　国家机关、企业事业单位、社会组织和公民可以通过电话、信函、电子邮件等方式，按照属地管理原则，向市、县级精神文明建设委员会的办事机构就文明行为促进工作提出意见和建议。
许可条件与方式
-/
def check_0630051f09c8_34 : Rule := ⟨.may, none, some "国家机关、企业事业单位、社会组织和公民", .method "通过电话、信函、电子邮件等方式", "按照属地管理原则，向市、县级精神文明建设委员会的办事机构就文明行为促进工作提出意见和建议"⟩
theorem rule_0630051f09c8_34 (e : Evidence) :
    review check_0630051f09c8_34 e = .allowed ↔ established check_0630051f09c8_34 e :=
  established_iff check_0630051f09c8_34 e
example : tests check_0630051f09c8_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第八条（节选）　根据保护文物的实际需要，可以在文物保护单位保护范围的周围划出一定距离的建设控制地带。
许可条件与完整事项
-/
def check_c63d367dcba8_8 : Rule := ⟨.may, some "根据保护文物的实际需要", none, .none, "在文物保护单位保护范围的周围划出一定距离的建设控制地带"⟩
theorem rule_c63d367dcba8_8 (e : Evidence) :
    review check_c63d367dcba8_8 e = .allowed ↔ established check_c63d367dcba8_8 e :=
  established_iff check_c63d367dcba8_8 e
example : tests check_c63d367dcba8_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第十三条（节选）　有条件的学校可以引入驻校青少年事务社会工作者，协助其开展预防未成年人犯罪工作。
许可条件与完整事项
-/
def check_81ba530044de_13 : Rule := ⟨.may, none, some "有条件的学校", .none, "引入驻校青少年事务社会工作者，协助其开展预防未成年人犯罪工作"⟩
theorem rule_81ba530044de_13 (e : Evidence) :
    review check_81ba530044de_13 e = .allowed ↔ established check_81ba530044de_13 e :=
  established_iff check_81ba530044de_13 e
example : tests check_81ba530044de_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
