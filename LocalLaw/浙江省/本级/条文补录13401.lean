import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十七条（节选）　城市、县人民政府城乡建设主管部门应当根据历史建筑保护图则，将历史建筑的保护和使用要求书面告知所有权人、使用人和物业管理单位。
机构身份与应办事项记录
-/
def check_40b7dda35bc5_37 : Rule :=
  ⟨"城市、县人民政府城乡建设主管部门", "根据历史建筑保护图则，将历史建筑的保护和使用要求书面告知所有权人、使用人和物业管理单位", .duty⟩
theorem rule_40b7dda35bc5_37 (e : Evidence) :
    review check_40b7dda35bc5_37 e = finding check_40b7dda35bc5_37.role true ↔ e.sameCase = true ∧
    e.identity check_40b7dda35bc5_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_40b7dda35bc5_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_40b7dda35bc5_37.office check_40b7dda35bc5_37.remit = .yes :=
  seen_iff check_40b7dda35bc5_37 e
example : tests check_40b7dda35bc5_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第四十条（节选）　市、县人民政府或者其委托的乡（镇）人民政府、街道办事处应当事先与其组织避让搬迁的村（居）民签订搬迁安置协议，就搬迁安置补助金额、安置用房面积、搬迁过渡方式和过渡期限、村民原有宅基地的处置、解决争议的方法等事项作出明确约定。
机构身份与应办事项记录
-/
def check_ae19cd47572f_40 : Rule :=
  ⟨"市、县人民政府或者其委托的乡（镇）人民政府、街道办事处", "事先与其组织避让搬迁的村（居）民签订搬迁安置协议，就搬迁安置补助金额、安置用房面积、搬迁过渡方式和过渡期限、村民原有宅基地的处置、解决争议的方法等事项作出明确约定", .duty⟩
theorem rule_ae19cd47572f_40 (e : Evidence) :
    review check_ae19cd47572f_40 e = finding check_ae19cd47572f_40.role true ↔ e.sameCase = true ∧
    e.identity check_ae19cd47572f_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ae19cd47572f_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ae19cd47572f_40.office check_ae19cd47572f_40.remit = .yes :=
  seen_iff check_ae19cd47572f_40 e
example : tests check_ae19cd47572f_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第三十条（节选）　农业技术推广机构可以兴办为农业技术推广服务的经济实体，有关部门在资金、信贷等方面给予支持。
机构身份与可选事项记录
-/
def check_f05d2daff2d5_30 : Rule :=
  ⟨"农业技术推广机构", "兴办为农业技术推广服务的经济实体，有关部门在资金、信贷等方面给予支持", .permission⟩
theorem rule_f05d2daff2d5_30 (e : Evidence) :
    review check_f05d2daff2d5_30 e = finding check_f05d2daff2d5_30.role true ↔ e.sameCase = true ∧
    e.identity check_f05d2daff2d5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f05d2daff2d5_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f05d2daff2d5_30.office check_f05d2daff2d5_30.remit = .yes :=
  seen_iff check_f05d2daff2d5_30 e
example : tests check_f05d2daff2d5_30 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第四条（节选）　地方总工会负责组织、指导、协调和实施本行政区域内的工会劳动法律监督。
机构身份与职责记录
-/
def check_27b8b8410cb3_4 : Rule :=
  ⟨"地方总工会", "组织、指导、协调和实施本行政区域内的工会劳动法律监督", .responsible⟩
theorem rule_27b8b8410cb3_4 (e : Evidence) :
    review check_27b8b8410cb3_4 e = finding check_27b8b8410cb3_4.role true ↔ e.sameCase = true ∧
    e.identity check_27b8b8410cb3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27b8b8410cb3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27b8b8410cb3_4.office check_27b8b8410cb3_4.remit = .yes :=
  seen_iff check_27b8b8410cb3_4 e
example : tests check_27b8b8410cb3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十三条（节选）　社员大会有权撤销或者改变社员代表大会和社管会作出的不适当决定。
机构身份与权利行使记录
-/
def check_edb23f184acc_33 : Rule :=
  ⟨"社员大会", "撤销或者改变社员代表大会和社管会作出的不适当决定", .entitlement⟩
theorem rule_edb23f184acc_33 (e : Evidence) :
    review check_edb23f184acc_33 e = finding check_edb23f184acc_33.role true ↔ e.sameCase = true ∧
    e.identity check_edb23f184acc_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edb23f184acc_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edb23f184acc_33.office check_edb23f184acc_33.remit = .yes :=
  seen_iff check_edb23f184acc_33 e
example : tests check_edb23f184acc_33 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第二十条（节选）　基础电信运营企业应当保障“120”通讯网络畅通。
机构身份与应办事项记录
-/
def check_eadb481e1c82_20 : Rule :=
  ⟨"基础电信运营企业", "保障“120”通讯网络畅通", .duty⟩
theorem rule_eadb481e1c82_20 (e : Evidence) :
    review check_eadb481e1c82_20 e = finding check_eadb481e1c82_20.role true ↔ e.sameCase = true ∧
    e.identity check_eadb481e1c82_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eadb481e1c82_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eadb481e1c82_20.office check_eadb481e1c82_20.remit = .yes :=
  seen_iff check_eadb481e1c82_20 e
example : tests check_eadb481e1c82_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第五条（节选）　温州市人民政府和辖区内县级人民政府地方金融管理部门负责指导、监督、管理本行政区域内的民间融资，其他有关部门依照各自职责负责相关工作。
机构身份与职责记录
-/
def check_4dca232a2ed6_5 : Rule :=
  ⟨"温州市人民政府和辖区内县级人民政府地方金融管理部门", "指导、监督、管理本行政区域内的民间融资，其他有关部门依照各自职责负责相关工作", .responsible⟩
theorem rule_4dca232a2ed6_5 (e : Evidence) :
    review check_4dca232a2ed6_5 e = finding check_4dca232a2ed6_5.role true ↔ e.sameCase = true ∧
    e.identity check_4dca232a2ed6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4dca232a2ed6_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4dca232a2ed6_5.office check_4dca232a2ed6_5.remit = .yes :=
  seen_iff check_4dca232a2ed6_5 e
example : tests check_4dca232a2ed6_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
