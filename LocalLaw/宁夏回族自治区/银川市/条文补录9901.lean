import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第七条（节选）　永宁县、贺兰县、灵武市可以根据城镇发展的需要规定本辖区范围内的犬只限养区。
可选行为记录
-/
def check_16373920787c_7 : Rule :=
  ⟨"永宁县、贺兰县、灵武市", "根据城镇发展的需要规定本辖区范围内的犬只限养区", .ordinary⟩
theorem rule_16373920787c_7 (e : Evidence) :
    (review check_16373920787c_7 e = success check_16373920787c_7.mode ↔
      e.scope check_16373920787c_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_16373920787c_7 e = .yes ∧ e.actionRecord check_16373920787c_7.action = .yes) ∧
    (review check_16373920787c_7 e = .unused ↔
      e.scope check_16373920787c_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_16373920787c_7 e, unused_iff check_16373920787c_7 e⟩
example : tests check_16373920787c_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二十一条（节选）　西夏陵保护管理机构可以通过购买、接受捐赠、依法交换以及法律、行政法规规定的其他方式取得西夏相关文物，并依法履行合理注意义务，对拟征集、购买文物来源的合法性进行了解、识别。
可选行为记录
-/
def check_0214f6837fd9_21 : Rule :=
  ⟨"西夏陵保护管理机构", "通过购买、接受捐赠、依法交换以及法律、行政法规规定的其他方式取得西夏相关文物，并依法履行合理注意义务，对拟征集、购买文物来源的合法性进行了解、识别", .ordinary⟩
theorem rule_0214f6837fd9_21 (e : Evidence) :
    (review check_0214f6837fd9_21 e = success check_0214f6837fd9_21.mode ↔
      e.scope check_0214f6837fd9_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0214f6837fd9_21 e = .yes ∧ e.actionRecord check_0214f6837fd9_21.action = .yes) ∧
    (review check_0214f6837fd9_21 e = .unused ↔
      e.scope check_0214f6837fd9_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0214f6837fd9_21 e, unused_iff check_0214f6837fd9_21 e⟩
example : tests check_0214f6837fd9_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
