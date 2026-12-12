import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第二十五条（节选）　市人民代表大会有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_ef6133525b40_25 : Rule := ⟨.may, some "市人民代表大会有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_ef6133525b40_25 (e : Evidence) :
    review check_ef6133525b40_25 e = .allowed ↔ established check_ef6133525b40_25 e :=
  established_iff check_ef6133525b40_25 e
example : tests check_ef6133525b40_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第十八条（节选）　镇人民政府可以根据地域特色，以若干行政村为单元开展连片规划编制工作。
许可条件与完整事项
-/
def check_666a5303770d_18 : Rule := ⟨.may, none, some "镇人民政府", .none, "根据地域特色，以若干行政村为单元开展连片规划编制工作"⟩
theorem rule_666a5303770d_18 (e : Evidence) :
    review check_666a5303770d_18 e = .allowed ↔ established check_666a5303770d_18 e :=
  established_iff check_666a5303770d_18 e
example : tests check_666a5303770d_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第三十一条（节选）　文化广电旅游体育主管部门与生态公园管理机构可以通过征集、购买与露天矿矿业遗迹相关，具有一定历史、科学、艺术、纪念和收藏价值的物品与图书资料，完善生态公园博物馆的建设。
许可条件与完整事项
-/
def check_1bec510dfbeb_31 : Rule := ⟨.may, none, some "文化广电旅游体育主管部门与生态公园管理机构", .none, "通过征集、购买与露天矿矿业遗迹相关，具有一定历史、科学、艺术、纪念和收藏价值的物品与图书资料，完善生态公园博物馆的建设"⟩
theorem rule_1bec510dfbeb_31 (e : Evidence) :
    review check_1bec510dfbeb_31 e = .allowed ↔ established check_1bec510dfbeb_31 e :=
  established_iff check_1bec510dfbeb_31 e
example : tests check_1bec510dfbeb_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
