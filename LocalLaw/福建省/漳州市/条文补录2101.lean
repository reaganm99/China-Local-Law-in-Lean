import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第二条（节选）　根据漳州历史城区沿革和历史文化保护需要，漳州市人民政府可以确定将其他区域纳入漳州古城保护范围并予以公告。
许可条件与完整事项
-/
def check_ee2e672cd247_2 : Rule := ⟨.may, some "根据漳州历史城区沿革和历史文化保护需要", some "漳州市人民政府", .none, "确定将其他区域纳入漳州古城保护范围并予以公告"⟩
theorem rule_ee2e672cd247_2 (e : Evidence) :
    review check_ee2e672cd247_2 e = .allowed ↔ established check_ee2e672cd247_2 e :=
  established_iff check_ee2e672cd247_2 e
example : tests check_ee2e672cd247_2 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第十六条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_a97c2fdcdf8b_16 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a97c2fdcdf8b_16 (e : Evidence) :
    review check_a97c2fdcdf8b_16 e = .allowed ↔ established check_a97c2fdcdf8b_16 e :=
  established_iff check_a97c2fdcdf8b_16 e
example : tests check_a97c2fdcdf8b_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十六条（节选）　根据需要，可以要求有关机关、组织负责人说明情况。
许可条件与完整事项
-/
def check_a97c2fdcdf8b_36 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织负责人说明情况"⟩
theorem rule_a97c2fdcdf8b_36 (e : Evidence) :
    review check_a97c2fdcdf8b_36 e = .allowed ↔ established check_a97c2fdcdf8b_36 e :=
  established_iff check_a97c2fdcdf8b_36 e
example : tests check_a97c2fdcdf8b_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第五十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出法规解释的要求。
许可条件与完整事项
-/
def check_a97c2fdcdf8b_52 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会书面提出法规解释的要求"⟩
theorem rule_a97c2fdcdf8b_52 (e : Evidence) :
    review check_a97c2fdcdf8b_52 e = .allowed ↔ established check_a97c2fdcdf8b_52 e :=
  established_iff check_a97c2fdcdf8b_52 e
example : tests check_a97c2fdcdf8b_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第七十三条（节选）　常务委员会可以根据实际需要，设立基层立法联系点，建立完善联系与指导机制，深入听取基层群众和有关方面对法规草案和立法工作的意见。
许可条件与依据
-/
def check_a97c2fdcdf8b_73 : Rule := ⟨.may, none, some "常务委员会", .basis "根据实际需要", "设立基层立法联系点，建立完善联系与指导机制，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_a97c2fdcdf8b_73 (e : Evidence) :
    review check_a97c2fdcdf8b_73 e = .allowed ↔ established check_a97c2fdcdf8b_73 e :=
  established_iff check_a97c2fdcdf8b_73 e
example : tests check_a97c2fdcdf8b_73 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
