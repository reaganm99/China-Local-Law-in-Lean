import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第十八条（节选）　市、县人民政府和管委会应当加强协作，共同完善农高区与周边区域的垃圾污水处理、供水供电供气供暖、信息通信、防灾减灾等基础设施、公共设施和其他配套设施，实施交通、管网同步建设，完善配套服务功能，优化农高区发展环境。
核对同一事项的多项行动记录
-/
def check_35dabc10bc83_18 : Rule :=
  ⟨"市、县人民政府和管委会应当", ["加强协作", "共同完善农高区与周边区域的垃圾污水处理、供水供电供气供暖、信息通信、防灾减灾等基础设施、公共设施和其他配套设施", "实施交通、管网同步建设", "完善配套服务功能", "优化农高区发展环境"]⟩
theorem rule_35dabc10bc83_18 (e : Evidence) :
    (review check_35dabc10bc83_18 e = .supported ↔
      check_35dabc10bc83_18.actions ≠ [] ∧ e.scope check_35dabc10bc83_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_35dabc10bc83_18.actions, e.action s = .yes) ∧
    (review check_35dabc10bc83_18 e = .gap ↔
      check_35dabc10bc83_18.actions ≠ [] ∧ e.scope check_35dabc10bc83_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_35dabc10bc83_18.actions, e.action s = .no) :=
  outcomes check_35dabc10bc83_18 e
example : tests check_35dabc10bc83_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
