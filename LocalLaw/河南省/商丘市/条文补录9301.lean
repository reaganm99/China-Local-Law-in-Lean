import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十条（节选）　人大代表联络站主要有以下职能：（一）组织人大代表宣传党的理论、路线、方针、政策和各级党委的重大工作部署；（二）组织人大代表宣传宪法、法律、法规，以及上级人民代表大会及其常委会、本级人民代表大会的决议、决定，了解基层的贯彻落实情况；（三）组织人大代表开展接待人民群众活动，听取和反映人民群众的意见和要求；（四）组织人大代表围绕立法、监督等工作安排，征求人民群众的意见建议；（五）组织人大代表开展专题调研、专项视察等活动；（六）组织县、乡（镇）人大代表向原选区选民报告履职情况；（七）组织选民对人大代表的履职情况进行评议；（八）为人大代表学习交流、开展相关活动提供服务保障；（九）其他需要开展的代表活动。
按项核对明列职责
-/
def check_b7bcab7ca50f_10 : Rule :=
  ⟨"人大代表联络站主要有以下职能：", .role, ["组织人大代表宣传党的理论、路线、方针、政策和各级党委的重大工作部署", "组织人大代表宣传宪法、法律、法规，以及上级人民代表大会及其常委会、本级人民代表大会的决议、决定，了解基层的贯彻落实情况", "组织人大代表开展接待人民群众活动，听取和反映人民群众的意见和要求", "组织人大代表围绕立法、监督等工作安排，征求人民群众的意见建议", "组织人大代表开展专题调研、专项视察等活动", "组织县、乡（镇）人大代表向原选区选民报告履职情况", "组织选民对人大代表的履职情况进行评议", "为人大代表学习交流、开展相关活动提供服务保障", "其他需要开展的代表活动"]⟩
theorem rule_b7bcab7ca50f_10 (i : Nat) (e : Evidence) :
    review check_b7bcab7ca50f_10 i e = positive check_b7bcab7ca50f_10.mode ↔
    e.scope check_b7bcab7ca50f_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7bcab7ca50f_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b7bcab7ca50f_10 i e
example : tests check_b7bcab7ca50f_10 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
