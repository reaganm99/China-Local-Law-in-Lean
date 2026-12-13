import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第十八条（节选）　业主在物业服务管理活动中，享有下列权利：（一）要求物业服务人按照物业服务合同的约定提供服务；（二）提议召开业主大会，并就物业服务管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会委员，并享有被选举权；（六）监督业主大会筹备组、业主委员会或者物业管理委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对共有部分、共用设施设备和相关场地使用享有知情权、监督权；（九）监督维修资金的管理和使用；（十）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_7aabbf2f887c_18 : Rule :=
  ⟨"业主在物业服务管理活动中，享有下列权利：", .right, ["要求物业服务人按照物业服务合同的约定提供服务", "提议召开业主大会，并就物业服务管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会委员，并享有被选举权", "监督业主大会筹备组、业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对共有部分、共用设施设备和相关场地使用享有知情权、监督权", "监督维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_7aabbf2f887c_18 (i : Nat) (e : Evidence) :
    review check_7aabbf2f887c_18 i e = positive check_7aabbf2f887c_18.mode ↔
    e.scope check_7aabbf2f887c_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7aabbf2f887c_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7aabbf2f887c_18 i e
example : tests check_7aabbf2f887c_18 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
