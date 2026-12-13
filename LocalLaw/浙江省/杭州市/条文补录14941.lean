import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第五条（节选）　杭州市人民政府司法行政机关指导全市人民调解工作，区、县（市）人民政府司法行政机关、乡镇人民政府、街道办事处指导本辖区内的人民调解工作。
明示公共机构与工作事项核对
-/
def check_dffff1f9936f_5 : Rule :=
  ⟨"杭州市人民政府司法行政机关", "指导全市人民调解工作，区、县（市）人民政府司法行政机关、乡镇人民政府、街道办事处指导本辖区内的人民调解工作", .responsible⟩
theorem rule_dffff1f9936f_5 (e : Evidence) :
    review check_dffff1f9936f_5 e = finding check_dffff1f9936f_5.role true ↔ e.sameCase = true ∧
    e.identity check_dffff1f9936f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dffff1f9936f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dffff1f9936f_5.office check_dffff1f9936f_5.remit = .yes :=
  seen_iff check_dffff1f9936f_5 e
example : tests check_dffff1f9936f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第二十一条（节选）　市和区、县（市）公安机关会同同级人力资源和社会保障、财政部门建立符合警务辅助人员特点、体现岗位绩效和分级分类管理的薪酬制度。
明示公共机构与工作事项核对
-/
def check_b9024af08017_21 : Rule :=
  ⟨"市和区、县（市）公安机关", "会同同级人力资源和社会保障、财政部门建立符合警务辅助人员特点、体现岗位绩效和分级分类管理的薪酬制度", .responsible⟩
theorem rule_b9024af08017_21 (e : Evidence) :
    review check_b9024af08017_21 e = finding check_b9024af08017_21.role true ↔ e.sameCase = true ∧
    e.identity check_b9024af08017_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9024af08017_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9024af08017_21.office check_b9024af08017_21.remit = .yes :=
  seen_iff check_b9024af08017_21 e
example : tests check_b9024af08017_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第二十八条（节选）　市人民政府根据国家统一部署和社会经济发展水平，在部分区、县（市）试点基础上逐步推进长期护理保险制度，为符合条件老年人的基本生活照料和与基本生活密切相关的医疗护理提供资金或者服务保障。
明示公共机构与工作事项核对
-/
def check_c8036594617d_28 : Rule :=
  ⟨"市人民政府", "根据国家统一部署和社会经济发展水平，在部分区、县（市）试点基础上逐步推进长期护理保险制度，为符合条件老年人的基本生活照料和与基本生活密切相关的医疗护理提供资金或者服务保障", .responsible⟩
theorem rule_c8036594617d_28 (e : Evidence) :
    review check_c8036594617d_28 e = finding check_c8036594617d_28.role true ↔ e.sameCase = true ∧
    e.identity check_c8036594617d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c8036594617d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c8036594617d_28.office check_c8036594617d_28.remit = .yes :=
  seen_iff check_c8036594617d_28 e
example : tests check_c8036594617d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第三十七条（节选）　市审计机关对政府投资项目的预算执行情况和决算等，依法进行审计监督。
明示公共机构与工作事项核对
-/
def check_97a4c46834ed_37 : Rule :=
  ⟨"市审计机关", "对政府投资项目的预算执行情况和决算等，依法进行审计监督", .responsible⟩
theorem rule_97a4c46834ed_37 (e : Evidence) :
    review check_97a4c46834ed_37 e = finding check_97a4c46834ed_37.role true ↔ e.sameCase = true ∧
    e.identity check_97a4c46834ed_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97a4c46834ed_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97a4c46834ed_37.office check_97a4c46834ed_37.remit = .yes :=
  seen_iff check_97a4c46834ed_37 e
example : tests check_97a4c46834ed_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三十二条（节选）　应急管理主管部门依照《中华人民共和国安全生产法》等法律、法规的规定，指导、协调燃气安全生产工作。
明示公共机构与工作事项核对
-/
def check_3538b5e4481e_32 : Rule :=
  ⟨"应急管理主管部门", "依照《中华人民共和国安全生产法》等法律、法规的规定，指导、协调燃气安全生产工作", .responsible⟩
theorem rule_3538b5e4481e_32 (e : Evidence) :
    review check_3538b5e4481e_32 e = finding check_3538b5e4481e_32.role true ↔ e.sameCase = true ∧
    e.identity check_3538b5e4481e_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3538b5e4481e_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3538b5e4481e_32.office check_3538b5e4481e_32.remit = .yes :=
  seen_iff check_3538b5e4481e_32 e
example : tests check_3538b5e4481e_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
