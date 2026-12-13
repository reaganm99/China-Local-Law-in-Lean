import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第十一条（节选）　接到投诉、举报的部门应当依法及时处理。
机构身份与应办事项记录
-/
def check_a5c6ea98f137_11 : Rule :=
  ⟨"接到投诉、举报的部门", "依法及时处理", .duty⟩
theorem rule_a5c6ea98f137_11 (e : Evidence) :
    review check_a5c6ea98f137_11 e = finding check_a5c6ea98f137_11.role true ↔ e.sameCase = true ∧
    e.identity check_a5c6ea98f137_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a5c6ea98f137_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a5c6ea98f137_11.office check_a5c6ea98f137_11.remit = .yes :=
  seen_iff check_a5c6ea98f137_11 e
example : tests check_a5c6ea98f137_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第二十八条（节选）　县级以上人民政府应当建立鼓励各类人才参与乡村建设的激励机制，支持和引导各类人才通过多种方式服务乡村振兴。
机构身份与应办事项记录
-/
def check_27fb002d2d23_28 : Rule :=
  ⟨"县级以上人民政府", "建立鼓励各类人才参与乡村建设的激励机制，支持和引导各类人才通过多种方式服务乡村振兴", .duty⟩
theorem rule_27fb002d2d23_28 (e : Evidence) :
    review check_27fb002d2d23_28 e = finding check_27fb002d2d23_28.role true ↔ e.sameCase = true ∧
    e.identity check_27fb002d2d23_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27fb002d2d23_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27fb002d2d23_28.office check_27fb002d2d23_28.remit = .yes :=
  seen_iff check_27fb002d2d23_28 e
example : tests check_27fb002d2d23_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第五条（节选）　县级以上人民政府价格主管部门负责本行政区域内价格工作，市场监督管理部门依法行使价格监督检查职权。
机构身份与职责记录
-/
def check_1773282985a8_5 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "本行政区域内价格工作，市场监督管理部门依法行使价格监督检查职权", .responsible⟩
theorem rule_1773282985a8_5 (e : Evidence) :
    review check_1773282985a8_5 e = finding check_1773282985a8_5.role true ↔ e.sameCase = true ∧
    e.identity check_1773282985a8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1773282985a8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1773282985a8_5.office check_1773282985a8_5.remit = .yes :=
  seen_iff check_1773282985a8_5 e
example : tests check_1773282985a8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第六十三条（节选）　乡镇人民政府、街道办事处、村民委员会、居民委员会应当设立社会救助长期公示栏，及时公开社会救助对象有关信息。
机构身份与应办事项记录
-/
def check_341d47226214_63 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村民委员会、居民委员会", "设立社会救助长期公示栏，及时公开社会救助对象有关信息", .duty⟩
theorem rule_341d47226214_63 (e : Evidence) :
    review check_341d47226214_63 e = finding check_341d47226214_63.role true ↔ e.sameCase = true ∧
    e.identity check_341d47226214_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_341d47226214_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_341d47226214_63.office check_341d47226214_63.remit = .yes :=
  seen_iff check_341d47226214_63 e
example : tests check_341d47226214_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第五十九条（节选）　县级以上人民政府科技、统计等有关部门应当建立健全科技统计调查制度，掌握本地科学技术活动基本情况，强化统计调查结果应用。
机构身份与应办事项记录
-/
def check_f2dfcc3c08bb_59 : Rule :=
  ⟨"县级以上人民政府科技、统计等有关部门", "建立健全科技统计调查制度，掌握本地科学技术活动基本情况，强化统计调查结果应用", .duty⟩
theorem rule_f2dfcc3c08bb_59 (e : Evidence) :
    review check_f2dfcc3c08bb_59 e = finding check_f2dfcc3c08bb_59.role true ↔ e.sameCase = true ∧
    e.identity check_f2dfcc3c08bb_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f2dfcc3c08bb_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f2dfcc3c08bb_59.office check_f2dfcc3c08bb_59.remit = .yes :=
  seen_iff check_f2dfcc3c08bb_59 e
example : tests check_f2dfcc3c08bb_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第十八条（节选）　交通运输主管部门应当加强道路运输公共信息服务，建立健全管理信息系统，实现与相关服务系统的互联互通，并定期向社会发布有关运输信息。
机构身份与应办事项记录
-/
def check_1e792596ecdc_18 : Rule :=
  ⟨"交通运输主管部门", "加强道路运输公共信息服务，建立健全管理信息系统，实现与相关服务系统的互联互通，并定期向社会发布有关运输信息", .duty⟩
theorem rule_1e792596ecdc_18 (e : Evidence) :
    review check_1e792596ecdc_18 e = finding check_1e792596ecdc_18.role true ↔ e.sameCase = true ∧
    e.identity check_1e792596ecdc_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e792596ecdc_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e792596ecdc_18.office check_1e792596ecdc_18.remit = .yes :=
  seen_iff check_1e792596ecdc_18 e
example : tests check_1e792596ecdc_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
