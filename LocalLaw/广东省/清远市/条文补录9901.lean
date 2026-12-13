import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第二十三条（节选）　生活垃圾处理生态补偿费可以用于生活垃圾处理设施周边地区环境治理和美化、市政配套设施建设和维护、公共服务设施建设和维护、经济发展扶持和居民、村民回馈。
可选行为记录
-/
def check_6192db53dcf2_23 : Rule :=
  ⟨"生活垃圾处理生态补偿费", "用于生活垃圾处理设施周边地区环境治理和美化、市政配套设施建设和维护、公共服务设施建设和维护、经济发展扶持和居民、村民回馈", .ordinary⟩
theorem rule_6192db53dcf2_23 (e : Evidence) :
    (review check_6192db53dcf2_23 e = success check_6192db53dcf2_23.mode ↔
      e.scope check_6192db53dcf2_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6192db53dcf2_23 e = .yes ∧ e.actionRecord check_6192db53dcf2_23.action = .yes) ∧
    (review check_6192db53dcf2_23 e = .unused ↔
      e.scope check_6192db53dcf2_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6192db53dcf2_23 e, unused_iff check_6192db53dcf2_23 e⟩
example : tests check_6192db53dcf2_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
