import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十条（节选）　生活垃圾处理单位应当遵守下列规定：（一）按照规定的分类标准接收、处理生活垃圾；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6b16d6615c3e_20 : Rule :=
  ⟨"生活垃圾处理单位应当遵守下列规定", .duty, ["按照规定的分类标准接收、处理生活垃圾"]⟩
theorem rule_6b16d6615c3e_20 (e : Evidence) :
    review check_6b16d6615c3e_20 1 e = positive check_6b16d6615c3e_20.mode ↔
    e.scope check_6b16d6615c3e_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b16d6615c3e_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6b16d6615c3e_20 1 e
set_option maxRecDepth 4096 in
example : tests check_6b16d6615c3e_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6b16d6615c3e_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第四十五条（节选）　城市生活垃圾分类收集、运输单位有下列情形之一的，由市、县（市、区）人民政府环境卫生主管部门进行处理：（一）收集、运输单位违反本条例第十七条第一款、第十八条第二款第四项规定，混合收集、运输已分类的生活垃圾的，责令改正，处五万元以上五十万元以下的罚款；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6b16d6615c3e_45 : Rule :=
  ⟨"城市生活垃圾分类收集、运输单位有下列情形之一的，由市、县（市、区）人民政府环境卫生主管部门进行处理", .includeItem, ["收集、运输单位违反本条例第十七条第一款、第十八条第二款第四项规定，混合收集、运输已分类的生活垃圾的，责令改正，处五万元以上五十万元以下的罚款"]⟩
theorem rule_6b16d6615c3e_45 (e : Evidence) :
    review check_6b16d6615c3e_45 1 e = positive check_6b16d6615c3e_45.mode ↔
    e.scope check_6b16d6615c3e_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b16d6615c3e_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6b16d6615c3e_45 1 e
set_option maxRecDepth 4096 in
example : tests check_6b16d6615c3e_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6b16d6615c3e_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
