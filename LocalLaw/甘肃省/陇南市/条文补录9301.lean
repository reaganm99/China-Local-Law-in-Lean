import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第十六条（节选）　业主委员会应当建立信息公开制度，及时公示下列信息：（一）业主委员会成员姓名、职责分工和联系方式；（二）管理规约、业主大会议事规则、物业服务合同；（三）业主大会和业主委员会决定；（四）建筑物及其附属设施的维修资金的筹集、使用情况；（五）经业主大会决定占用业主共有的道路或者其他场地设置的机动车停车位及其处分情况；（六）物业共有部分的经营收益及其分配与使用详细情况；（七）业主大会、业主委员会的工作经费和业主委员会成员工作津贴详细情况；（八）其他应当向业主、物业使用人公开的情况和资料。
按项核对办理要求
-/
def check_7c74d41aef51_16 : Rule :=
  ⟨"业主委员会应当建立信息公开制度，及时公示下列信息：", .duty, ["业主委员会成员姓名、职责分工和联系方式", "管理规约、业主大会议事规则、物业服务合同", "业主大会和业主委员会决定", "建筑物及其附属设施的维修资金的筹集、使用情况", "经业主大会决定占用业主共有的道路或者其他场地设置的机动车停车位及其处分情况", "物业共有部分的经营收益及其分配与使用详细情况", "业主大会、业主委员会的工作经费和业主委员会成员工作津贴详细情况", "其他应当向业主、物业使用人公开的情况和资料"]⟩
theorem rule_7c74d41aef51_16 (i : Nat) (e : Evidence) :
    review check_7c74d41aef51_16 i e = positive check_7c74d41aef51_16.mode ↔
    e.scope check_7c74d41aef51_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c74d41aef51_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c74d41aef51_16 i e
example : tests check_7c74d41aef51_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
