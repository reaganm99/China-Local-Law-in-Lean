import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二十七条（节选）　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管理委员会根据市人民政府授权，依照本条例做好辖区内的机动车和非道路移动机械排气污染防治工作。
明示公共机构与工作事项核对
-/
def check_d63706766b0d_27 : Rule :=
  ⟨"漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管理委员会", "根据市人民政府授权，依照本条例做好辖区内的机动车和非道路移动机械排气污染防治工作", .responsible⟩
theorem rule_d63706766b0d_27 (e : Evidence) :
    review check_d63706766b0d_27 e = finding check_d63706766b0d_27.role true ↔ e.sameCase = true ∧
    e.identity check_d63706766b0d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d63706766b0d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d63706766b0d_27.office check_d63706766b0d_27.remit = .yes :=
  seen_iff check_d63706766b0d_27 e
example : tests check_d63706766b0d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第四十条（节选）　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管理委员会根据市人民政府授权，依照本条例负责辖区内的河湖保护与管理工作。
明示公共机构与工作事项核对
-/
def check_dca7a61bd553_40 : Rule :=
  ⟨"漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管理委员会", "根据市人民政府授权，依照本条例负责辖区内的河湖保护与管理工作", .responsible⟩
theorem rule_dca7a61bd553_40 (e : Evidence) :
    review check_dca7a61bd553_40 e = finding check_dca7a61bd553_40.role true ↔ e.sameCase = true ∧
    e.identity check_dca7a61bd553_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dca7a61bd553_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dca7a61bd553_40.office check_dca7a61bd553_40.remit = .yes :=
  seen_iff check_dca7a61bd553_40 e
example : tests check_dca7a61bd553_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第十九条（节选）　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管理委员会根据市人民政府授权，依照本条例负责辖区内的黑臭水体防治工作。
明示公共机构与工作事项核对
-/
def check_eef22d6a95b2_19 : Rule :=
  ⟨"漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管理委员会", "根据市人民政府授权，依照本条例负责辖区内的黑臭水体防治工作", .responsible⟩
theorem rule_eef22d6a95b2_19 (e : Evidence) :
    review check_eef22d6a95b2_19 e = finding check_eef22d6a95b2_19.role true ↔ e.sameCase = true ∧
    e.identity check_eef22d6a95b2_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eef22d6a95b2_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eef22d6a95b2_19.office check_eef22d6a95b2_19.remit = .yes :=
  seen_iff check_eef22d6a95b2_19 e
example : tests check_eef22d6a95b2_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
