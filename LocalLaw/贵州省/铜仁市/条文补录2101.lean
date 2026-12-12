import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第十二条（节选）　县、乡级人民政府根据农村饮用水水源保护需要，可以对水源地保护范围内的原有居民实施搬迁，并予以妥善安置；
许可条件与完整事项
-/
def check_d65ba0f938fb_12 : Rule := ⟨.may, some "县、乡级人民政府根据农村饮用水水源保护需要", none, .none, "对水源地保护范围内的原有居民实施搬迁，并予以妥善安置"⟩
theorem rule_d65ba0f938fb_12 (e : Evidence) :
    review check_d65ba0f938fb_12 e = .allowed ↔ established check_d65ba0f938fb_12 e :=
  established_iff check_d65ba0f938fb_12 e
example : tests check_d65ba0f938fb_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第十七条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_dfa8fd5d6c45_17 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_dfa8fd5d6c45_17 (e : Evidence) :
    review check_dfa8fd5d6c45_17 e = .allowed ↔ established check_dfa8fd5d6c45_17 e :=
  established_iff check_dfa8fd5d6c45_17 e
example : tests check_dfa8fd5d6c45_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第二十一条（节选）　有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_dfa8fd5d6c45_21 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_dfa8fd5d6c45_21 (e : Evidence) :
    review check_dfa8fd5d6c45_21 e = .allowed ↔ established check_dfa8fd5d6c45_21 e :=
  established_iff check_dfa8fd5d6c45_21 e
example : tests check_dfa8fd5d6c45_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第二十五条（节选）　经依法批准，梵净山管理机构可以在出入一级保护区的主要路口设立野生动植物资源保护检查点，并建立方便原有居民出入的管理制度。
许可条件与完整事项
-/
def check_8ecb6571db9f_25 : Rule := ⟨.may, some "经依法批准", some "梵净山管理机构", .none, "在出入一级保护区的主要路口设立野生动植物资源保护检查点，并建立方便原有居民出入的管理制度"⟩
theorem rule_8ecb6571db9f_25 (e : Evidence) :
    review check_8ecb6571db9f_25 e = .allowed ↔ established check_8ecb6571db9f_25 e :=
  established_iff check_8ecb6571db9f_25 e
example : tests check_8ecb6571db9f_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
