import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第十三条（节选）　吸烟区的划定，应当遵守下列规定：（一）远离人员密集区域和行人必经的主要通道;
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f76cb9b8cb10_13 : Rule :=
  ⟨"吸烟区的划定，应当遵守下列规定", .duty, ["远离人员密集区域和行人必经的主要通道"]⟩
theorem rule_f76cb9b8cb10_13 (e : Evidence) :
    review check_f76cb9b8cb10_13 1 e = positive check_f76cb9b8cb10_13.mode ↔
    e.scope check_f76cb9b8cb10_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f76cb9b8cb10_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f76cb9b8cb10_13 1 e
set_option maxRecDepth 4096 in
example : tests check_f76cb9b8cb10_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f76cb9b8cb10_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第二十五条（节选）　设置户外广告应当符合本市规定的城市容貌标准，并应当履行下列义务:(一)保持设施整洁、完好，对破损、脱色、字体残缺、灯光或者屏幕显示不完整的，及时维护;
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7241e41a0088_25 : Rule :=
  ⟨"设置户外广告应当符合本市规定的城市容貌标准，并应当履行下列义务", .duty, ["保持设施整洁、完好，对破损、脱色、字体残缺、灯光或者屏幕显示不完整的，及时维护"]⟩
theorem rule_7241e41a0088_25 (e : Evidence) :
    review check_7241e41a0088_25 1 e = positive check_7241e41a0088_25.mode ↔
    e.scope check_7241e41a0088_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7241e41a0088_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7241e41a0088_25 1 e
set_option maxRecDepth 4096 in
example : tests check_7241e41a0088_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7241e41a0088_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第二十四条（节选）　举行体育、文化、旅游等大型群众性活动，承办者应当依法履行相关审批手续，并遵守以下规定：（一）制定事故应急救援预案并进行演练，必要时可以邀请专家对应急救援预案进行风险评估；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6bddf5aebdfd_24 : Rule :=
  ⟨"举行体育、文化、旅游等大型群众性活动，承办者应当依法履行相关审批手续，并遵守以下规定", .includeItem, ["制定事故应急救援预案并进行演练，必要时可以邀请专家对应急救援预案进行风险评估"]⟩
theorem rule_6bddf5aebdfd_24 (e : Evidence) :
    review check_6bddf5aebdfd_24 1 e = positive check_6bddf5aebdfd_24.mode ↔
    e.scope check_6bddf5aebdfd_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bddf5aebdfd_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6bddf5aebdfd_24 1 e
set_option maxRecDepth 4096 in
example : tests check_6bddf5aebdfd_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6bddf5aebdfd_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第八条（节选）　鼓励下列文明行为：（一）见义勇为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_29ecb65061d1_8 : Rule :=
  ⟨"鼓励下列文明行为", .support, ["见义勇为"]⟩
theorem rule_29ecb65061d1_8 (e : Evidence) :
    review check_29ecb65061d1_8 1 e = positive check_29ecb65061d1_8.mode ↔
    e.scope check_29ecb65061d1_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29ecb65061d1_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_29ecb65061d1_8 1 e
set_option maxRecDepth 4096 in
example : tests check_29ecb65061d1_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_29ecb65061d1_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
