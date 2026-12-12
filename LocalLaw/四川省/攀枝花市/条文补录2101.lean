import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第九条（节选）　自然保护区管理机构可以依法接受捐赠，用于自然保护区的保护、建设和管理，接受社会监督。
许可条件与完整事项
-/
def check_b63c04058019_9 : Rule := ⟨.may, none, some "自然保护区管理机构", .none, "依法接受捐赠，用于自然保护区的保护、建设和管理，接受社会监督"⟩
theorem rule_b63c04058019_9 (e : Evidence) :
    review check_b63c04058019_9 e = .allowed ↔ established check_b63c04058019_9 e :=
  established_iff check_b63c04058019_9 e
example : tests check_b63c04058019_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第三十六条（节选）　根据需要，可以要求有关机关、组织派负责人说明情况。
许可条件与完整事项
-/
def check_9f0735402250_36 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派负责人说明情况"⟩
theorem rule_9f0735402250_36 (e : Evidence) :
    review check_9f0735402250_36 e = .allowed ↔ established check_9f0735402250_36 e :=
  established_iff check_9f0735402250_36 e
example : tests check_9f0735402250_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第十八条（节选）　根据需要，市、县（区）、乡（镇）人民政府可以设置早市、夜市、摊区、临时农副产品市场、便民服务摊点。
许可条件与完整事项
-/
def check_f6dbdcda5567_18 : Rule := ⟨.may, some "根据需要", some "市、县（区）、乡（镇）人民政府", .none, "设置早市、夜市、摊区、临时农副产品市场、便民服务摊点"⟩
theorem rule_f6dbdcda5567_18 (e : Evidence) :
    review check_f6dbdcda5567_18 e = .allowed ↔ established check_f6dbdcda5567_18 e :=
  established_iff check_f6dbdcda5567_18 e
example : tests check_f6dbdcda5567_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
