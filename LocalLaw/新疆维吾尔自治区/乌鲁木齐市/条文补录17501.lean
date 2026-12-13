import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第二十六条（节选）　水行政主管部门及其工作人员，有下列行为之一的，由其所在单位或上级行政主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对符合法定条件的取水申请不予受理或者不在法定期限内批准的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d381e2ed950a_26 : Rule :=
  ⟨"水行政主管部门及其工作人员，有下列行为之一的，由其所在单位或上级行政主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["对符合法定条件的取水申请不予受理或者不在法定期限内批准的"]⟩
theorem rule_d381e2ed950a_26 (e : Evidence) :
    review check_d381e2ed950a_26 1 e = positive check_d381e2ed950a_26.mode ↔
    e.scope check_d381e2ed950a_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d381e2ed950a_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d381e2ed950a_26 1 e
set_option maxRecDepth 4096 in
example : tests check_d381e2ed950a_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d381e2ed950a_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第十二条（节选）　下列场所或者设施应当安装防雷装置：（一）建筑物防雷设计规范规定的一、二、三类建（构）筑物；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4dbf274a3075_12 : Rule :=
  ⟨"下列场所或者设施应当安装防雷装置", .duty, ["建筑物防雷设计规范规定的一、二、三类建（构）筑物"]⟩
theorem rule_4dbf274a3075_12 (e : Evidence) :
    review check_4dbf274a3075_12 1 e = positive check_4dbf274a3075_12.mode ↔
    e.scope check_4dbf274a3075_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4dbf274a3075_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4dbf274a3075_12 1 e
set_option maxRecDepth 4096 in
example : tests check_4dbf274a3075_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4dbf274a3075_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
