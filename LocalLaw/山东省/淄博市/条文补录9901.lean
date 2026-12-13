import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十九条（节选）　职务发明创造被授予专利权后两年内未实施的，发明人或者设计人可以与单位约定自行实施。
可选行为记录
-/
def check_c70014a067ec_19 : Rule :=
  ⟨"职务发明创造被授予专利权后两年内未实施的，发明人或者设计人", "与单位约定自行实施", .ordinary⟩
theorem rule_c70014a067ec_19 (e : Evidence) :
    (review check_c70014a067ec_19 e = success check_c70014a067ec_19.mode ↔
      e.scope check_c70014a067ec_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c70014a067ec_19 e = .yes ∧ e.actionRecord check_c70014a067ec_19.action = .yes) ∧
    (review check_c70014a067ec_19 e = .unused ↔
      e.scope check_c70014a067ec_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c70014a067ec_19 e, unused_iff check_c70014a067ec_19 e⟩
example : tests check_c70014a067ec_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第十七条（节选）　职工代表大会每届任期三年或者五年，可以与企业工会的换届时间、届期相同。
可选行为记录
-/
def check_450c1c9ee4cc_17 : Rule :=
  ⟨"职工代表大会每届任期三年或者五年，", "与企业工会的换届时间、届期相同", .ordinary⟩
theorem rule_450c1c9ee4cc_17 (e : Evidence) :
    (review check_450c1c9ee4cc_17 e = success check_450c1c9ee4cc_17.mode ↔
      e.scope check_450c1c9ee4cc_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_450c1c9ee4cc_17 e = .yes ∧ e.actionRecord check_450c1c9ee4cc_17.action = .yes) ∧
    (review check_450c1c9ee4cc_17 e = .unused ↔
      e.scope check_450c1c9ee4cc_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_450c1c9ee4cc_17 e, unused_iff check_450c1c9ee4cc_17 e⟩
example : tests check_450c1c9ee4cc_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十七条（节选）　新发现的不可移动文物，可以由市、区县文物行政部门登记公布为文物暂时保护单位，参照同级文物保护单位予以保护。
可选行为记录
-/
def check_da961abc1585_17 : Rule :=
  ⟨"新发现的不可移动文物，", "由市、区县文物行政部门登记公布为文物暂时保护单位，参照同级文物保护单位予以保护", .ordinary⟩
theorem rule_da961abc1585_17 (e : Evidence) :
    (review check_da961abc1585_17 e = success check_da961abc1585_17.mode ↔
      e.scope check_da961abc1585_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_da961abc1585_17 e = .yes ∧ e.actionRecord check_da961abc1585_17.action = .yes) ∧
    (review check_da961abc1585_17 e = .unused ↔
      e.scope check_da961abc1585_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_da961abc1585_17 e, unused_iff check_da961abc1585_17 e⟩
example : tests check_da961abc1585_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第六十八条（节选）　物业服务区域内建筑物外立面的清洗、粉刷费用，经业主共同决定可以从专项维修资金中列支。
可选行为记录
-/
def check_a19fcb1ab656_68 : Rule :=
  ⟨"物业服务区域内建筑物外立面的清洗、粉刷费用，经业主共同决定", "从专项维修资金中列支", .ordinary⟩
theorem rule_a19fcb1ab656_68 (e : Evidence) :
    (review check_a19fcb1ab656_68 e = success check_a19fcb1ab656_68.mode ↔
      e.scope check_a19fcb1ab656_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a19fcb1ab656_68 e = .yes ∧ e.actionRecord check_a19fcb1ab656_68.action = .yes) ∧
    (review check_a19fcb1ab656_68 e = .unused ↔
      e.scope check_a19fcb1ab656_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a19fcb1ab656_68 e, unused_iff check_a19fcb1ab656_68 e⟩
example : tests check_a19fcb1ab656_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
