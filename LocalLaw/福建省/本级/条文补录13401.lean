import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第六十三条（节选）　常务委员会可以选取调整对象具体、法律关系清晰、便于操作执行等的立法事项，以不分章节、短小精悍、务实管用的“小切口”形式进行专门立法。
机构身份与可选事项记录
-/
def check_a8dc95d80edd_63 : Rule :=
  ⟨"常务委员会", "选取调整对象具体、法律关系清晰、便于操作执行等的立法事项，以不分章节、短小精悍、务实管用的“小切口”形式进行专门立法", .permission⟩
theorem rule_a8dc95d80edd_63 (e : Evidence) :
    review check_a8dc95d80edd_63 e = finding check_a8dc95d80edd_63.role true ↔ e.sameCase = true ∧
    e.identity check_a8dc95d80edd_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8dc95d80edd_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8dc95d80edd_63.office check_a8dc95d80edd_63.remit = .yes :=
  seen_iff check_a8dc95d80edd_63 e
example : tests check_a8dc95d80edd_63 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第三条（节选）　地方工会负责本行政区域内企业职工民主参与工作的组织、指导和监督。
机构身份与职责记录
-/
def check_2adbb8a66a25_3 : Rule :=
  ⟨"地方工会", "本行政区域内企业职工民主参与工作的组织、指导和监督", .responsible⟩
theorem rule_2adbb8a66a25_3 (e : Evidence) :
    review check_2adbb8a66a25_3 e = finding check_2adbb8a66a25_3.role true ↔ e.sameCase = true ∧
    e.identity check_2adbb8a66a25_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2adbb8a66a25_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2adbb8a66a25_3.office check_2adbb8a66a25_3.remit = .yes :=
  seen_iff check_2adbb8a66a25_3 e
example : tests check_2adbb8a66a25_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第十五条（节选）　乡（镇）、村集体经济组织应当从其举办的企业的以工补农、建农的资金中提取百分之五以上的资金，用于本乡（镇）、村农业技术推广。
机构身份与应办事项记录
-/
def check_80597f834cfb_15 : Rule :=
  ⟨"乡（镇）、村集体经济组织", "从其举办的企业的以工补农、建农的资金中提取百分之五以上的资金，用于本乡（镇）、村农业技术推广", .duty⟩
theorem rule_80597f834cfb_15 (e : Evidence) :
    review check_80597f834cfb_15 e = finding check_80597f834cfb_15.role true ↔ e.sameCase = true ∧
    e.identity check_80597f834cfb_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80597f834cfb_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80597f834cfb_15.office check_80597f834cfb_15.remit = .yes :=
  seen_iff check_80597f834cfb_15 e
example : tests check_80597f834cfb_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十二条（节选）　县级以上地方人民政府语言文字工作委员会负责组织推广普通话宣传周活动，新闻媒体负责宣传周活动的宣传报道，学校负责组织学生开展各种形式的推广普通话宣传教育活动。
机构身份与职责记录
-/
def check_7c0a4edf3beb_12 : Rule :=
  ⟨"县级以上地方人民政府语言文字工作委员会", "组织推广普通话宣传周活动，新闻媒体负责宣传周活动的宣传报道，学校负责组织学生开展各种形式的推广普通话宣传教育活动", .responsible⟩
theorem rule_7c0a4edf3beb_12 (e : Evidence) :
    review check_7c0a4edf3beb_12 e = finding check_7c0a4edf3beb_12.role true ↔ e.sameCase = true ∧
    e.identity check_7c0a4edf3beb_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c0a4edf3beb_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c0a4edf3beb_12.office check_7c0a4edf3beb_12.remit = .yes :=
  seen_iff check_7c0a4edf3beb_12 e
example : tests check_7c0a4edf3beb_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第四条（节选）　地方总工会负责组织、指导、协调和实施本行政区域内的工会劳动法律监督。
机构身份与职责记录
-/
def check_65c6174df4a3_4 : Rule :=
  ⟨"地方总工会", "组织、指导、协调和实施本行政区域内的工会劳动法律监督", .responsible⟩
theorem rule_65c6174df4a3_4 (e : Evidence) :
    review check_65c6174df4a3_4 e = finding check_65c6174df4a3_4.role true ↔ e.sameCase = true ∧
    e.identity check_65c6174df4a3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65c6174df4a3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65c6174df4a3_4.office check_65c6174df4a3_4.remit = .yes :=
  seen_iff check_65c6174df4a3_4 e
example : tests check_65c6174df4a3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第五条（节选）　县级以上地方人民政府农业农村行政主管部门和乡（镇）人民政府负责本辖区内村集体财务管理工作的指导、监督，具体工作由其所属的农村经营管理机构承担。
机构身份与职责记录
-/
def check_a4e5b9f52cc8_5 : Rule :=
  ⟨"县级以上地方人民政府农业农村行政主管部门和乡（镇）人民政府", "本辖区内村集体财务管理工作的指导、监督，具体工作由其所属的农村经营管理机构承担", .responsible⟩
theorem rule_a4e5b9f52cc8_5 (e : Evidence) :
    review check_a4e5b9f52cc8_5 e = finding check_a4e5b9f52cc8_5.role true ↔ e.sameCase = true ∧
    e.identity check_a4e5b9f52cc8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4e5b9f52cc8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4e5b9f52cc8_5.office check_a4e5b9f52cc8_5.remit = .yes :=
  seen_iff check_a4e5b9f52cc8_5 e
example : tests check_a4e5b9f52cc8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
