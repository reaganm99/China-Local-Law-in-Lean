import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第二十条（节选）　专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。
可选行为记录
-/
def check_ceb1fe453721_20 : Rule :=
  ⟨"专业性较强的地方性法规草案，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草", .ordinary⟩
theorem rule_ceb1fe453721_20 (e : Evidence) :
    (review check_ceb1fe453721_20 e = success check_ceb1fe453721_20.mode ↔
      e.scope check_ceb1fe453721_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ceb1fe453721_20 e = .yes ∧ e.actionRecord check_ceb1fe453721_20.action = .yes) ∧
    (review check_ceb1fe453721_20 e = .unused ↔
      e.scope check_ceb1fe453721_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ceb1fe453721_20 e, unused_iff check_ceb1fe453721_20 e⟩
example : tests check_ceb1fe453721_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者部分修改的地方性法规案、废止的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，经主任会议决定，可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_ceb1fe453721_42 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，调整事项较为单一或者部分修改的地方性法规案、废止的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，经主任会议决定，", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_ceb1fe453721_42 (e : Evidence) :
    (review check_ceb1fe453721_42 e = success check_ceb1fe453721_42.mode ↔
      e.scope check_ceb1fe453721_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ceb1fe453721_42 e = .yes ∧ e.actionRecord check_ceb1fe453721_42.action = .yes) ∧
    (review check_ceb1fe453721_42 e = .unused ↔
      e.scope check_ceb1fe453721_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ceb1fe453721_42 e, unused_iff check_ceb1fe453721_42 e⟩
example : tests check_ceb1fe453721_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第十条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，可以组织代表研读讨论有关地方性法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_62d3c5eccecc_10 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，", "组织代表研读讨论有关地方性法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_62d3c5eccecc_10 (e : Evidence) :
    (review check_62d3c5eccecc_10 e = success check_62d3c5eccecc_10.mode ↔
      e.scope check_62d3c5eccecc_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_62d3c5eccecc_10 e = .yes ∧ e.actionRecord check_62d3c5eccecc_10.action = .yes) ∧
    (review check_62d3c5eccecc_10 e = .unused ↔
      e.scope check_62d3c5eccecc_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_62d3c5eccecc_10 e, unused_iff check_62d3c5eccecc_10 e⟩
example : tests check_62d3c5eccecc_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十七条（节选）　市人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_62d3c5eccecc_57 : Rule :=
  ⟨"市人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_62d3c5eccecc_57 (e : Evidence) :
    (review check_62d3c5eccecc_57 e = success check_62d3c5eccecc_57.mode ↔
      e.scope check_62d3c5eccecc_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_62d3c5eccecc_57 e = .yes ∧ e.actionRecord check_62d3c5eccecc_57.action = .yes) ∧
    (review check_62d3c5eccecc_57 e = .unused ↔
      e.scope check_62d3c5eccecc_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_62d3c5eccecc_57 e, unused_iff check_62d3c5eccecc_57 e⟩
example : tests check_62d3c5eccecc_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
