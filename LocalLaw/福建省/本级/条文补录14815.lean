import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第四十二条（节选）　县级以上地方人民政府交通运输主管部门应当建立举报受理制度，公开举报电话、信箱或者邮件地址，及时受理有关影响交通建设工程质量安全行为的举报，并依法调查处理。
机构身份与应办事项记录
-/
def check_88fe87251209_42 : Rule :=
  ⟨"县级以上地方人民政府交通运输主管部门", "建立举报受理制度，公开举报电话、信箱或者邮件地址，及时受理有关影响交通建设工程质量安全行为的举报，并依法调查处理", .duty⟩
theorem rule_88fe87251209_42 (e : Evidence) :
    review check_88fe87251209_42 e = finding check_88fe87251209_42.role true ↔ e.sameCase = true ∧
    e.identity check_88fe87251209_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_88fe87251209_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_88fe87251209_42.office check_88fe87251209_42.remit = .yes :=
  seen_iff check_88fe87251209_42 e
example : tests check_88fe87251209_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十六条（节选）　县级人民政府城乡规划（建设）主管部门可以与国有历史建筑使用人、非国有历史建筑所有权人签订历史建筑保护协议，对保护义务、享受权利和违约责任等事项做出约定。
机构身份与可选事项记录
-/
def check_87beb5c038b7_46 : Rule :=
  ⟨"县级人民政府城乡规划（建设）主管部门", "与国有历史建筑使用人、非国有历史建筑所有权人签订历史建筑保护协议，对保护义务、享受权利和违约责任等事项做出约定", .permission⟩
theorem rule_87beb5c038b7_46 (e : Evidence) :
    review check_87beb5c038b7_46 e = finding check_87beb5c038b7_46.role true ↔ e.sameCase = true ∧
    e.identity check_87beb5c038b7_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87beb5c038b7_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87beb5c038b7_46.office check_87beb5c038b7_46.remit = .yes :=
  seen_iff check_87beb5c038b7_46 e
example : tests check_87beb5c038b7_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十四条（节选）　设区的市、县（市、区）人民政府可以根据本地实际情况制定并向社会公布生活垃圾具体分类目录和投放规范，提供多种形式的查询服务，指导单位和个人定时定点准确分类投放。
机构身份与可选事项记录
-/
def check_d29a035b8004_24 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "根据本地实际情况制定并向社会公布生活垃圾具体分类目录和投放规范，提供多种形式的查询服务，指导单位和个人定时定点准确分类投放", .permission⟩
theorem rule_d29a035b8004_24 (e : Evidence) :
    review check_d29a035b8004_24 e = finding check_d29a035b8004_24.role true ↔ e.sameCase = true ∧
    e.identity check_d29a035b8004_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d29a035b8004_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d29a035b8004_24.office check_d29a035b8004_24.remit = .yes :=
  seen_iff check_d29a035b8004_24 e
example : tests check_d29a035b8004_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第六条（节选）　县级以上地方人民政府教育行政部门负责本行政区域内学校安全管理工作的统筹协调、指导和监督，人力资源和社会保障等其他学校主管部门按照职责做好所属学校的安全管理工作。
机构身份与职责记录
-/
def check_b5496b09eb24_6 : Rule :=
  ⟨"县级以上地方人民政府教育行政部门", "本行政区域内学校安全管理工作的统筹协调、指导和监督，人力资源和社会保障等其他学校主管部门按照职责做好所属学校的安全管理工作", .responsible⟩
theorem rule_b5496b09eb24_6 (e : Evidence) :
    review check_b5496b09eb24_6 e = finding check_b5496b09eb24_6.role true ↔ e.sameCase = true ∧
    e.identity check_b5496b09eb24_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b5496b09eb24_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b5496b09eb24_6.office check_b5496b09eb24_6.remit = .yes :=
  seen_iff check_b5496b09eb24_6 e
example : tests check_b5496b09eb24_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第五条（节选）　地方各级国家机关、社会团体负责管理和监督本单位国家通用语言文字的使用。
机构身份与职责记录
-/
def check_7c0a4edf3beb_5 : Rule :=
  ⟨"地方各级国家机关、社会团体", "管理和监督本单位国家通用语言文字的使用", .responsible⟩
theorem rule_7c0a4edf3beb_5 (e : Evidence) :
    review check_7c0a4edf3beb_5 e = finding check_7c0a4edf3beb_5.role true ↔ e.sameCase = true ∧
    e.identity check_7c0a4edf3beb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c0a4edf3beb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c0a4edf3beb_5.office check_7c0a4edf3beb_5.remit = .yes :=
  seen_iff check_7c0a4edf3beb_5 e
example : tests check_7c0a4edf3beb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第三条（节选）　基本扫除文盲的单位必须是普及初等义务教育的单位。
机构身份与应办事项记录
-/
def check_7db38cd1d778_3 : Rule :=
  ⟨"基本扫除文盲的单位", "是普及初等义务教育的单位", .duty⟩
theorem rule_7db38cd1d778_3 (e : Evidence) :
    review check_7db38cd1d778_3 e = finding check_7db38cd1d778_3.role true ↔ e.sameCase = true ∧
    e.identity check_7db38cd1d778_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7db38cd1d778_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7db38cd1d778_3.office check_7db38cd1d778_3.remit = .yes :=
  seen_iff check_7db38cd1d778_3 e
example : tests check_7db38cd1d778_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第四条（节选）　林业行政主管部门主管保护区。
机构身份与职责记录
-/
def check_8c2a5e439b99_4 : Rule :=
  ⟨"林业行政主管部门", "保护区", .responsible⟩
theorem rule_8c2a5e439b99_4 (e : Evidence) :
    review check_8c2a5e439b99_4 e = finding check_8c2a5e439b99_4.role true ↔ e.sameCase = true ∧
    e.identity check_8c2a5e439b99_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c2a5e439b99_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c2a5e439b99_4.office check_8c2a5e439b99_4.remit = .yes :=
  seen_iff check_8c2a5e439b99_4 e
example : tests check_8c2a5e439b99_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第六条（节选）　林业行政主管部门或保护区管理机构可以接受国内外组织和个人的捐赠，用于保护区的建设和管理。
机构身份与可选事项记录
-/
def check_8c2a5e439b99_6 : Rule :=
  ⟨"林业行政主管部门或保护区管理机构", "接受国内外组织和个人的捐赠，用于保护区的建设和管理", .permission⟩
theorem rule_8c2a5e439b99_6 (e : Evidence) :
    review check_8c2a5e439b99_6 e = finding check_8c2a5e439b99_6.role true ↔ e.sameCase = true ∧
    e.identity check_8c2a5e439b99_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c2a5e439b99_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c2a5e439b99_6.office check_8c2a5e439b99_6.remit = .yes :=
  seen_iff check_8c2a5e439b99_6 e
example : tests check_8c2a5e439b99_6 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二条（节选）　县级以上人民政府林业主管部门主管本行政区域内的林业工作。
机构身份与职责记录
-/
def check_16e65e9f344c_2 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "本行政区域内的林业工作", .responsible⟩
theorem rule_16e65e9f344c_2 (e : Evidence) :
    review check_16e65e9f344c_2 e = finding check_16e65e9f344c_2.role true ↔ e.sameCase = true ∧
    e.identity check_16e65e9f344c_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16e65e9f344c_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16e65e9f344c_2.office check_16e65e9f344c_2.remit = .yes :=
  seen_iff check_16e65e9f344c_2 e
example : tests check_16e65e9f344c_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三条（节选）　林业主管部门负责各项林业资金的使用管理，建立预算、决算制度，实行专款专用，并接受财政、审计部门监督。
机构身份与职责记录
-/
def check_16e65e9f344c_3 : Rule :=
  ⟨"林业主管部门", "各项林业资金的使用管理，建立预算、决算制度，实行专款专用，并接受财政、审计部门监督", .responsible⟩
theorem rule_16e65e9f344c_3 (e : Evidence) :
    review check_16e65e9f344c_3 e = finding check_16e65e9f344c_3.role true ↔ e.sameCase = true ∧
    e.identity check_16e65e9f344c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16e65e9f344c_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16e65e9f344c_3.office check_16e65e9f344c_3.remit = .yes :=
  seen_iff check_16e65e9f344c_3 e
example : tests check_16e65e9f344c_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十一条（节选）　市、县（区）人民政府可以根据实际，在本行政区域给予献血者其他的优待。
机构身份与可选事项记录
-/
def check_87af5dab2e76_21 : Rule :=
  ⟨"市、县（区）人民政府", "根据实际，在本行政区域给予献血者其他的优待", .permission⟩
theorem rule_87af5dab2e76_21 (e : Evidence) :
    review check_87af5dab2e76_21 e = finding check_87af5dab2e76_21.role true ↔ e.sameCase = true ∧
    e.identity check_87af5dab2e76_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87af5dab2e76_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87af5dab2e76_21.office check_87af5dab2e76_21.remit = .yes :=
  seen_iff check_87af5dab2e76_21 e
example : tests check_87af5dab2e76_21 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第十五条（节选）　省人民政府卫生行政部门应当会同食品安全监督管理部门等行政部门，对食品安全地方标准的执行情况进行跟踪评价，并根据评价结果及时修订食品安全地方标准。
机构身份与应办事项记录
-/
def check_13c31f72871c_15 : Rule :=
  ⟨"省人民政府卫生行政部门", "会同食品安全监督管理部门等行政部门，对食品安全地方标准的执行情况进行跟踪评价，并根据评价结果及时修订食品安全地方标准", .duty⟩
theorem rule_13c31f72871c_15 (e : Evidence) :
    review check_13c31f72871c_15 e = finding check_13c31f72871c_15.role true ↔ e.sameCase = true ∧
    e.identity check_13c31f72871c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_13c31f72871c_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_13c31f72871c_15.office check_13c31f72871c_15.remit = .yes :=
  seen_iff check_13c31f72871c_15 e
example : tests check_13c31f72871c_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
