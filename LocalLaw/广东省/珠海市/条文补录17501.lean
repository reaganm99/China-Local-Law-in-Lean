import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第七条（节选）　大型活动承办者应当履行下列安全职责：（一）制定整体工作方案、安全工作方案和处置突发事件应急预案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c0a529df17ad_7 : Rule :=
  ⟨"大型活动承办者应当履行下列安全职责", .duty, ["制定整体工作方案、安全工作方案和处置突发事件应急预案"]⟩
theorem rule_c0a529df17ad_7 (e : Evidence) :
    review check_c0a529df17ad_7 1 e = positive check_c0a529df17ad_7.mode ↔
    e.scope check_c0a529df17ad_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0a529df17ad_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c0a529df17ad_7 1 e
set_option maxRecDepth 4096 in
example : tests check_c0a529df17ad_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c0a529df17ad_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第三十条（节选）　行政机关、司法机关及其工作人员违反本条例，有下列行为之一的，由有关机关或者部门责令改正；情节严重的，可以对直接负责的主管人员或者其他直接责任人员给予行政处分：（一）对律师查阅、摘抄、复制有关资料和证明材料不予配合的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_13467acd212a_30 : Rule :=
  ⟨"行政机关、司法机关及其工作人员违反本条例，有下列行为之一的，由有关机关或者部门责令改正；情节严重的，可以对直接负责的主管人员或者其他直接责任人员给予行政处分", .includeItem, ["对律师查阅、摘抄、复制有关资料和证明材料不予配合的"]⟩
theorem rule_13467acd212a_30 (e : Evidence) :
    review check_13467acd212a_30 1 e = positive check_13467acd212a_30.mode ↔
    e.scope check_13467acd212a_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13467acd212a_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_13467acd212a_30 1 e
set_option maxRecDepth 4096 in
example : tests check_13467acd212a_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_13467acd212a_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十条（节选）　弘扬助人为乐的美德，倡导下列体现公民道德素质的行为：（一）积极参与扶贫济困、敬老助残、支教助学、医疗救护、抢险赈灾、科普教育以及保护生态环境等公益活动和志愿服务；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a7368e6db50d_20 : Rule :=
  ⟨"弘扬助人为乐的美德，倡导下列体现公民道德素质的行为", .support, ["积极参与扶贫济困、敬老助残、支教助学、医疗救护、抢险赈灾、科普教育以及保护生态环境等公益活动和志愿服务"]⟩
theorem rule_a7368e6db50d_20 (e : Evidence) :
    review check_a7368e6db50d_20 1 e = positive check_a7368e6db50d_20.mode ↔
    e.scope check_a7368e6db50d_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7368e6db50d_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a7368e6db50d_20 1 e
set_option maxRecDepth 4096 in
example : tests check_a7368e6db50d_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a7368e6db50d_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
