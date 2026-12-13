import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第五条（节选）　城市管理部门负责对养犬影响市容环境卫生行为的监督管理。
分句明示机构与承办事项
-/
def check_4fa7f10b09c5_5 : Rule :=
  ⟨"城市管理部门", "负责对养犬影响市容环境卫生行为的监督管理", .responsible⟩
theorem rule_4fa7f10b09c5_5 (e : Evidence) :
    review check_4fa7f10b09c5_5 e = finding check_4fa7f10b09c5_5.role true ↔ e.sameCase = true ∧
    e.identity check_4fa7f10b09c5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fa7f10b09c5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fa7f10b09c5_5.office check_4fa7f10b09c5_5.remit = .yes :=
  seen_iff check_4fa7f10b09c5_5 e
example : tests check_4fa7f10b09c5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十二条（节选）　消防救援部门统一组织和指挥灭火救援现场工作。
分句明示机构与承办事项
-/
def check_95551916b0be_32 : Rule :=
  ⟨"消防救援部门", "统一组织和指挥灭火救援现场工作", .responsible⟩
theorem rule_95551916b0be_32 (e : Evidence) :
    review check_95551916b0be_32 e = finding check_95551916b0be_32.role true ↔ e.sameCase = true ∧
    e.identity check_95551916b0be_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_95551916b0be_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_95551916b0be_32.office check_95551916b0be_32.remit = .yes :=
  seen_iff check_95551916b0be_32 e
example : tests check_95551916b0be_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第八条（节选）　镇人民政府、街道办事处负责组织实施本辖区内畜禽养殖污染防治以及畜禽养殖废弃物综合利用工作，协助相关主管部门依法履行监督管理职责。
分句明示机构与承办事项
-/
def check_7429da386683_8 : Rule :=
  ⟨"镇人民政府、街道办事处", "负责组织实施本辖区内畜禽养殖污染防治以及畜禽养殖废弃物综合利用工作，协助相关主管部门依法履行监督管理职责", .responsible⟩
theorem rule_7429da386683_8 (e : Evidence) :
    review check_7429da386683_8 e = finding check_7429da386683_8.role true ↔ e.sameCase = true ∧
    e.identity check_7429da386683_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7429da386683_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7429da386683_8.office check_7429da386683_8.remit = .yes :=
  seen_iff check_7429da386683_8 e
example : tests check_7429da386683_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
