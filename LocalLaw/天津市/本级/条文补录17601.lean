import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第四十条（节选）　供水企业负责管理结算水表及其以外的供水设施。
同一办理主体的机构身份与职责记录
-/
def check_bbd99c4fbf77_40 : Rule :=
  ⟨"供水企业", "管理结算水表及其以外的供水设施", .responsible⟩
theorem rule_bbd99c4fbf77_40 (e : Evidence) :
    review check_bbd99c4fbf77_40 e = finding check_bbd99c4fbf77_40.role true ↔ e.sameCase = true ∧
    e.identity check_bbd99c4fbf77_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbd99c4fbf77_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbd99c4fbf77_40.office check_bbd99c4fbf77_40.remit = .yes :=
  seen_iff check_bbd99c4fbf77_40 e
example : tests check_bbd99c4fbf77_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第四十一条（节选）　再生水经营企业负责管理结算水表及其以外的再生水供水设施。
同一办理主体的机构身份与职责记录
-/
def check_4973dc53ebc4_41 : Rule :=
  ⟨"再生水经营企业", "管理结算水表及其以外的再生水供水设施", .responsible⟩
theorem rule_4973dc53ebc4_41 (e : Evidence) :
    review check_4973dc53ebc4_41 e = finding check_4973dc53ebc4_41.role true ↔ e.sameCase = true ∧
    e.identity check_4973dc53ebc4_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4973dc53ebc4_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4973dc53ebc4_41.office check_4973dc53ebc4_41.remit = .yes :=
  seen_iff check_4973dc53ebc4_41 e
example : tests check_4973dc53ebc4_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二十二条（节选）　病媒生物防治专业经营服务机构不得聘用不合格的人员，从事病媒生物杀灭作业。
同一办理主体的机构身份与禁止事项记录
-/
def check_cdf1fbc5e57d_22 : Rule :=
  ⟨"病媒生物防治专业经营服务机构", "聘用不合格的人员，从事病媒生物杀灭作业", .prohibition⟩
theorem rule_cdf1fbc5e57d_22 (e : Evidence) :
    review check_cdf1fbc5e57d_22 e = finding check_cdf1fbc5e57d_22.role true ↔ e.sameCase = true ∧
    e.identity check_cdf1fbc5e57d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cdf1fbc5e57d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cdf1fbc5e57d_22.office check_cdf1fbc5e57d_22.remit = .yes :=
  seen_iff check_cdf1fbc5e57d_22 e
example : tests check_cdf1fbc5e57d_22 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第七十一条（节选）　有关部门应当按照规定将依法查处的单位和其他生产经营者违反生活垃圾管理法律、法规规定的相关信息，纳入信用信息共享平台；
同一办理主体的机构身份与应办事项记录
-/
def check_97e8557f0368_71 : Rule :=
  ⟨"有关部门", "按照规定将依法查处的单位和其他生产经营者违反生活垃圾管理法律、法规规定的相关信息，纳入信用信息共享平台", .duty⟩
theorem rule_97e8557f0368_71 (e : Evidence) :
    review check_97e8557f0368_71 e = finding check_97e8557f0368_71.role true ↔ e.sameCase = true ∧
    e.identity check_97e8557f0368_71.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97e8557f0368_71.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97e8557f0368_71.office check_97e8557f0368_71.remit = .yes :=
  seen_iff check_97e8557f0368_71 e
example : tests check_97e8557f0368_71 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责社区戒毒和社区康复工作，依法开展禁毒预防宣传教育。
同一办理主体的机构身份与职责记录
-/
def check_059695ed251c_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "社区戒毒和社区康复工作，依法开展禁毒预防宣传教育", .responsible⟩
theorem rule_059695ed251c_6 (e : Evidence) :
    review check_059695ed251c_6 e = finding check_059695ed251c_6.role true ↔ e.sameCase = true ∧
    e.identity check_059695ed251c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_059695ed251c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_059695ed251c_6.office check_059695ed251c_6.remit = .yes :=
  seen_iff check_059695ed251c_6 e
example : tests check_059695ed251c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
