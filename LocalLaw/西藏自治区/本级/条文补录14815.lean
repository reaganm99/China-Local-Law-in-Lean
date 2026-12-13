import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十一条（节选）　县级以上人民政府根据本地条件，可以扩大老年人享受优惠待遇的范围。
可选行为记录
-/
def check_d526e8aaf9ea_21 : Rule :=
  ⟨"县级以上人民政府根据本地条件，", "扩大老年人享受优惠待遇的范围", .ordinary⟩
theorem rule_d526e8aaf9ea_21 (e : Evidence) :
    (review check_d526e8aaf9ea_21 e = success check_d526e8aaf9ea_21.mode ↔
      e.scope check_d526e8aaf9ea_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d526e8aaf9ea_21 e = .yes ∧ e.actionRecord check_d526e8aaf9ea_21.action = .yes) ∧
    (review check_d526e8aaf9ea_21 e = .unused ↔
      e.scope check_d526e8aaf9ea_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d526e8aaf9ea_21 e, unused_iff check_d526e8aaf9ea_21 e⟩
example : tests check_d526e8aaf9ea_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
