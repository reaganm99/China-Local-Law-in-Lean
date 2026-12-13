import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四十条（节选）　市人民政府有关部门会同三市（州）人民政府有关部门共建黄河文化研究基地、协同创新平台，开展黄河文化系统研究，推动合作交流、联合培养、联合攻关、成果共享与转化应用。
明示公共机构与工作事项核对
-/
def check_e5b7f3e671d2_40 : Rule :=
  ⟨"市人民政府有关部门", "会同三市（州）人民政府有关部门共建黄河文化研究基地、协同创新平台，开展黄河文化系统研究，推动合作交流、联合培养、联合攻关、成果共享与转化应用", .responsible⟩
theorem rule_e5b7f3e671d2_40 (e : Evidence) :
    review check_e5b7f3e671d2_40 e = finding check_e5b7f3e671d2_40.role true ↔ e.sameCase = true ∧
    e.identity check_e5b7f3e671d2_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e5b7f3e671d2_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e5b7f3e671d2_40.office check_e5b7f3e671d2_40.remit = .yes :=
  seen_iff check_e5b7f3e671d2_40 e
example : tests check_e5b7f3e671d2_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第七条（节选）　兰州经济技术开发区管理委员会（以下简称开发区管委会）代表市人民政府行使政府部门经济管理权限，对开发区实行领导、管理和服务。
明示公共机构与工作事项核对
-/
def check_b0d80e4bd7f5_7 : Rule :=
  ⟨"兰州经济技术开发区管理委员会（以下简称开发区管委会）代表市人民政府", "行使政府部门经济管理权限，对开发区实行领导、管理和服务", .responsible⟩
theorem rule_b0d80e4bd7f5_7 (e : Evidence) :
    review check_b0d80e4bd7f5_7 e = finding check_b0d80e4bd7f5_7.role true ↔ e.sameCase = true ∧
    e.identity check_b0d80e4bd7f5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0d80e4bd7f5_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0d80e4bd7f5_7.office check_b0d80e4bd7f5_7.remit = .yes :=
  seen_iff check_b0d80e4bd7f5_7 e
example : tests check_b0d80e4bd7f5_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
