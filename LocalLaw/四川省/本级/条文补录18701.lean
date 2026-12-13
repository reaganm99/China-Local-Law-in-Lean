import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九十二条（节选）　有前条所列行为之一的，应当根据不同情况由有关职权机关按照下列规定作出处理，法律、行政法规另有规定的从其规定：（一）责令限期改正；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8f68368cb0a_92 : Rule :=
  ⟨"有前条所列行为之一的，应当根据不同情况由有关职权机关按照下列规定作出处理，法律、行政法规另有规定的从其规定：", .includeItem, ["责令限期改正；"]⟩
theorem rule_c8f68368cb0a_92 (e : Evidence) :
    review check_c8f68368cb0a_92 1 e = positive check_c8f68368cb0a_92.mode ↔
    e.scope check_c8f68368cb0a_92.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8f68368cb0a_92 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8f68368cb0a_92 1 e
set_option maxRecDepth 4096 in
example : tests check_c8f68368cb0a_92 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8f68368cb0a_92 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十七条（节选）　在下列场所周边距离十米至三百米内，不得举行集会、游行、示威，经国务院或者省人民政府批准的除外：（一）国宾下榻处；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0e2e798f30d7_17 : Rule :=
  ⟨"在下列场所周边距离十米至三百米内，不得举行集会、游行、示威，经国务院或者省人民政府批准的除外：", .includeItem, ["国宾下榻处；"]⟩
theorem rule_0e2e798f30d7_17 (e : Evidence) :
    review check_0e2e798f30d7_17 1 e = positive check_0e2e798f30d7_17.mode ↔
    e.scope check_0e2e798f30d7_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e2e798f30d7_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0e2e798f30d7_17 1 e
set_option maxRecDepth 4096 in
example : tests check_0e2e798f30d7_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0e2e798f30d7_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第十三条（节选）　产品质量监督检验的依据是：（一）国家标准、行业标准、地方标准和经备案的企业标准；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cbb4cd943c9c_13 : Rule :=
  ⟨"产品质量监督检验的依据是：", .includeItem, ["国家标准、行业标准、地方标准和经备案的企业标准；"]⟩
theorem rule_cbb4cd943c9c_13 (e : Evidence) :
    review check_cbb4cd943c9c_13 1 e = positive check_cbb4cd943c9c_13.mode ↔
    e.scope check_cbb4cd943c9c_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbb4cd943c9c_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cbb4cd943c9c_13 1 e
set_option maxRecDepth 4096 in
example : tests check_cbb4cd943c9c_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cbb4cd943c9c_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第十八条（节选）　企业事业单位和其他生产经营者，有下列行为之一，造成或者可能造成严重污染的，或者有关证据可能灭失或者被隐匿的，地方人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品：（一）在高污染燃料禁燃区燃用高污染燃料的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f8489137bad8_18 : Rule :=
  ⟨"企业事业单位和其他生产经营者，有下列行为之一，造成或者可能造成严重污染的，或者有关证据可能灭失或者被隐匿的，地方人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品：", .includeItem, ["在高污染燃料禁燃区燃用高污染燃料的；"]⟩
theorem rule_f8489137bad8_18 (e : Evidence) :
    review check_f8489137bad8_18 1 e = positive check_f8489137bad8_18.mode ↔
    e.scope check_f8489137bad8_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8489137bad8_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f8489137bad8_18 1 e
set_option maxRecDepth 4096 in
example : tests check_f8489137bad8_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f8489137bad8_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第二十一条（节选）　核心保护区内禁止人为活动，但符合法律法规，坚持自然生态原则，确保主要保护对象和生态环境不受损害的下列活动除外：（一）巡护管护、保护执法、调查监测、防灾减灾、应急救援等活动及必要的配套设施建设；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a918762fe453_21 : Rule :=
  ⟨"核心保护区内禁止人为活动，但符合法律法规，坚持自然生态原则，确保主要保护对象和生态环境不受损害的下列活动除外：", .includeItem, ["巡护管护、保护执法、调查监测、防灾减灾、应急救援等活动及必要的配套设施建设；"]⟩
theorem rule_a918762fe453_21 (e : Evidence) :
    review check_a918762fe453_21 1 e = positive check_a918762fe453_21.mode ↔
    e.scope check_a918762fe453_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a918762fe453_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a918762fe453_21 1 e
set_option maxRecDepth 4096 in
example : tests check_a918762fe453_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a918762fe453_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四十六条（节选）　构成犯罪的，由司法机关依法追究法律责任：（一）违法变更总体规划和施工作业设计的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e5ac3e7d973e_46 : Rule :=
  ⟨"构成犯罪的，由司法机关依法追究法律责任：", .includeItem, ["违法变更总体规划和施工作业设计的；"]⟩
theorem rule_e5ac3e7d973e_46 (e : Evidence) :
    review check_e5ac3e7d973e_46 1 e = positive check_e5ac3e7d973e_46.mode ↔
    e.scope check_e5ac3e7d973e_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5ac3e7d973e_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e5ac3e7d973e_46 1 e
set_option maxRecDepth 4096 in
example : tests check_e5ac3e7d973e_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e5ac3e7d973e_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
