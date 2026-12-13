import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十九条（节选）　综合性、全局性、基础性的地方性法规草案可以由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头，组织相关部门、相关领域的专家等组成起草小组起草。
可选行为记录
-/
def check_0ce8f41ab7e1_19 : Rule :=
  ⟨"综合性、全局性、基础性的地方性法规草案", "由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头，组织相关部门、相关领域的专家等组成起草小组起草", .ordinary⟩
theorem rule_0ce8f41ab7e1_19 (e : Evidence) :
    (review check_0ce8f41ab7e1_19 e = success check_0ce8f41ab7e1_19.mode ↔
      e.scope check_0ce8f41ab7e1_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0ce8f41ab7e1_19 e = .yes ∧ e.actionRecord check_0ce8f41ab7e1_19.action = .yes) ∧
    (review check_0ce8f41ab7e1_19 e = .unused ↔
      e.scope check_0ce8f41ab7e1_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0ce8f41ab7e1_19 e, unused_iff check_0ce8f41ab7e1_19 e⟩
example : tests check_0ce8f41ab7e1_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第二十三条（节选）　城市管理行政执法主管部门、镇人民政府依照法律法规可以采取直接送达、留置送达、委托送达、邮寄送达、公告送达等方式送达执法文书。
可选行为记录
-/
def check_ba3efecb2ba9_23 : Rule :=
  ⟨"城市管理行政执法主管部门、镇人民政府依照法律法规", "采取直接送达、留置送达、委托送达、邮寄送达、公告送达等方式送达执法文书", .ordinary⟩
theorem rule_ba3efecb2ba9_23 (e : Evidence) :
    (review check_ba3efecb2ba9_23 e = success check_ba3efecb2ba9_23.mode ↔
      e.scope check_ba3efecb2ba9_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ba3efecb2ba9_23 e = .yes ∧ e.actionRecord check_ba3efecb2ba9_23.action = .yes) ∧
    (review check_ba3efecb2ba9_23 e = .unused ↔
      e.scope check_ba3efecb2ba9_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ba3efecb2ba9_23 e, unused_iff check_ba3efecb2ba9_23 e⟩
example : tests check_ba3efecb2ba9_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
