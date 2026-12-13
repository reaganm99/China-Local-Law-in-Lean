import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第三十六条（节选）　（二）生态环境主管部门负责矿山环境污染防治监督管理，加强对矿山排放废气、废水、废渣、扬尘等污染物的监督管理。
机构身份与职责记录
-/
def check_4a2dd4f781f3_36 : Rule :=
  ⟨"（二）生态环境主管部门", "矿山环境污染防治监督管理，加强对矿山排放废气、废水、废渣、扬尘等污染物的监督管理", .responsible⟩
theorem rule_4a2dd4f781f3_36 (e : Evidence) :
    review check_4a2dd4f781f3_36 e = finding check_4a2dd4f781f3_36.role true ↔ e.sameCase = true ∧
    e.identity check_4a2dd4f781f3_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4a2dd4f781f3_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4a2dd4f781f3_36.office check_4a2dd4f781f3_36.remit = .yes :=
  seen_iff check_4a2dd4f781f3_36 e
example : tests check_4a2dd4f781f3_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第八条（节选）　市、有关旗区人民政府应当通过政策扶持和资金支持鼓励和引导阿尔巴斯绒山羊养殖场（户）选用符合种用标准的阿尔巴斯绒山羊种羊，开展本品种选育，发展规模养殖，组建核心群，建设阿尔巴斯绒山羊种源基地和养殖基地。
机构身份与应办事项记录
-/
def check_64b1d751ff19_8 : Rule :=
  ⟨"市、有关旗区人民政府", "通过政策扶持和资金支持鼓励和引导阿尔巴斯绒山羊养殖场（户）选用符合种用标准的阿尔巴斯绒山羊种羊，开展本品种选育，发展规模养殖，组建核心群，建设阿尔巴斯绒山羊种源基地和养殖基地", .duty⟩
theorem rule_64b1d751ff19_8 (e : Evidence) :
    review check_64b1d751ff19_8 e = finding check_64b1d751ff19_8.role true ↔ e.sameCase = true ∧
    e.identity check_64b1d751ff19_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64b1d751ff19_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64b1d751ff19_8.office check_64b1d751ff19_8.remit = .yes :=
  seen_iff check_64b1d751ff19_8 e
example : tests check_64b1d751ff19_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
