import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二十二条（节选）　市、县人民政府应当结合本地水土流失重点预防区和重点治理区的特点，因地制宜，突出重点，组织开展综合治理：（一）辽西山地丘陵区以蓄水、拦沙、保土为主，加强坡面和侵蚀沟治理工程建设，采取修建梯田、鱼鳞坑、竹节壕、蓄水池、截（排）水沟、谷坊及封育保护、植树造林等措施；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f7223c0aa50d_22 : Rule :=
  ⟨"市、县人民政府应当结合本地水土流失重点预防区和重点治理区的特点，因地制宜，突出重点，组织开展综合治理", .duty, ["辽西山地丘陵区以蓄水、拦沙、保土为主，加强坡面和侵蚀沟治理工程建设，采取修建梯田、鱼鳞坑、竹节壕、蓄水池、截（排）水沟、谷坊及封育保护、植树造林等措施"]⟩
theorem rule_f7223c0aa50d_22 (e : Evidence) :
    review check_f7223c0aa50d_22 1 e = positive check_f7223c0aa50d_22.mode ↔
    e.scope check_f7223c0aa50d_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7223c0aa50d_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f7223c0aa50d_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f7223c0aa50d_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f7223c0aa50d_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
