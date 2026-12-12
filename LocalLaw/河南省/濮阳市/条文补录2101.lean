import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第二十条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_8197d3d17f94_20 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_8197d3d17f94_20 (e : Evidence) :
    review check_8197d3d17f94_20 e = .allowed ↔ established check_8197d3d17f94_20 e :=
  established_iff check_8197d3d17f94_20 e
example : tests check_8197d3d17f94_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四十二条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_8197d3d17f94_42 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_8197d3d17f94_42 (e : Evidence) :
    review check_8197d3d17f94_42 e = .allowed ↔ established check_8197d3d17f94_42 e :=
  established_iff check_8197d3d17f94_42 e
example : tests check_8197d3d17f94_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四十六条（节选）　法制委员会、有关专门委员会和常务委员会工作机构、办事机构可以邀请市人民代表大会代表参加立法调研，听取代表的意见，发挥代表的作用。
许可条件与完整事项
-/
def check_8197d3d17f94_46 : Rule := ⟨.may, none, some "法制委员会、有关专门委员会和常务委员会工作机构、办事机构", .none, "邀请市人民代表大会代表参加立法调研，听取代表的意见，发挥代表的作用"⟩
theorem rule_8197d3d17f94_46 (e : Evidence) :
    review check_8197d3d17f94_46 e = .allowed ↔ established check_8197d3d17f94_46 e :=
  established_iff check_8197d3d17f94_46 e
example : tests check_8197d3d17f94_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_8197d3d17f94_60 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_8197d3d17f94_60 (e : Evidence) :
    review check_8197d3d17f94_60 e = .allowed ↔ established check_8197d3d17f94_60 e :=
  established_iff check_8197d3d17f94_60 e
example : tests check_8197d3d17f94_60 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第三十一条（节选）　因水价低于运行成本导致水费收入不能维持工程正常运转的，县、区人民政府和农村集体经济组织可以对工程维护给予适当补助，保障工程正常运行。
许可条件与完整事项
-/
def check_076c07539ec0_31 : Rule := ⟨.may, some "因水价低于运行成本导致水费收入不能维持工程正常运转的", some "县、区人民政府和农村集体经济组织", .none, "对工程维护给予适当补助，保障工程正常运行"⟩
theorem rule_076c07539ec0_31 (e : Evidence) :
    review check_076c07539ec0_31 e = .allowed ↔ established check_076c07539ec0_31 e :=
  established_iff check_076c07539ec0_31 e
example : tests check_076c07539ec0_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第二十一条（节选）　市、县、区人民政府可以通过用地保障、信贷支持、补助贴息等方式，引导社会资本采取公建民营、民办公助、政府与社会资本合作等模式，参与居家社区养老服务设施运营。
许可条件与方式
-/
def check_5d1db6630303_21 : Rule := ⟨.may, none, some "市、县、区人民政府", .method "通过用地保障、信贷支持、补助贴息等方式", "引导社会资本采取公建民营、民办公助、政府与社会资本合作等模式，参与居家社区养老服务设施运营"⟩
theorem rule_5d1db6630303_21 (e : Evidence) :
    review check_5d1db6630303_21 e = .allowed ↔ established check_5d1db6630303_21 e :=
  established_iff check_5d1db6630303_21 e
example : tests check_5d1db6630303_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
