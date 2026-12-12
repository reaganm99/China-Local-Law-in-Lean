import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第六十四条（节选）　常务委员会可以根据需要，组织开展相关法规执法情况的检查，提出完善法规的意见建议。
许可条件与完整事项
-/
def check_650a97aa7304_64 : Rule := ⟨.may, none, some "常务委员会", .none, "根据需要，组织开展相关法规执法情况的检查，提出完善法规的意见建议"⟩
theorem rule_650a97aa7304_64 (e : Evidence) :
    review check_650a97aa7304_64 e = .allowed ↔ established check_650a97aa7304_64 e :=
  established_iff check_650a97aa7304_64 e
example : tests check_650a97aa7304_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十九条（节选）　市、县（市、区）人民政府可以通过政府引导基金等，发挥财政资金的杠杆作用，以创投引导、贷款风险补偿等方式，加大对科技特派员创业企业的支持力度。
许可条件与完整事项
-/
def check_1337f75b0e61_19 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "通过政府引导基金等，发挥财政资金的杠杆作用，以创投引导、贷款风险补偿等方式，加大对科技特派员创业企业的支持力度"⟩
theorem rule_1337f75b0e61_19 (e : Evidence) :
    review check_1337f75b0e61_19 e = .allowed ↔ established check_1337f75b0e61_19 e :=
  established_iff check_1337f75b0e61_19 e
example : tests check_1337f75b0e61_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第十九条（节选）　市、县两级人民政府可以根据朱子文化遗存保护的需要，依法对保护范围和建设控制地带内的房屋、林木等进行收购。
许可条件与依据
-/
def check_e2baa7a7ae66_19 : Rule := ⟨.may, none, some "市、县两级人民政府", .basis "根据朱子文化遗存保护的需要", "依法对保护范围和建设控制地带内的房屋、林木等进行收购"⟩
theorem rule_e2baa7a7ae66_19 (e : Evidence) :
    review check_e2baa7a7ae66_19 e = .allowed ↔ established check_e2baa7a7ae66_19 e :=
  established_iff check_e2baa7a7ae66_19 e
example : tests check_e2baa7a7ae66_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
