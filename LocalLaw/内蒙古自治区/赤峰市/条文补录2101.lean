import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第十三条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_68191288a642_13 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_68191288a642_13 (e : Evidence) :
    review check_68191288a642_13 e = .allowed ↔ established check_68191288a642_13 e :=
  established_iff check_68191288a642_13 e
example : tests check_68191288a642_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第六条（节选）　市、旗县区人民政府及其有关部门可以结合实际情况，在法治框架内探索具体可行的优化营商环境新做法，总结推广行之有效的改革措施。
许可条件与依据
-/
def check_f5e52353b555_6 : Rule := ⟨.may, none, some "市、旗县区人民政府及其有关部门", .basis "结合实际情况", "在法治框架内探索具体可行的优化营商环境新做法，总结推广行之有效的改革措施"⟩
theorem rule_f5e52353b555_6 (e : Evidence) :
    review check_f5e52353b555_6 e = .allowed ↔ established check_f5e52353b555_6 e :=
  established_iff check_f5e52353b555_6 e
example : tests check_f5e52353b555_6 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第二十四条（节选）　市、旗县区人民政府可以依托辽代都城州城帝陵遗址建立遗址公园和遗址博物馆等，形成具有收藏、保护、参观、交流、教育、科研和服务等功能的公共空间。
许可条件与完整事项
-/
def check_f4b4f5e90d3d_24 : Rule := ⟨.may, none, some "市、旗县区人民政府", .none, "依托辽代都城州城帝陵遗址建立遗址公园和遗址博物馆等，形成具有收藏、保护、参观、交流、教育、科研和服务等功能的公共空间"⟩
theorem rule_f4b4f5e90d3d_24 (e : Evidence) :
    review check_f4b4f5e90d3d_24 e = .allowed ↔ established check_f4b4f5e90d3d_24 e :=
  established_iff check_f4b4f5e90d3d_24 e
example : tests check_f4b4f5e90d3d_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
