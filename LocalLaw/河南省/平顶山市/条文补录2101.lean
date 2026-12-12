import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第六条（节选）　各级人民政府和有关部门及其工作人员可以结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施。
许可条件与依据
-/
def check_06d138934ef5_6 : Rule := ⟨.may, none, some "各级人民政府和有关部门及其工作人员", .basis "结合实际情况", "在法治框架内积极探索原创性、差异化的优化营商环境具体措施"⟩
theorem rule_06d138934ef5_6 (e : Evidence) :
    review check_06d138934ef5_6 e = .allowed ↔ established check_06d138934ef5_6 e :=
  established_iff check_06d138934ef5_6 e
example : tests check_06d138934ef5_6 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第八条（节选）　县（市、区）人民政府可以根据工作实际，明确乡（镇）人民政府、街道办事处的河道管理保护职责。
许可条件与依据
-/
def check_64c74ade5b74_8 : Rule := ⟨.may, none, some "县（市、区）人民政府", .basis "根据工作实际", "明确乡（镇）人民政府、街道办事处的河道管理保护职责"⟩
theorem rule_64c74ade5b74_8 (e : Evidence) :
    review check_64c74ade5b74_8 e = .allowed ↔ established check_64c74ade5b74_8 e :=
  established_iff check_64c74ade5b74_8 e
example : tests check_64c74ade5b74_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
