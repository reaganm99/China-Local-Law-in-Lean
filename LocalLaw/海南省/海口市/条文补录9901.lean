import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十七条（节选）　本市区级人民代表大会常务委员会讨论、决定本行政区域内的重大事项，可以参照本办法制定本级人大常委会的规定。
可选行为记录
-/
def check_c70c2068c099_17 : Rule :=
  ⟨"本市区级人民代表大会常务委员会讨论、决定本行政区域内的重大事项，", "参照本办法制定本级人大常委会的规定", .ordinary⟩
theorem rule_c70c2068c099_17 (e : Evidence) :
    (review check_c70c2068c099_17 e = success check_c70c2068c099_17.mode ↔
      e.scope check_c70c2068c099_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c70c2068c099_17 e = .yes ∧ e.actionRecord check_c70c2068c099_17.action = .yes) ∧
    (review check_c70c2068c099_17 e = .unused ↔
      e.scope check_c70c2068c099_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c70c2068c099_17 e, unused_iff check_c70c2068c099_17 e⟩
example : tests check_c70c2068c099_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第十条（节选）　八周岁以上的未成年人征得其监护人同意或者由其监护人陪同，可以参加与其年龄、智力、身心状况相适应的志愿服务活动。
可选行为记录
-/
def check_fd2b0c6a2d57_10 : Rule :=
  ⟨"八周岁以上的未成年人征得其监护人同意或者由其监护人陪同，", "参加与其年龄、智力、身心状况相适应的志愿服务活动", .ordinary⟩
theorem rule_fd2b0c6a2d57_10 (e : Evidence) :
    (review check_fd2b0c6a2d57_10 e = success check_fd2b0c6a2d57_10.mode ↔
      e.scope check_fd2b0c6a2d57_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fd2b0c6a2d57_10 e = .yes ∧ e.actionRecord check_fd2b0c6a2d57_10.action = .yes) ∧
    (review check_fd2b0c6a2d57_10 e = .unused ↔
      e.scope check_fd2b0c6a2d57_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fd2b0c6a2d57_10 e, unused_iff check_fd2b0c6a2d57_10 e⟩
example : tests check_fd2b0c6a2d57_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第十条（节选）　举办者可以以资金、实物、土地使用权、知识产权或者其他无形资产等形式出资。
可选行为记录
-/
def check_039f9bb9df6c_10 : Rule :=
  ⟨"举办者", "以资金、实物、土地使用权、知识产权或者其他无形资产等形式出资", .ordinary⟩
theorem rule_039f9bb9df6c_10 (e : Evidence) :
    (review check_039f9bb9df6c_10 e = success check_039f9bb9df6c_10.mode ↔
      e.scope check_039f9bb9df6c_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_039f9bb9df6c_10 e = .yes ∧ e.actionRecord check_039f9bb9df6c_10.action = .yes) ∧
    (review check_039f9bb9df6c_10 e = .unused ↔
      e.scope check_039f9bb9df6c_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_039f9bb9df6c_10 e, unused_iff check_039f9bb9df6c_10 e⟩
example : tests check_039f9bb9df6c_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
