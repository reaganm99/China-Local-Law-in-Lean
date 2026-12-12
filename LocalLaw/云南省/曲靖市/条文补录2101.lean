import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十二条（节选）　有关委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_79d7e9ae22cb_22 : Rule := ⟨.may, some "有关委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_79d7e9ae22cb_22 (e : Evidence) :
    review check_79d7e9ae22cb_22 e = .allowed ↔ established check_79d7e9ae22cb_22 e :=
  established_iff check_79d7e9ae22cb_22 e
example : tests check_79d7e9ae22cb_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十五条（节选）　有关委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_79d7e9ae22cb_35 : Rule := ⟨.may, some "有关委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_79d7e9ae22cb_35 (e : Evidence) :
    review check_79d7e9ae22cb_35 e = .allowed ↔ established check_79d7e9ae22cb_35 e :=
  established_iff check_79d7e9ae22cb_35 e
example : tests check_79d7e9ae22cb_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第四十二条（节选）　有关委员会在审议地方性法规案时，可以邀请其他委员会成员列席会议，发表意见。
许可条件与完整事项
-/
def check_79d7e9ae22cb_42 : Rule := ⟨.may, some "有关委员会在审议地方性法规案时", none, .none, "邀请其他委员会成员列席会议，发表意见"⟩
theorem rule_79d7e9ae22cb_42 (e : Evidence) :
    review check_79d7e9ae22cb_42 e = .allowed ↔ established check_79d7e9ae22cb_42 e :=
  established_iff check_79d7e9ae22cb_42 e
example : tests check_79d7e9ae22cb_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文节选
第八条（节选）　村（社区）按照相关规定，可以将集体经济收益用于补助网格化服务管理工作经费。
许可条件与完整事项
-/
def check_618d67787c0f_8 : Rule := ⟨.may, some "村（社区）按照相关规定", none, .none, "将集体经济收益用于补助网格化服务管理工作经费"⟩
theorem rule_618d67787c0f_8 (e : Evidence) :
    review check_618d67787c0f_8 e = .allowed ↔ established check_618d67787c0f_8 e :=
  established_iff check_618d67787c0f_8 e
example : tests check_618d67787c0f_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第四十一条（节选）　在不影响正常执法的情况下，公民有权对执法活动录音录像。
行使条件与完整事项
-/
def check_41f9608dc501_41 : Rule := ⟨.right, some "在不影响正常执法的情况下", some "公民", .none, "对执法活动录音录像"⟩
theorem rule_41f9608dc501_41 (e : Evidence) :
    review check_41f9608dc501_41 e = .entitled ↔ established check_41f9608dc501_41 e :=
  established_iff check_41f9608dc501_41 e
example : tests check_41f9608dc501_41 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第十二条（节选）　总承包单位可以受建设单位的委托，协调施工现场内由建设单位直接发包的其他单位的施工现场管理。
许可条件与完整事项
-/
def check_cb872867fa85_12 : Rule := ⟨.may, none, some "总承包单位", .none, "受建设单位的委托，协调施工现场内由建设单位直接发包的其他单位的施工现场管理"⟩
theorem rule_cb872867fa85_12 (e : Evidence) :
    review check_cb872867fa85_12 e = .allowed ↔ established check_cb872867fa85_12 e :=
  established_iff check_cb872867fa85_12 e
example : tests check_cb872867fa85_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
