import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第二十一条（节选）　市节约用水办公室应当及时受理有关违反本条例行为的举报，并及时将处理结果告知举报人。
机构身份与应办事项记录
-/
def check_218386b4a27e_21 : Rule :=
  ⟨"市节约用水办公室", "及时受理有关违反本条例行为的举报，并及时将处理结果告知举报人", .duty⟩
theorem rule_218386b4a27e_21 (e : Evidence) :
    review check_218386b4a27e_21 e = finding check_218386b4a27e_21.role true ↔ e.sameCase = true ∧
    e.identity check_218386b4a27e_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_218386b4a27e_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_218386b4a27e_21.office check_218386b4a27e_21.remit = .yes :=
  seen_iff check_218386b4a27e_21 e
example : tests check_218386b4a27e_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第四条（节选）　市总工会负责本市工会劳动法律监督工作。
机构身份与职责记录
-/
def check_d12ec12d1618_4 : Rule :=
  ⟨"市总工会", "本市工会劳动法律监督工作", .responsible⟩
theorem rule_d12ec12d1618_4 (e : Evidence) :
    review check_d12ec12d1618_4 e = finding check_d12ec12d1618_4.role true ↔ e.sameCase = true ∧
    e.identity check_d12ec12d1618_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d12ec12d1618_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d12ec12d1618_4.office check_d12ec12d1618_4.remit = .yes :=
  seen_iff check_d12ec12d1618_4 e
example : tests check_d12ec12d1618_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第七条（节选）　市、县区、开发区工会应当与同级劳动行政等部门联合建立劳动法律监督检查制度、劳动违法案件处理反馈制度、劳动者权益保障评价制度和严重违反劳动法律、法规单位的记录、通报制度。
机构身份与应办事项记录
-/
def check_d12ec12d1618_7 : Rule :=
  ⟨"市、县区、开发区工会", "与同级劳动行政等部门联合建立劳动法律监督检查制度、劳动违法案件处理反馈制度、劳动者权益保障评价制度和严重违反劳动法律、法规单位的记录、通报制度", .duty⟩
theorem rule_d12ec12d1618_7 (e : Evidence) :
    review check_d12ec12d1618_7 e = finding check_d12ec12d1618_7.role true ↔ e.sameCase = true ∧
    e.identity check_d12ec12d1618_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d12ec12d1618_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d12ec12d1618_7.office check_d12ec12d1618_7.remit = .yes :=
  seen_iff check_d12ec12d1618_7 e
example : tests check_d12ec12d1618_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第十二条（节选）　市总工会负责对工会劳动法律监督员进行培训、考核，并颁发监督员证件。
机构身份与职责记录
-/
def check_d12ec12d1618_12 : Rule :=
  ⟨"市总工会", "对工会劳动法律监督员进行培训、考核，并颁发监督员证件", .responsible⟩
theorem rule_d12ec12d1618_12 (e : Evidence) :
    review check_d12ec12d1618_12 e = finding check_d12ec12d1618_12.role true ↔ e.sameCase = true ∧
    e.identity check_d12ec12d1618_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d12ec12d1618_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d12ec12d1618_12.office check_d12ec12d1618_12.remit = .yes :=
  seen_iff check_d12ec12d1618_12 e
example : tests check_d12ec12d1618_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第二十四条（节选）　市公务员主管部门、监察部门负责对公务员转任工作进行监督检查，受理有关举报、申诉，制止、纠正违反本办法的行为，对有关责任人及时予以处理。
机构身份与职责记录
-/
def check_0f53aeecd945_24 : Rule :=
  ⟨"市公务员主管部门、监察部门", "对公务员转任工作进行监督检查，受理有关举报、申诉，制止、纠正违反本办法的行为，对有关责任人及时予以处理", .responsible⟩
theorem rule_0f53aeecd945_24 (e : Evidence) :
    review check_0f53aeecd945_24 e = finding check_0f53aeecd945_24.role true ↔ e.sameCase = true ∧
    e.identity check_0f53aeecd945_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0f53aeecd945_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0f53aeecd945_24.office check_0f53aeecd945_24.remit = .yes :=
  seen_iff check_0f53aeecd945_24 e
example : tests check_0f53aeecd945_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
