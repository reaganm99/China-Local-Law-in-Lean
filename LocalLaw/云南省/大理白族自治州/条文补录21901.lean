import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十九条（节选）　自治州、县（市）人民政府及相关部门应当积极推进非物质文化遗产的传承、传播：（一）鼓励将本地优秀的、体现民族精神与民间特色的非物质文化遗产知识融入教育教学内容；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c2540e3171f2_29 : Rule :=
  ⟨"自治州、县（市）人民政府及相关部门应当积极推进非物质文化遗产的传承、传播", .includeItem, ["鼓励将本地优秀的、体现民族精神与民间特色的非物质文化遗产知识融入教育教学内容"]⟩
theorem rule_c2540e3171f2_29 (e : Evidence) :
    review check_c2540e3171f2_29 1 e = positive check_c2540e3171f2_29.mode ↔
    e.scope check_c2540e3171f2_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2540e3171f2_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c2540e3171f2_29 1 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c2540e3171f2_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
