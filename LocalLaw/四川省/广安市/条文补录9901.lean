import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第二十二条（节选）　街道办事处、乡镇人民政府经市容环境卫生主管部门同意，可以在街巷等公共区域选择适当地点设置公共信息栏，并负责日常管理，保持整洁。
可选行为记录
-/
def check_74345f4028a3_22 : Rule :=
  ⟨"街道办事处、乡镇人民政府经市容环境卫生主管部门同意，", "在街巷等公共区域选择适当地点设置公共信息栏，并负责日常管理，保持整洁", .ordinary⟩
theorem rule_74345f4028a3_22 (e : Evidence) :
    (review check_74345f4028a3_22 e = success check_74345f4028a3_22.mode ↔
      e.scope check_74345f4028a3_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_74345f4028a3_22 e = .yes ∧ e.actionRecord check_74345f4028a3_22.action = .yes) ∧
    (review check_74345f4028a3_22 e = .unused ↔
      e.scope check_74345f4028a3_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_74345f4028a3_22 e, unused_iff check_74345f4028a3_22 e⟩
example : tests check_74345f4028a3_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第四十三条（节选）　邓小平故里管理局或者保护管理责任单位可以根据规划要求和资源环境承载能力，对邓小平故里历史文化遗存保护范围内的经营活动实行总量、区域控制。
可选行为记录
-/
def check_23d23624f703_43 : Rule :=
  ⟨"邓小平故里管理局或者保护管理责任单位", "根据规划要求和资源环境承载能力，对邓小平故里历史文化遗存保护范围内的经营活动实行总量、区域控制", .ordinary⟩
theorem rule_23d23624f703_43 (e : Evidence) :
    (review check_23d23624f703_43 e = success check_23d23624f703_43.mode ↔
      e.scope check_23d23624f703_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_23d23624f703_43 e = .yes ∧ e.actionRecord check_23d23624f703_43.action = .yes) ∧
    (review check_23d23624f703_43 e = .unused ↔
      e.scope check_23d23624f703_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_23d23624f703_43 e, unused_iff check_23d23624f703_43 e⟩
example : tests check_23d23624f703_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
