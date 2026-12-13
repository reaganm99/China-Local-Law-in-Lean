import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第七十九条（节选）　市、县（区）相关主管部门应当依法履行职责，落实监督管理进住宅物业管理区域的要求，做好下列工作：（一）住房和城乡建设主管部门负责建设工程质量、人防工程、供水、排水、供热、供气、绿化、物业交付后保修期内房屋以及相关设施设备的保修等监督管理；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_103ab5ba880e_79 : Rule :=
  ⟨"市、县（区）相关主管部门应当依法履行职责，落实监督管理进住宅物业管理区域的要求，做好下列工作", .task, ["住房和城乡建设主管部门负责建设工程质量、人防工程、供水、排水、供热、供气、绿化、物业交付后保修期内房屋以及相关设施设备的保修等监督管理"]⟩
theorem rule_103ab5ba880e_79 (e : Evidence) :
    review check_103ab5ba880e_79 1 e = positive check_103ab5ba880e_79.mode ↔
    e.scope check_103ab5ba880e_79.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_103ab5ba880e_79 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_103ab5ba880e_79 1 e
set_option maxRecDepth 4096 in
example : tests check_103ab5ba880e_79 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_103ab5ba880e_79 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
