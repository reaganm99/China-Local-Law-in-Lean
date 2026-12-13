import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十三条（节选）　境外货物进入海关特殊监管区域，可以实行先入区、再报关的通关模式，对海关特殊监管区域内保税货物不设存储期限，对海关特殊监管区间流转的货物允许分送集报、自行运输。
可选行为记录
-/
def check_3add263d9e0c_33 : Rule :=
  ⟨"境外货物进入海关特殊监管区域，", "实行先入区、再报关的通关模式，对海关特殊监管区域内保税货物不设存储期限，对海关特殊监管区间流转的货物允许分送集报、自行运输", .ordinary⟩
theorem rule_3add263d9e0c_33 (e : Evidence) :
    (review check_3add263d9e0c_33 e = success check_3add263d9e0c_33.mode ↔
      e.scope check_3add263d9e0c_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3add263d9e0c_33 e = .yes ∧ e.actionRecord check_3add263d9e0c_33.action = .yes) ∧
    (review check_3add263d9e0c_33 e = .unused ↔
      e.scope check_3add263d9e0c_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3add263d9e0c_33 e, unused_iff check_3add263d9e0c_33 e⟩
example : tests check_3add263d9e0c_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第二十七条（节选）　企业支付给引进的直接从事研发活动的科技人员的报酬，可以按实列作研究开发费用。
可选行为记录
-/
def check_7dea78ae7455_27 : Rule :=
  ⟨"企业支付给引进的直接从事研发活动的科技人员的报酬，", "按实列作研究开发费用", .ordinary⟩
theorem rule_7dea78ae7455_27 (e : Evidence) :
    (review check_7dea78ae7455_27 e = success check_7dea78ae7455_27.mode ↔
      e.scope check_7dea78ae7455_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7dea78ae7455_27 e = .yes ∧ e.actionRecord check_7dea78ae7455_27.action = .yes) ∧
    (review check_7dea78ae7455_27 e = .unused ↔
      e.scope check_7dea78ae7455_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7dea78ae7455_27 e, unused_iff check_7dea78ae7455_27 e⟩
example : tests check_7dea78ae7455_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十六条（节选）　符合条件的台湾地区医师，可以通过认定方式获得大陆医师资格，按照相关规定在本省申请注册执业。
可选行为记录
-/
def check_d012392b9e7c_36 : Rule :=
  ⟨"符合条件的台湾地区医师，", "通过认定方式获得大陆医师资格，按照相关规定在本省申请注册执业", .ordinary⟩
theorem rule_d012392b9e7c_36 (e : Evidence) :
    (review check_d012392b9e7c_36 e = success check_d012392b9e7c_36.mode ↔
      e.scope check_d012392b9e7c_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d012392b9e7c_36 e = .yes ∧ e.actionRecord check_d012392b9e7c_36.action = .yes) ∧
    (review check_d012392b9e7c_36 e = .unused ↔
      e.scope check_d012392b9e7c_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d012392b9e7c_36 e, unused_iff check_d012392b9e7c_36 e⟩
example : tests check_d012392b9e7c_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
