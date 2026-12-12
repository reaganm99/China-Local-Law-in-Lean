import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第十七条（节选）　市、县（区）人民政府根据生态环境保护需要，可以决定对本行政区域内的河道砂石资源实行统一经营管理，依法通过公平的方式确定经营者。
许可条件与完整事项
-/
def check_2438e3e147ed_17 : Rule := ⟨.may, some "市、县（区）人民政府根据生态环境保护需要", none, .none, "决定对本行政区域内的河道砂石资源实行统一经营管理，依法通过公平的方式确定经营者"⟩
theorem rule_2438e3e147ed_17 (e : Evidence) :
    review check_2438e3e147ed_17 e = .allowed ↔ established check_2438e3e147ed_17 e :=
  established_iff check_2438e3e147ed_17 e
example : tests check_2438e3e147ed_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
