import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第四十条（节选）　市人民政府卫生健康部门统筹指导全市卫生乡村创建工作。
明示公共机构与工作事项核对
-/
def check_d2161f2e7789_40 : Rule :=
  ⟨"市人民政府卫生健康部门", "统筹指导全市卫生乡村创建工作", .responsible⟩
theorem rule_d2161f2e7789_40 (e : Evidence) :
    review check_d2161f2e7789_40 e = finding check_d2161f2e7789_40.role true ↔ e.sameCase = true ∧
    e.identity check_d2161f2e7789_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2161f2e7789_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2161f2e7789_40.office check_d2161f2e7789_40.remit = .yes :=
  seen_iff check_d2161f2e7789_40 e
example : tests check_d2161f2e7789_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第三条（节选）　城市生活垃圾分类管理坚持政府推动、全民参与、因地制宜、系统推进的原则，推动实现城市生活垃圾减量化、资源化、无害化。
明示公共机构与工作事项核对
-/
def check_fd6de7a768f1_3 : Rule :=
  ⟨"城市生活垃圾分类管理坚持政府", "推动、全民参与、因地制宜、系统推进的原则，推动实现城市生活垃圾减量化、资源化、无害化", .responsible⟩
theorem rule_fd6de7a768f1_3 (e : Evidence) :
    review check_fd6de7a768f1_3 e = finding check_fd6de7a768f1_3.role true ↔ e.sameCase = true ∧
    e.identity check_fd6de7a768f1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd6de7a768f1_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd6de7a768f1_3.office check_fd6de7a768f1_3.remit = .yes :=
  seen_iff check_fd6de7a768f1_3 e
example : tests check_fd6de7a768f1_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第十一条（节选）　各乡（镇）人民政府、街道办事处负责本辖区内文物建筑的消防安全工作，开展消防宣传、防火巡查、隐患查改，指导村（居）民委员会开展文物建筑消防安全工作。
明示公共机构与工作事项核对
-/
def check_ba257292c685_11 : Rule :=
  ⟨"各乡（镇）人民政府、街道办事处", "负责本辖区内文物建筑的消防安全工作，开展消防宣传、防火巡查、隐患查改，指导村（居）民委员会开展文物建筑消防安全工作", .responsible⟩
theorem rule_ba257292c685_11 (e : Evidence) :
    review check_ba257292c685_11 e = finding check_ba257292c685_11.role true ↔ e.sameCase = true ∧
    e.identity check_ba257292c685_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ba257292c685_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ba257292c685_11.office check_ba257292c685_11.remit = .yes :=
  seen_iff check_ba257292c685_11 e
example : tests check_ba257292c685_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十六条（节选）　市、县（市、区）人民政府旅游主管部门会同有关部门，依法对本行政区域旅游资源开发项目的开发情况进行监督检查。
明示公共机构与工作事项核对
-/
def check_02a3183be6c9_26 : Rule :=
  ⟨"市、县（市、区）人民政府旅游主管部门", "会同有关部门，依法对本行政区域旅游资源开发项目的开发情况进行监督检查", .responsible⟩
theorem rule_02a3183be6c9_26 (e : Evidence) :
    review check_02a3183be6c9_26 e = finding check_02a3183be6c9_26.role true ↔ e.sameCase = true ∧
    e.identity check_02a3183be6c9_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02a3183be6c9_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02a3183be6c9_26.office check_02a3183be6c9_26.remit = .yes :=
  seen_iff check_02a3183be6c9_26 e
example : tests check_02a3183be6c9_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
