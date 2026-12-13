import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二十三条（节选）　政府投资建设的公共停车场、停车泊位可以通过招标、拍卖等竞争性方式，公开选择经营者。
可选行为记录
-/
def check_878f8b2750ab_23 : Rule :=
  ⟨"政府投资建设的公共停车场、停车泊位", "通过招标、拍卖等竞争性方式，公开选择经营者", .ordinary⟩
theorem rule_878f8b2750ab_23 (e : Evidence) :
    (review check_878f8b2750ab_23 e = success check_878f8b2750ab_23.mode ↔
      e.scope check_878f8b2750ab_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_878f8b2750ab_23 e = .yes ∧ e.actionRecord check_878f8b2750ab_23.action = .yes) ∧
    (review check_878f8b2750ab_23 e = .unused ↔
      e.scope check_878f8b2750ab_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_878f8b2750ab_23 e, unused_iff check_878f8b2750ab_23 e⟩
example : tests check_878f8b2750ab_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第十三条（节选）　市、县、区人民政府可以依法将行政审批事项对应的行政审批职权相对集中到一个部门行使，实行一枚印章管审批。
可选行为记录
-/
def check_1b4553b9c3f5_13 : Rule :=
  ⟨"市、县、区人民政府", "依法将行政审批事项对应的行政审批职权相对集中到一个部门行使，实行一枚印章管审批", .ordinary⟩
theorem rule_1b4553b9c3f5_13 (e : Evidence) :
    (review check_1b4553b9c3f5_13 e = success check_1b4553b9c3f5_13.mode ↔
      e.scope check_1b4553b9c3f5_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1b4553b9c3f5_13 e = .yes ∧ e.actionRecord check_1b4553b9c3f5_13.action = .yes) ∧
    (review check_1b4553b9c3f5_13 e = .unused ↔
      e.scope check_1b4553b9c3f5_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1b4553b9c3f5_13 e, unused_iff check_1b4553b9c3f5_13 e⟩
example : tests check_1b4553b9c3f5_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第四十条（节选）　对探索中出现的失误或者偏差,符合规定条件的,可以予以免责或者减轻责任。
可选行为记录
-/
def check_1b4553b9c3f5_40 : Rule :=
  ⟨"对探索中出现的失误或者偏差,符合规定条件的,", "予以免责或者减轻责任", .ordinary⟩
theorem rule_1b4553b9c3f5_40 (e : Evidence) :
    (review check_1b4553b9c3f5_40 e = success check_1b4553b9c3f5_40.mode ↔
      e.scope check_1b4553b9c3f5_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1b4553b9c3f5_40 e = .yes ∧ e.actionRecord check_1b4553b9c3f5_40.action = .yes) ∧
    (review check_1b4553b9c3f5_40 e = .unused ↔
      e.scope check_1b4553b9c3f5_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1b4553b9c3f5_40 e, unused_iff check_1b4553b9c3f5_40 e⟩
example : tests check_1b4553b9c3f5_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
