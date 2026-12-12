import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第八条（节选）　市、县人民政府城乡规划主管部门可以依据城乡规划中的有关专项规划出具建设用地规划条件，实施规划许可。
许可条件与依据
-/
def check_a828623c4362_8 : Rule := ⟨.may, none, some "市、县人民政府城乡规划主管部门", .basis "依据城乡规划中的有关专项规划出具建设用地规划条件", "实施规划许可"⟩
theorem rule_a828623c4362_8 (e : Evidence) :
    review check_a828623c4362_8 e = .allowed ↔ established check_a828623c4362_8 e :=
  established_iff check_a828623c4362_8 e
example : tests check_a828623c4362_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第三十四条（节选）　在乡、村庄规划区内使用国有土地进行建设的，市、县人民政府城乡规划主管部门可以依据市、县人民政府批准的相关规划，出具规划条件，办理相关规划许可手续。
许可条件与依据
-/
def check_a828623c4362_34 : Rule := ⟨.may, some "在乡、村庄规划区内使用国有土地进行建设的", some "市、县人民政府城乡规划主管部门", .basis "依据市、县人民政府批准的相关规划", "出具规划条件，办理相关规划许可手续"⟩
theorem rule_a828623c4362_34 (e : Evidence) :
    review check_a828623c4362_34 e = .allowed ↔ established check_a828623c4362_34 e :=
  established_iff check_a828623c4362_34 e
example : tests check_a828623c4362_34 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
