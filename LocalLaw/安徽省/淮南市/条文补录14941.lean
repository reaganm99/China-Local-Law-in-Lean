import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第三十九条（节选）　市人民政府建立数字化城市管理平台，实现部门间信息共享和协调配合，及时发现和快速处理城市管理相关问题，定期公布城市管理审批情况和发现、制止、报告、查处违法行为情况。
明示公共机构与工作事项核对
-/
def check_46977e581c83_39 : Rule :=
  ⟨"市人民政府", "建立数字化城市管理平台，实现部门间信息共享和协调配合，及时发现和快速处理城市管理相关问题，定期公布城市管理审批情况和发现、制止、报告、查处违法行为情况", .responsible⟩
theorem rule_46977e581c83_39 (e : Evidence) :
    review check_46977e581c83_39 e = finding check_46977e581c83_39.role true ↔ e.sameCase = true ∧
    e.identity check_46977e581c83_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_46977e581c83_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_46977e581c83_39.office check_46977e581c83_39.remit = .yes :=
  seen_iff check_46977e581c83_39 e
example : tests check_46977e581c83_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第五十五条（节选）　市城市管理委员会按照城市管理事项和考核标准，考评城市管理责任单位和责任人管理养护情况，对市城市管理相关部门和各区人民政府的城市管理工作进行监督检查和考核，并依据考核结果实施奖惩。
明示公共机构与工作事项核对
-/
def check_46977e581c83_55 : Rule :=
  ⟨"市城市管理委员会", "按照城市管理事项和考核标准，考评城市管理责任单位和责任人管理养护情况，对市城市管理相关部门和各区人民政府的城市管理工作进行监督检查和考核，并依据考核结果实施奖惩", .responsible⟩
theorem rule_46977e581c83_55 (e : Evidence) :
    review check_46977e581c83_55 e = finding check_46977e581c83_55.role true ↔ e.sameCase = true ∧
    e.identity check_46977e581c83_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_46977e581c83_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_46977e581c83_55.office check_46977e581c83_55.remit = .yes :=
  seen_iff check_46977e581c83_55 e
example : tests check_46977e581c83_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第四十四条（节选）　市、县人民政府依法设立道路交通事故社会救助基金。
明示公共机构与工作事项核对
-/
def check_1310f342a142_44 : Rule :=
  ⟨"市、县人民政府", "依法设立道路交通事故社会救助基金", .responsible⟩
theorem rule_1310f342a142_44 (e : Evidence) :
    review check_1310f342a142_44 e = finding check_1310f342a142_44.role true ↔ e.sameCase = true ∧
    e.identity check_1310f342a142_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1310f342a142_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1310f342a142_44.office check_1310f342a142_44.remit = .yes :=
  seen_iff check_1310f342a142_44 e
example : tests check_1310f342a142_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
