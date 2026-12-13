import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第二十三条（节选）　在大青山前坡生态保护区域内，禁止下列行为：（一）擅自移动、损毁保护区域边界标志和保护设施;
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ccca55c5d98f_23 : Rule :=
  ⟨"在大青山前坡生态保护区域内，禁止下列行为", .ban, ["擅自移动、损毁保护区域边界标志和保护设施"]⟩
theorem rule_ccca55c5d98f_23 (e : Evidence) :
    review check_ccca55c5d98f_23 1 e = positive check_ccca55c5d98f_23.mode ↔
    e.scope check_ccca55c5d98f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ccca55c5d98f_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ccca55c5d98f_23 1 e
set_option maxRecDepth 4096 in
example : tests check_ccca55c5d98f_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ccca55c5d98f_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十三条（节选）　培育良好家风，遵守下列规定：（一）弘扬孝德文化，尊敬长辈，赡养老人；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_693b3424b1c4_13 : Rule :=
  ⟨"培育良好家风，遵守下列规定", .standard, ["弘扬孝德文化，尊敬长辈，赡养老人"]⟩
theorem rule_693b3424b1c4_13 (e : Evidence) :
    review check_693b3424b1c4_13 1 e = positive check_693b3424b1c4_13.mode ↔
    e.scope check_693b3424b1c4_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_693b3424b1c4_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_693b3424b1c4_13 1 e
set_option maxRecDepth 4096 in
example : tests check_693b3424b1c4_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_693b3424b1c4_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十六条（节选）　市、旗县区人民政府农业农村主管部门应当采取下列措施对耕地实施预防和保护：（一）强化监督管理，开展科技培训，推广测土配方、绿色防控等适用技术；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_869544b9b7d2_16 : Rule :=
  ⟨"市、旗县区人民政府农业农村主管部门应当采取下列措施对耕地实施预防和保护", .duty, ["强化监督管理，开展科技培训，推广测土配方、绿色防控等适用技术"]⟩
theorem rule_869544b9b7d2_16 (e : Evidence) :
    review check_869544b9b7d2_16 1 e = positive check_869544b9b7d2_16.mode ↔
    e.scope check_869544b9b7d2_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_869544b9b7d2_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_869544b9b7d2_16 1 e
set_option maxRecDepth 4096 in
example : tests check_869544b9b7d2_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_869544b9b7d2_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第十二条（节选）　本市院前医疗急救体系包括：（一）120医疗急救（指挥）中心；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_46212efc5109_12 : Rule :=
  ⟨"本市院前医疗急救体系包括", .includeItem, ["120医疗急救（指挥）中心"]⟩
theorem rule_46212efc5109_12 (e : Evidence) :
    review check_46212efc5109_12 1 e = positive check_46212efc5109_12.mode ↔
    e.scope check_46212efc5109_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46212efc5109_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_46212efc5109_12 1 e
set_option maxRecDepth 4096 in
example : tests check_46212efc5109_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_46212efc5109_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第二十六条（节选）　下列重点单位、公共场所应当组建适应急救基本需求的专业性或者群众性救护志愿者队伍，配备必要的急救器械、设备和药品，在突发事件中协助120医疗急救（指挥）中心、旗县急救分中心、急救站（点）进行紧急现场救护：（一）机场、长途汽车客运站、火车站、轨道交通站点等交通枢纽；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_46212efc5109_26 : Rule :=
  ⟨"下列重点单位、公共场所应当组建适应急救基本需求的专业性或者群众性救护志愿者队伍，配备必要的急救器械、设备和药品，在突发事件中协助120医疗急救（指挥）中心、旗县急救分中心、急救站（点）进行紧急现场救护", .duty, ["机场、长途汽车客运站、火车站、轨道交通站点等交通枢纽"]⟩
theorem rule_46212efc5109_26 (e : Evidence) :
    review check_46212efc5109_26 1 e = positive check_46212efc5109_26.mode ↔
    e.scope check_46212efc5109_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46212efc5109_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_46212efc5109_26 1 e
set_option maxRecDepth 4096 in
example : tests check_46212efc5109_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_46212efc5109_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第三十八条（节选）　违反本条例规定，单位和个人有下列情形之一，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）占用“120”呼救电话谎报、恶意呼叫等干扰正常工作秩序的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_46212efc5109_38 : Rule :=
  ⟨"违反本条例规定，单位和个人有下列情形之一，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["占用“120”呼救电话谎报、恶意呼叫等干扰正常工作秩序的"]⟩
theorem rule_46212efc5109_38 (e : Evidence) :
    review check_46212efc5109_38 1 e = positive check_46212efc5109_38.mode ↔
    e.scope check_46212efc5109_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46212efc5109_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_46212efc5109_38 1 e
set_option maxRecDepth 4096 in
example : tests check_46212efc5109_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_46212efc5109_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
