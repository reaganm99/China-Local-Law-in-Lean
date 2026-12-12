import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十六条（节选）　常务委员会法制工作机构可以根据需要对立法建议项目进行调研，召开立法建议项目协调会，听取建议项目提出单位和个人关于建议项目情况的说明，提出是否列入年度立法计划和地方立法项目规划储备库目录的意见。
许可条件与完整事项
-/
def check_e95efa563557_16 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .none, "根据需要对立法建议项目进行调研，召开立法建议项目协调会，听取建议项目提出单位和个人关于建议项目情况的说明，提出是否列入年度立法计划和地方立法项目规划储备库目录的意见"⟩
theorem rule_e95efa563557_16 (e : Evidence) :
    review check_e95efa563557_16 e = .allowed ↔ established check_e95efa563557_16 e :=
  established_iff check_e95efa563557_16 e
example : tests check_e95efa563557_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第六条（节选）　殡葬服务机构可以设置追思堂等场所，为文明祭祀活动提供便利。
许可条件与完整事项
-/
def check_9d5192c0df9d_6 : Rule := ⟨.may, none, some "殡葬服务机构", .none, "设置追思堂等场所，为文明祭祀活动提供便利"⟩
theorem rule_9d5192c0df9d_6 (e : Evidence) :
    review check_9d5192c0df9d_6 e = .allowed ↔ established check_9d5192c0df9d_6 e :=
  established_iff check_9d5192c0df9d_6 e
example : tests check_9d5192c0df9d_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
