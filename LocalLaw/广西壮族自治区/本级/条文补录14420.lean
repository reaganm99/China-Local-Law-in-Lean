import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十八条（节选）　各片区管理机构应当围绕《总体方案》确定的功能定位、主导产业和相关规划，统筹开放资源，促进内资与外资企业、公有制与非公有制企业、大型与中小企业协同发展，建设具有国际影响力和竞争力优势的产业集群，构建向海经济产业体系。
机构身份与应办事项记录
-/
def check_c0adb6b0108b_18 : Rule :=
  ⟨"各片区管理机构", "围绕《总体方案》确定的功能定位、主导产业和相关规划，统筹开放资源，促进内资与外资企业、公有制与非公有制企业、大型与中小企业协同发展，建设具有国际影响力和竞争力优势的产业集群，构建向海经济产业体系", .duty⟩
theorem rule_c0adb6b0108b_18 (e : Evidence) :
    review check_c0adb6b0108b_18 e = finding check_c0adb6b0108b_18.role true ↔ e.sameCase = true ∧
    e.identity check_c0adb6b0108b_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0adb6b0108b_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0adb6b0108b_18.office check_c0adb6b0108b_18.remit = .yes :=
  seen_iff check_c0adb6b0108b_18 e
example : tests check_c0adb6b0108b_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二十条（节选）　各片区管理机构应当严格规范政策兑现条件、认定标准和流程，公开兑现渠道。
机构身份与应办事项记录
-/
def check_c0adb6b0108b_20 : Rule :=
  ⟨"各片区管理机构", "严格规范政策兑现条件、认定标准和流程，公开兑现渠道", .duty⟩
theorem rule_c0adb6b0108b_20 (e : Evidence) :
    review check_c0adb6b0108b_20 e = finding check_c0adb6b0108b_20.role true ↔ e.sameCase = true ∧
    e.identity check_c0adb6b0108b_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0adb6b0108b_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0adb6b0108b_20.office check_c0adb6b0108b_20.remit = .yes :=
  seen_iff check_c0adb6b0108b_20 e
example : tests check_c0adb6b0108b_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十五条（节选）　片区管理机构应当建立与多式联运、港航服务及相关产业创新发展相配套的管理服务机制，开展海运、陆运、航空服务和管理创新，推动实施启运港退税政策，支持物流金融发展，完善北部湾国际门户港服务机制。
机构身份与应办事项记录
-/
def check_c0adb6b0108b_45 : Rule :=
  ⟨"片区管理机构", "建立与多式联运、港航服务及相关产业创新发展相配套的管理服务机制，开展海运、陆运、航空服务和管理创新，推动实施启运港退税政策，支持物流金融发展，完善北部湾国际门户港服务机制", .duty⟩
theorem rule_c0adb6b0108b_45 (e : Evidence) :
    review check_c0adb6b0108b_45 e = finding check_c0adb6b0108b_45.role true ↔ e.sameCase = true ∧
    e.identity check_c0adb6b0108b_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0adb6b0108b_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0adb6b0108b_45.office check_c0adb6b0108b_45.remit = .yes :=
  seen_iff check_c0adb6b0108b_45 e
example : tests check_c0adb6b0108b_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十九条（节选）　各单位、各部门应当互认共享，全面推广使用电子证照。
机构身份与应办事项记录
-/
def check_c0adb6b0108b_49 : Rule :=
  ⟨"各单位、各部门", "互认共享，全面推广使用电子证照", .duty⟩
theorem rule_c0adb6b0108b_49 (e : Evidence) :
    review check_c0adb6b0108b_49 e = finding check_c0adb6b0108b_49.role true ↔ e.sameCase = true ∧
    e.identity check_c0adb6b0108b_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0adb6b0108b_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0adb6b0108b_49.office check_c0adb6b0108b_49.remit = .yes :=
  seen_iff check_c0adb6b0108b_49 e
example : tests check_c0adb6b0108b_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十九条（节选）　中医养生保健机构应当按照国家和自治区有关规定提供中医养生保健服务。
机构身份与应办事项记录
-/
def check_3caa8f7fb4e6_19 : Rule :=
  ⟨"中医养生保健机构", "按照国家和自治区有关规定提供中医养生保健服务", .duty⟩
theorem rule_3caa8f7fb4e6_19 (e : Evidence) :
    review check_3caa8f7fb4e6_19 e = finding check_3caa8f7fb4e6_19.role true ↔ e.sameCase = true ∧
    e.identity check_3caa8f7fb4e6_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3caa8f7fb4e6_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3caa8f7fb4e6_19.office check_3caa8f7fb4e6_19.remit = .yes :=
  seen_iff check_3caa8f7fb4e6_19 e
example : tests check_3caa8f7fb4e6_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十六条（节选）　各级人民政府和有关部门应当建立健全社会矛盾纠纷排查、调处、化解机制，采取心理疏导等有效措施把矛盾纠纷化解在基层，化解在初发阶段。
机构身份与应办事项记录
-/
def check_64d571494e35_26 : Rule :=
  ⟨"各级人民政府和有关部门", "建立健全社会矛盾纠纷排查、调处、化解机制，采取心理疏导等有效措施把矛盾纠纷化解在基层，化解在初发阶段", .duty⟩
theorem rule_64d571494e35_26 (e : Evidence) :
    review check_64d571494e35_26 e = finding check_64d571494e35_26.role true ↔ e.sameCase = true ∧
    e.identity check_64d571494e35_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64d571494e35_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64d571494e35_26.office check_64d571494e35_26.remit = .yes :=
  seen_iff check_64d571494e35_26 e
example : tests check_64d571494e35_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十七条（节选）　基层人民政府和基层人民法院应当指导帮助村民委员会、社区居民委员会建立健全人民调解委员会，及时调解民间纠纷。
机构身份与应办事项记录
-/
def check_64d571494e35_27 : Rule :=
  ⟨"基层人民政府和基层人民法院", "指导帮助村民委员会、社区居民委员会建立健全人民调解委员会，及时调解民间纠纷", .duty⟩
theorem rule_64d571494e35_27 (e : Evidence) :
    review check_64d571494e35_27 e = finding check_64d571494e35_27.role true ↔ e.sameCase = true ∧
    e.identity check_64d571494e35_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64d571494e35_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64d571494e35_27.office check_64d571494e35_27.remit = .yes :=
  seen_iff check_64d571494e35_27 e
example : tests check_64d571494e35_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
