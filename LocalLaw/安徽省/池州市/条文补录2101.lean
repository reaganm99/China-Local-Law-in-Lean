import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第二十二条（节选）　保护责任人承担维修、养护费用确有困难的，可以提出申请，经审核批准后，从古建筑专项保护经费中给予适当补助。
许可条件与完整事项
-/
def check_d8df5b731ae0_22 : Rule := ⟨.may, some "保护责任人承担维修、养护费用确有困难的", none, .none, "提出申请，经审核批准后，从古建筑专项保护经费中给予适当补助"⟩
theorem rule_d8df5b731ae0_22 (e : Evidence) :
    review check_d8df5b731ae0_22 e = .allowed ↔ established check_d8df5b731ae0_22 e :=
  established_iff check_d8df5b731ae0_22 e
example : tests check_d8df5b731ae0_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十一条（节选）　市、县、区城市管理行政主管部门可以在江南产业集中区、相关开发区和风景区等行政区域派驻执法机构，负责派驻区域内的城市管理行政执法工作。
许可条件与完整事项
-/
def check_9ddf1a8e5ec8_41 : Rule := ⟨.may, none, some "市、县、区城市管理行政主管部门", .none, "在江南产业集中区、相关开发区和风景区等行政区域派驻执法机构，负责派驻区域内的城市管理行政执法工作"⟩
theorem rule_9ddf1a8e5ec8_41 (e : Evidence) :
    review check_9ddf1a8e5ec8_41 e = .allowed ↔ established check_9ddf1a8e5ec8_41 e :=
  established_iff check_9ddf1a8e5ec8_41 e
example : tests check_9ddf1a8e5ec8_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第七条（节选）　市和县、区人民政府可以采取特许经营、政府购买服务等形式，吸引社会资本参与海绵城市建设和管理。
许可条件与方式
-/
def check_6f9b970f7a58_7 : Rule := ⟨.may, none, some "市和县、区人民政府", .method "采取特许经营、政府购买服务等形式", "吸引社会资本参与海绵城市建设和管理"⟩
theorem rule_6f9b970f7a58_7 (e : Evidence) :
    review check_6f9b970f7a58_7 e = .allowed ↔ established check_6f9b970f7a58_7 e :=
  established_iff check_6f9b970f7a58_7 e
example : tests check_6f9b970f7a58_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
