import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第二十九条（节选）　下列区域不得设置道路停车泊位：（一）消防通道、疏散通道、盲道、无障碍坡道以及检查井上方区域；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_afc6089e8fc8_29 : Rule :=
  ⟨"下列区域不得设置道路停车泊位", .includeItem, ["消防通道、疏散通道、盲道、无障碍坡道以及检查井上方区域"]⟩
theorem rule_afc6089e8fc8_29 (e : Evidence) :
    review check_afc6089e8fc8_29 1 e = positive check_afc6089e8fc8_29.mode ↔
    e.scope check_afc6089e8fc8_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_afc6089e8fc8_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_afc6089e8fc8_29 1 e
set_option maxRecDepth 4096 in
example : tests check_afc6089e8fc8_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_afc6089e8fc8_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第十八条（节选）　市、县城乡供水主管部门应当履行下列职责，确保饮用水水源的水质安全：（一）在保护区边界设立警示标志，明确保护区地理界线和管理要求，对一级保护区的陆域边界实施物理隔离或者生物隔离；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_150bbff7aa16_18 : Rule :=
  ⟨"市、县城乡供水主管部门应当履行下列职责，确保饮用水水源的水质安全", .role, ["在保护区边界设立警示标志，明确保护区地理界线和管理要求，对一级保护区的陆域边界实施物理隔离或者生物隔离"]⟩
theorem rule_150bbff7aa16_18 (e : Evidence) :
    review check_150bbff7aa16_18 1 e = positive check_150bbff7aa16_18.mode ↔
    e.scope check_150bbff7aa16_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_150bbff7aa16_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_150bbff7aa16_18 1 e
set_option maxRecDepth 4096 in
example : tests check_150bbff7aa16_18 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_150bbff7aa16_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十条（节选）　市、县（市）、区人民政府及其相关部门、中小学（幼儿园）应当采取下列措施，加强安全管理：（一）实行中小学（幼儿园）安全主体责任和校长（园长）第一责任人制度，建立健全校园安全风险防控体系；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_66676db82969_40 : Rule :=
  ⟨"市、县（市）、区人民政府及其相关部门、中小学（幼儿园）应当采取下列措施，加强安全管理", .duty, ["实行中小学（幼儿园）安全主体责任和校长（园长）第一责任人制度，建立健全校园安全风险防控体系"]⟩
theorem rule_66676db82969_40 (e : Evidence) :
    review check_66676db82969_40 1 e = positive check_66676db82969_40.mode ↔
    e.scope check_66676db82969_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66676db82969_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_66676db82969_40 1 e
set_option maxRecDepth 4096 in
example : tests check_66676db82969_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_66676db82969_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第五十九条（节选）　本条例下列用语的含义：（一）志愿消防队是指机关、团体、企事业单位或者村（居）民委员会建立，由所属人员志愿组成，志愿承担本单位或者本区域防火和火灾扑救工作的民间消防组织。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_87418de26d2b_59 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["志愿消防队是指机关、团体、企事业单位或者村（居）民委员会建立，由所属人员志愿组成，志愿承担本单位或者本区域防火和火灾扑救工作的民间消防组织"]⟩
theorem rule_87418de26d2b_59 (e : Evidence) :
    review check_87418de26d2b_59 1 e = positive check_87418de26d2b_59.mode ↔
    e.scope check_87418de26d2b_59.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87418de26d2b_59 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_87418de26d2b_59 1 e
set_option maxRecDepth 4096 in
example : tests check_87418de26d2b_59 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_87418de26d2b_59 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
