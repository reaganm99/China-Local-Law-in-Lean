import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十九条（节选）　市、县（市）、区人民政府可以设置公益性岗位，通过购买服务方式，吸纳城镇剩余劳动力从事居家社区养老服务工作。
许可条件与完整事项
-/
def check_5af196fa6a08_29 : Rule := ⟨.may, none, some "市、县（市）、区人民政府", .none, "设置公益性岗位，通过购买服务方式，吸纳城镇剩余劳动力从事居家社区养老服务工作"⟩
theorem rule_5af196fa6a08_29 (e : Evidence) :
    review check_5af196fa6a08_29 e = .allowed ↔ established check_5af196fa6a08_29 e :=
  established_iff check_5af196fa6a08_29 e
example : tests check_5af196fa6a08_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第三十二条（节选）　市、县（市）、区人民政府可以依托本地区气候、森林、红色文化等自然和文化资源，开发和引进健康养生、避暑养老、生态康养、中医保健等地方特色品牌康养项目，满足居家老年人多元化健康养老服务需求。
许可条件与完整事项
-/
def check_5af196fa6a08_32 : Rule := ⟨.may, none, some "市、县（市）、区人民政府", .none, "依托本地区气候、森林、红色文化等自然和文化资源，开发和引进健康养生、避暑养老、生态康养、中医保健等地方特色品牌康养项目，满足居家老年人多元化健康养老服务需求"⟩
theorem rule_5af196fa6a08_32 (e : Evidence) :
    review check_5af196fa6a08_32 e = .allowed ↔ established check_5af196fa6a08_32 e :=
  established_iff check_5af196fa6a08_32 e
example : tests check_5af196fa6a08_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第二十条（节选）　市、县（市）、区人民政府可以根据本行政区域老旧电梯安全管理的需要，建立电梯修理、改造、更新经费筹措机制，为其筹措资金提供必要支持。
许可条件与依据
-/
def check_15acfa3d6f96_20 : Rule := ⟨.may, none, some "市、县（市）、区人民政府", .basis "根据本行政区域老旧电梯安全管理的需要", "建立电梯修理、改造、更新经费筹措机制，为其筹措资金提供必要支持"⟩
theorem rule_15acfa3d6f96_20 (e : Evidence) :
    review check_15acfa3d6f96_20 e = .allowed ↔ established check_15acfa3d6f96_20 e :=
  established_iff check_15acfa3d6f96_20 e
example : tests check_15acfa3d6f96_20 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
