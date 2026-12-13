import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二十六条（节选）　市、县、区人民政府及其有关部门应当健全以“双随机、一公开”监管为基本手段、以重点监管为补充、以信用监管为基础的新型监管机制，基于监管对象信用状况及风险程度等，对经营主体实施差异化分类监督管理，实现全覆盖监管、公平公正监管。
机构身份与应办事项记录
-/
def check_d65569935e14_26 : Rule :=
  ⟨"市、县、区人民政府及其有关部门", "健全以“双随机、一公开”监管为基本手段、以重点监管为补充、以信用监管为基础的新型监管机制，基于监管对象信用状况及风险程度等，对经营主体实施差异化分类监督管理，实现全覆盖监管、公平公正监管", .duty⟩
theorem rule_d65569935e14_26 (e : Evidence) :
    review check_d65569935e14_26 e = finding check_d65569935e14_26.role true ↔ e.sameCase = true ∧
    e.identity check_d65569935e14_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d65569935e14_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d65569935e14_26.office check_d65569935e14_26.remit = .yes :=
  seen_iff check_d65569935e14_26 e
example : tests check_d65569935e14_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第四条（节选）　本市各级人民政府负责本行政区域内的文物保护工作。
机构身份与职责记录
-/
def check_fa2ed1f8c149_4 : Rule :=
  ⟨"本市各级人民政府", "本行政区域内的文物保护工作", .responsible⟩
theorem rule_fa2ed1f8c149_4 (e : Evidence) :
    review check_fa2ed1f8c149_4 e = finding check_fa2ed1f8c149_4.role true ↔ e.sameCase = true ∧
    e.identity check_fa2ed1f8c149_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa2ed1f8c149_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa2ed1f8c149_4.office check_fa2ed1f8c149_4.remit = .yes :=
  seen_iff check_fa2ed1f8c149_4 e
example : tests check_fa2ed1f8c149_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第九条（节选）　市、县（区）人民政府文物行政主管部门应当根据不同文物的保护需要，制定文物保护单位和未核定为文物保护单位的不可移动文物的具体保护措施，并公告施行。
机构身份与应办事项记录
-/
def check_fa2ed1f8c149_9 : Rule :=
  ⟨"市、县（区）人民政府文物行政主管部门", "根据不同文物的保护需要，制定文物保护单位和未核定为文物保护单位的不可移动文物的具体保护措施，并公告施行", .duty⟩
theorem rule_fa2ed1f8c149_9 (e : Evidence) :
    review check_fa2ed1f8c149_9 e = finding check_fa2ed1f8c149_9.role true ↔ e.sameCase = true ∧
    e.identity check_fa2ed1f8c149_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa2ed1f8c149_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa2ed1f8c149_9.office check_fa2ed1f8c149_9.remit = .yes :=
  seen_iff check_fa2ed1f8c149_9 e
example : tests check_fa2ed1f8c149_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十八条（节选）　市、县（区）文物行政主管部门应当与国有不可移动文物的使用人签订文物保护责任书，明确其对文物保护单位的保护和管理责任。
机构身份与应办事项记录
-/
def check_fa2ed1f8c149_18 : Rule :=
  ⟨"市、县（区）文物行政主管部门", "与国有不可移动文物的使用人签订文物保护责任书，明确其对文物保护单位的保护和管理责任", .duty⟩
theorem rule_fa2ed1f8c149_18 (e : Evidence) :
    review check_fa2ed1f8c149_18 e = finding check_fa2ed1f8c149_18.role true ↔ e.sameCase = true ∧
    e.identity check_fa2ed1f8c149_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa2ed1f8c149_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa2ed1f8c149_18.office check_fa2ed1f8c149_18.remit = .yes :=
  seen_iff check_fa2ed1f8c149_18 e
example : tests check_fa2ed1f8c149_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第五条（节选）　市、县、区人民政府城市管理部门负责海绵城市建设管理的组织实施、综合协调、监督考核等工作。
机构身份与职责记录
-/
def check_572b128e372c_5 : Rule :=
  ⟨"市、县、区人民政府城市管理部门", "海绵城市建设管理的组织实施、综合协调、监督考核等工作", .responsible⟩
theorem rule_572b128e372c_5 (e : Evidence) :
    review check_572b128e372c_5 e = finding check_572b128e372c_5.role true ↔ e.sameCase = true ∧
    e.identity check_572b128e372c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_572b128e372c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_572b128e372c_5.office check_572b128e372c_5.remit = .yes :=
  seen_iff check_572b128e372c_5 e
example : tests check_572b128e372c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第七条（节选）　市、县、区人民政府应当加强海绵城市人才队伍建设，鼓励、支持海绵城市科学技术研究，推广应用先进适用的技术、工艺、设备和材料，发挥科学技术在海绵城市建设管理中的支撑作用。
机构身份与应办事项记录
-/
def check_572b128e372c_7 : Rule :=
  ⟨"市、县、区人民政府", "加强海绵城市人才队伍建设，鼓励、支持海绵城市科学技术研究，推广应用先进适用的技术、工艺、设备和材料，发挥科学技术在海绵城市建设管理中的支撑作用", .duty⟩
theorem rule_572b128e372c_7 (e : Evidence) :
    review check_572b128e372c_7 e = finding check_572b128e372c_7.role true ↔ e.sameCase = true ∧
    e.identity check_572b128e372c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_572b128e372c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_572b128e372c_7.office check_572b128e372c_7.remit = .yes :=
  seen_iff check_572b128e372c_7 e
example : tests check_572b128e372c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第二十条（节选）　市、县人民政府城市管理部门应当建立海绵城市设施信息数据库，健全运营维护检查和考核制度，监督运营维护单位对海绵城市设施开展日常维护。
机构身份与应办事项记录
-/
def check_572b128e372c_20 : Rule :=
  ⟨"市、县人民政府城市管理部门", "建立海绵城市设施信息数据库，健全运营维护检查和考核制度，监督运营维护单位对海绵城市设施开展日常维护", .duty⟩
theorem rule_572b128e372c_20 (e : Evidence) :
    review check_572b128e372c_20 e = finding check_572b128e372c_20.role true ↔ e.sameCase = true ∧
    e.identity check_572b128e372c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_572b128e372c_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_572b128e372c_20.office check_572b128e372c_20.remit = .yes :=
  seen_iff check_572b128e372c_20 e
example : tests check_572b128e372c_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
