import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第十八条（节选）　在信江饮用水水源一级保护区内除适用本条例第十五条、第十六条、第十七条的规定外，还禁止下列行为:（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）停靠船舶；（三）从事网箱养殖、旅游、游泳、垂钓、洗涤;（四）法律、法规禁止的其他行为。
按项核对明列禁止
-/
def check_b61346a612a5_18 : Rule :=
  ⟨"在信江饮用水水源一级保护区内除适用本条例第十五条、第十六条、第十七条的规定外，还禁止下列行为:", .ban, ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "停靠船舶", "从事网箱养殖、旅游、游泳、垂钓、洗涤", "法律、法规禁止的其他行为"]⟩
theorem rule_b61346a612a5_18 (i : Nat) (e : Evidence) :
    review check_b61346a612a5_18 i e = positive check_b61346a612a5_18.mode ↔
    e.scope check_b61346a612a5_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b61346a612a5_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b61346a612a5_18 i e
example : tests check_b61346a612a5_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文节选
第七条（节选）　在大上清宫遗址的保护范围内，除禁止从事前条所列活动外，还禁止从事下列活动：（一）刻划、涂污、损坏文物；（二）刻划、涂污、损毁或者擅自移动大上清宫遗址保护标志；（三）损坏文物保护设施；（四）毁林开荒、开挖沟渠、采石、取土、打井、深翻土地；（五）法律、法规禁止的其他活动。
按项核对明列禁止
-/
def check_af2cd6381c2d_7 : Rule :=
  ⟨"在大上清宫遗址的保护范围内，除禁止从事前条所列活动外，还禁止从事下列活动：", .ban, ["刻划、涂污、损坏文物", "刻划、涂污、损毁或者擅自移动大上清宫遗址保护标志", "损坏文物保护设施", "毁林开荒、开挖沟渠、采石、取土、打井、深翻土地", "法律、法规禁止的其他活动"]⟩
theorem rule_af2cd6381c2d_7 (i : Nat) (e : Evidence) :
    review check_af2cd6381c2d_7 i e = positive check_af2cd6381c2d_7.mode ↔
    e.scope check_af2cd6381c2d_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af2cd6381c2d_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_af2cd6381c2d_7 i e
example : tests check_af2cd6381c2d_7 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第六条（节选）　建设单位在建设工地扬尘污染防治工作中履行下列职责：（一）在项目建设投资中，将扬尘污染防治费用作为不可竞争费用列入工程造价，并及时足额支付。（二）在施工承包合同中明确施工单位扬尘污染防治责任，督促施工单位制定施工扬尘污染防治实施方案并落实各项扬尘污染防治措施。（三）建立项目扬尘污染防治检查制度，定期组织检查。
按项核对明列职责
-/
def check_344396f4155e_6 : Rule :=
  ⟨"建设单位在建设工地扬尘污染防治工作中履行下列职责：", .role, ["在项目建设投资中，将扬尘污染防治费用作为不可竞争费用列入工程造价，并及时足额支付", "在施工承包合同中明确施工单位扬尘污染防治责任，督促施工单位制定施工扬尘污染防治实施方案并落实各项扬尘污染防治措施", "建立项目扬尘污染防治检查制度，定期组织检查"]⟩
theorem rule_344396f4155e_6 (i : Nat) (e : Evidence) :
    review check_344396f4155e_6 i e = positive check_344396f4155e_6.mode ↔
    e.scope check_344396f4155e_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_344396f4155e_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_344396f4155e_6 i e
example : tests check_344396f4155e_6 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第七条（节选）　施工单位在建设工地扬尘污染防治工作中履行下列职责：（一）制定施工扬尘污染防治实施方案，经监理单位审查、建设单位同意后组织实施。（二）按照规定使用扬尘污染防治费用。（三）按照规定配备环保监督员。
按项核对明列职责
-/
def check_344396f4155e_7 : Rule :=
  ⟨"施工单位在建设工地扬尘污染防治工作中履行下列职责：", .role, ["制定施工扬尘污染防治实施方案，经监理单位审查、建设单位同意后组织实施", "按照规定使用扬尘污染防治费用", "按照规定配备环保监督员"]⟩
theorem rule_344396f4155e_7 (i : Nat) (e : Evidence) :
    review check_344396f4155e_7 i e = positive check_344396f4155e_7.mode ↔
    e.scope check_344396f4155e_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_344396f4155e_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_344396f4155e_7 i e
example : tests check_344396f4155e_7 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
