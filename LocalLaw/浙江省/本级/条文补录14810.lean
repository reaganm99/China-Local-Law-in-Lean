import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第十二条（节选）　以师承方式学习中医或者经多年实践，医术确有专长，经考核取得医师资格的中医医师，可以在注册的执业范围内按照规定开展中医诊疗活动。
可选行为记录
-/
def check_baf7d672ccde_12 : Rule :=
  ⟨"以师承方式学习中医或者经多年实践，医术确有专长，经考核取得医师资格的中医医师，", "在注册的执业范围内按照规定开展中医诊疗活动", .ordinary⟩
theorem rule_baf7d672ccde_12 (e : Evidence) :
    (review check_baf7d672ccde_12 e = success check_baf7d672ccde_12.mode ↔
      e.scope check_baf7d672ccde_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_baf7d672ccde_12 e = .yes ∧ e.actionRecord check_baf7d672ccde_12.action = .yes) ∧
    (review check_baf7d672ccde_12 e = .unused ↔
      e.scope check_baf7d672ccde_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_baf7d672ccde_12 e, unused_iff check_baf7d672ccde_12 e⟩
example : tests check_baf7d672ccde_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第二十六条（节选）　县级以上人民政府根据本地条件，可以扩大老年人享受优惠待遇的范围，降低享受优惠的年龄。
可选行为记录
-/
def check_a606f180ae58_26 : Rule :=
  ⟨"县级以上人民政府根据本地条件，", "扩大老年人享受优惠待遇的范围，降低享受优惠的年龄", .ordinary⟩
theorem rule_a606f180ae58_26 (e : Evidence) :
    (review check_a606f180ae58_26 e = success check_a606f180ae58_26.mode ↔
      e.scope check_a606f180ae58_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a606f180ae58_26 e = .yes ∧ e.actionRecord check_a606f180ae58_26.action = .yes) ∧
    (review check_a606f180ae58_26 e = .unused ↔
      e.scope check_a606f180ae58_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a606f180ae58_26 e, unused_iff check_a606f180ae58_26 e⟩
example : tests check_a606f180ae58_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
