import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第五条（节选）　无锡市总工会负责全市工会劳动法律监督工作；
分句明示机构与承办事项
-/
def check_1537a836cdbf_5 : Rule :=
  ⟨"无锡市总工会", "负责全市工会劳动法律监督工作", .responsible⟩
theorem rule_1537a836cdbf_5 (e : Evidence) :
    review check_1537a836cdbf_5 e = finding check_1537a836cdbf_5.role true ↔ e.sameCase = true ∧
    e.identity check_1537a836cdbf_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1537a836cdbf_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1537a836cdbf_5.office check_1537a836cdbf_5.remit = .yes :=
  seen_iff check_1537a836cdbf_5 e
example : tests check_1537a836cdbf_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三条（节选）　消防工作坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全分级分类管控机制和社会化的消防工作网络。
分句明示机构与承办事项
-/
def check_93335003cc38_3 : Rule :=
  ⟨"消防工作坚持政府", "统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全分级分类管控机制和社会化的消防工作网络", .responsible⟩
theorem rule_93335003cc38_3 (e : Evidence) :
    review check_93335003cc38_3 e = finding check_93335003cc38_3.role true ↔ e.sameCase = true ∧
    e.identity check_93335003cc38_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_93335003cc38_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_93335003cc38_3.office check_93335003cc38_3.remit = .yes :=
  seen_iff check_93335003cc38_3 e
example : tests check_93335003cc38_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第七条（节选）　村民委员会、居民委员会协助做好生活垃圾分类的宣传、指导工作，配合镇人民政府（街道办事处）组织、动员、督促村（居）民开展生活垃圾分类投放工作。
分句明示机构与承办事项
-/
def check_9e42d22ba14c_7 : Rule :=
  ⟨"村民委员会、居民委员会", "协助做好生活垃圾分类的宣传、指导工作，配合镇人民政府（街道办事处）组织、动员、督促村（居）民开展生活垃圾分类投放工作", .responsible⟩
theorem rule_9e42d22ba14c_7 (e : Evidence) :
    review check_9e42d22ba14c_7 e = finding check_9e42d22ba14c_7.role true ↔ e.sameCase = true ∧
    e.identity check_9e42d22ba14c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e42d22ba14c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e42d22ba14c_7.office check_9e42d22ba14c_7.remit = .yes :=
  seen_iff check_9e42d22ba14c_7 e
example : tests check_9e42d22ba14c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第二十七条（节选）　非营利性社会医疗机构按照国家规定享受税收优惠政策，用电、用水、用气、用热与公立医疗机构同价。
分句明示机构与承办事项
-/
def check_ae5cdf40cfd9_27 : Rule :=
  ⟨"非营利性社会医疗机构", "按照国家规定享受税收优惠政策，用电、用水、用气、用热与公立医疗机构同价", .responsible⟩
theorem rule_ae5cdf40cfd9_27 (e : Evidence) :
    review check_ae5cdf40cfd9_27 e = finding check_ae5cdf40cfd9_27.role true ↔ e.sameCase = true ∧
    e.identity check_ae5cdf40cfd9_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ae5cdf40cfd9_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ae5cdf40cfd9_27.office check_ae5cdf40cfd9_27.remit = .yes :=
  seen_iff check_ae5cdf40cfd9_27 e
example : tests check_ae5cdf40cfd9_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第十五条（节选）　交通运输部门所属的道路运输管理机构依法对道路运输经营者、营运车辆和营运驾驶员实施准入管理，对道路旅（乘）客运输站安全生产实施监督。
分句明示机构与承办事项
-/
def check_db966d46a0bc_15 : Rule :=
  ⟨"交通运输部门所属的道路运输管理机构", "依法对道路运输经营者、营运车辆和营运驾驶员实施准入管理，对道路旅（乘）客运输站安全生产实施监督", .responsible⟩
theorem rule_db966d46a0bc_15 (e : Evidence) :
    review check_db966d46a0bc_15 e = finding check_db966d46a0bc_15.role true ↔ e.sameCase = true ∧
    e.identity check_db966d46a0bc_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db966d46a0bc_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db966d46a0bc_15.office check_db966d46a0bc_15.remit = .yes :=
  seen_iff check_db966d46a0bc_15 e
example : tests check_db966d46a0bc_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第五条（节选）　职业教育实行政府统筹、分级管理、部门协同、行业指导、校企合作、社会参与。
分句明示机构与承办事项
-/
def check_1b9d89d6a25f_5 : Rule :=
  ⟨"职业教育实行政府", "统筹、分级管理、部门协同、行业指导、校企合作、社会参与", .responsible⟩
theorem rule_1b9d89d6a25f_5 (e : Evidence) :
    review check_1b9d89d6a25f_5 e = finding check_1b9d89d6a25f_5.role true ↔ e.sameCase = true ∧
    e.identity check_1b9d89d6a25f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b9d89d6a25f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b9d89d6a25f_5.office check_1b9d89d6a25f_5.remit = .yes :=
  seen_iff check_1b9d89d6a25f_5 e
example : tests check_1b9d89d6a25f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
