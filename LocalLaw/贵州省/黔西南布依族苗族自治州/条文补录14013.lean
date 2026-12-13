import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第十六条（节选）　树龄达到100年以上，生态环境优越，集中连片大规模种植的人工栽培型茶园，可以向自治州人民政府申请认定为古茶园。
可选行为记录
-/
def check_6ef9ae6f3ce0_16 : Rule :=
  ⟨"树龄达到100年以上，生态环境优越，集中连片大规模种植的人工栽培型茶园，", "向自治州人民政府申请认定为古茶园", .ordinary⟩
theorem rule_6ef9ae6f3ce0_16 (e : Evidence) :
    (review check_6ef9ae6f3ce0_16 e = success check_6ef9ae6f3ce0_16.mode ↔
      e.scope check_6ef9ae6f3ce0_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6ef9ae6f3ce0_16 e = .yes ∧ e.actionRecord check_6ef9ae6f3ce0_16.action = .yes) ∧
    (review check_6ef9ae6f3ce0_16 e = .unused ↔
      e.scope check_6ef9ae6f3ce0_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6ef9ae6f3ce0_16 e, unused_iff check_6ef9ae6f3ce0_16 e⟩
example : tests check_6ef9ae6f3ce0_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
