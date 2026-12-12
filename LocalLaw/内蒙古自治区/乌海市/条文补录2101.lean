import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第十七条（节选）　市人民代表大会专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_41f2a22450c3_17 : Rule := ⟨.may, some "市人民代表大会专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_41f2a22450c3_17 (e : Evidence) :
    review check_41f2a22450c3_17 e = .allowed ↔ established check_41f2a22450c3_17 e :=
  established_iff check_41f2a22450c3_17 e
example : tests check_41f2a22450c3_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第三十六条（节选）　区人民政府住宅物业行政主管部门可以会同镇人民政府、街道办事处，综合考虑规划条件、建筑物规模、共用设施设备、业主人数、自然界限、社区布局、社区建设等因素，经征求相关业主意见后，为老旧住宅小区、城市散户划定物业管理区域。
许可条件与完整事项
-/
def check_c3302dcfc62a_36 : Rule := ⟨.may, none, some "区人民政府住宅物业行政主管部门", .none, "会同镇人民政府、街道办事处，综合考虑规划条件、建筑物规模、共用设施设备、业主人数、自然界限、社区布局、社区建设等因素，经征求相关业主意见后，为老旧住宅小区、城市散户划定物业管理区域"⟩
theorem rule_c3302dcfc62a_36 (e : Evidence) :
    review check_c3302dcfc62a_36 e = .allowed ↔ established check_c3302dcfc62a_36 e :=
  established_iff check_c3302dcfc62a_36 e
example : tests check_c3302dcfc62a_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第十三条（节选）　经区人民政府批准，区城市管理综合执法部门可以在镇人民政府、街道办事处派驻城市管理综合执法机构，以区城市管理综合执法部门的名义，在本辖区开展城市综合管理工作。
许可条件与完整事项
-/
def check_86381279d0c8_13 : Rule := ⟨.may, some "经区人民政府批准", some "区城市管理综合执法部门", .none, "在镇人民政府、街道办事处派驻城市管理综合执法机构，以区城市管理综合执法部门的名义，在本辖区开展城市综合管理工作"⟩
theorem rule_86381279d0c8_13 (e : Evidence) :
    review check_86381279d0c8_13 e = .allowed ↔ established check_86381279d0c8_13 e :=
  established_iff check_86381279d0c8_13 e
example : tests check_86381279d0c8_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
