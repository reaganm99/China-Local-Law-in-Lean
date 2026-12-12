import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第四十二条（节选）　市、县（市、区）人民政府可以对风景名胜区水体、重要渔业水体和其他具有特殊经济文化价值的水体划定保护区，并采取措施，保证保护区的水质符合规定用途的水环境质量标准。
许可条件与完整事项
-/
def check_958467b713fd_42 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "对风景名胜区水体、重要渔业水体和其他具有特殊经济文化价值的水体划定保护区，并采取措施，保证保护区的水质符合规定用途的水环境质量标准"⟩
theorem rule_958467b713fd_42 (e : Evidence) :
    review check_958467b713fd_42 e = .allowed ↔ established check_958467b713fd_42 e :=
  established_iff check_958467b713fd_42 e
example : tests check_958467b713fd_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第十二条（节选）　同一物业服务区域内有两幢以上房屋的，可以根据业主大会的决定，以幢、单元、楼层等为单位，推选业主代表收集业主意见，协助业主委员会开展工作。
许可条件与完整事项
-/
def check_f64256987074_12 : Rule := ⟨.may, some "同一物业服务区域内有两幢以上房屋的", none, .none, "根据业主大会的决定，以幢、单元、楼层等为单位，推选业主代表收集业主意见，协助业主委员会开展工作"⟩
theorem rule_f64256987074_12 (e : Evidence) :
    review check_f64256987074_12 e = .allowed ↔ established check_f64256987074_12 e :=
  established_iff check_f64256987074_12 e
example : tests check_f64256987074_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
