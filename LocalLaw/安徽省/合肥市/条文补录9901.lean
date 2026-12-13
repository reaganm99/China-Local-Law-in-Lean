import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第二十三条（节选）　境外投资者可以参股、控股、收购、兴建水工程。
可选行为记录
-/
def check_5f508ca6ec35_23 : Rule :=
  ⟨"境外投资者", "参股、控股、收购、兴建水工程", .ordinary⟩
theorem rule_5f508ca6ec35_23 (e : Evidence) :
    (review check_5f508ca6ec35_23 e = success check_5f508ca6ec35_23.mode ↔
      e.scope check_5f508ca6ec35_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f508ca6ec35_23 e = .yes ∧ e.actionRecord check_5f508ca6ec35_23.action = .yes) ∧
    (review check_5f508ca6ec35_23 e = .unused ↔
      e.scope check_5f508ca6ec35_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f508ca6ec35_23 e, unused_iff check_5f508ca6ec35_23 e⟩
example : tests check_5f508ca6ec35_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第二十条（节选）　由于不可抗力或者进行重大技术改造等原因造成停止取水满两年的，经原审批机关同意可以保留取水许可证。
可选行为记录
-/
def check_c6737056e579_20 : Rule :=
  ⟨"由于不可抗力或者进行重大技术改造等原因造成停止取水满两年的，经原审批机关同意", "保留取水许可证", .ordinary⟩
theorem rule_c6737056e579_20 (e : Evidence) :
    (review check_c6737056e579_20 e = success check_c6737056e579_20.mode ↔
      e.scope check_c6737056e579_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c6737056e579_20 e = .yes ∧ e.actionRecord check_c6737056e579_20.action = .yes) ∧
    (review check_c6737056e579_20 e = .unused ↔
      e.scope check_c6737056e579_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c6737056e579_20 e, unused_iff check_c6737056e579_20 e⟩
example : tests check_c6737056e579_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
