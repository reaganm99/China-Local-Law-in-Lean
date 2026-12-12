import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第六条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_11f709295a9f_6 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_11f709295a9f_6 (e : Evidence) :
    review check_11f709295a9f_6 e = .allowed ↔ established check_11f709295a9f_6 e :=
  established_iff check_11f709295a9f_6 e
example : tests check_11f709295a9f_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第三十七条（节选）　有关的专门委员会、常务委员会法制工作机构可以提前参与有关单位列入年度立法计划项目的调研、起草、论证等相关工作，了解起草工作的进展和动态，与起草单位及时沟通和交换意见。
许可条件与完整事项
-/
def check_11f709295a9f_37 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会法制工作机构", .none, "提前参与有关单位列入年度立法计划项目的调研、起草、论证等相关工作，了解起草工作的进展和动态，与起草单位及时沟通和交换意见"⟩
theorem rule_11f709295a9f_37 (e : Evidence) :
    review check_11f709295a9f_37 e = .allowed ↔ established check_11f709295a9f_37 e :=
  established_iff check_11f709295a9f_37 e
example : tests check_11f709295a9f_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第二十六条（节选）　任何单位和个人有权对扬尘污染违法行为拍摄照片、视频，向有关主管部门举报。
行使条件与完整事项
-/
def check_0abd37a36a3b_26 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对扬尘污染违法行为拍摄照片、视频，向有关主管部门举报"⟩
theorem rule_0abd37a36a3b_26 (e : Evidence) :
    review check_0abd37a36a3b_26 e = .entitled ↔ established check_0abd37a36a3b_26 e :=
  established_iff check_0abd37a36a3b_26 e
example : tests check_0abd37a36a3b_26 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
