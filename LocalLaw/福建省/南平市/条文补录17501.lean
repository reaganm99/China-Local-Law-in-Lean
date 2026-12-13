import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第十七条（节选）　市、县（市、区）水行政主管部门和其他有关部门应当采用城市防洪非工程措施，提升城市综合防洪能力：（一）根据城市防洪保护目标要求，统筹利用城市上游水库的调节库容进行洪水调节；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1d6a08926a99_17 : Rule :=
  ⟨"市、县（市、区）水行政主管部门和其他有关部门应当采用城市防洪非工程措施，提升城市综合防洪能力", .includeItem, ["根据城市防洪保护目标要求，统筹利用城市上游水库的调节库容进行洪水调节"]⟩
theorem rule_1d6a08926a99_17 (e : Evidence) :
    review check_1d6a08926a99_17 1 e = positive check_1d6a08926a99_17.mode ↔
    e.scope check_1d6a08926a99_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d6a08926a99_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1d6a08926a99_17 1 e
set_option maxRecDepth 4096 in
example : tests check_1d6a08926a99_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1d6a08926a99_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十九条（节选）　公民应当文明就医，遵守下列行为规范：（一）遵守医疗机构诊疗服务制度，听从工作人员指引，配合开展诊疗活动；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f5323bec3bc2_19 : Rule :=
  ⟨"公民应当文明就医，遵守下列行为规范", .duty, ["遵守医疗机构诊疗服务制度，听从工作人员指引，配合开展诊疗活动"]⟩
theorem rule_f5323bec3bc2_19 (e : Evidence) :
    review check_f5323bec3bc2_19 1 e = positive check_f5323bec3bc2_19.mode ↔
    e.scope check_f5323bec3bc2_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5323bec3bc2_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f5323bec3bc2_19 1 e
set_option maxRecDepth 4096 in
example : tests check_f5323bec3bc2_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f5323bec3bc2_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第二十二条（节选）　鼓励守望相助、相互帮助，倡导下列弘扬社会正气的文明行为：（一）参加抢险救灾救护、依法制止违法犯罪等见义勇为行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f5323bec3bc2_22 : Rule :=
  ⟨"鼓励守望相助、相互帮助，倡导下列弘扬社会正气的文明行为", .support, ["参加抢险救灾救护、依法制止违法犯罪等见义勇为行为"]⟩
theorem rule_f5323bec3bc2_22 (e : Evidence) :
    review check_f5323bec3bc2_22 1 e = positive check_f5323bec3bc2_22.mode ↔
    e.scope check_f5323bec3bc2_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5323bec3bc2_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f5323bec3bc2_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f5323bec3bc2_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f5323bec3bc2_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第四十四条（节选）　有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）违反本条例规定，拒不配合行政执法工作；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f5323bec3bc2_44 : Rule :=
  ⟨"有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .includeItem, ["违反本条例规定，拒不配合行政执法工作"]⟩
theorem rule_f5323bec3bc2_44 (e : Evidence) :
    review check_f5323bec3bc2_44 1 e = positive check_f5323bec3bc2_44.mode ↔
    e.scope check_f5323bec3bc2_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5323bec3bc2_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f5323bec3bc2_44 1 e
set_option maxRecDepth 4096 in
example : tests check_f5323bec3bc2_44 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f5323bec3bc2_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
