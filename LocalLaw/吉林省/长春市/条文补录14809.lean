import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十五条（节选）　市、县（市）区人民政府应当建立市、县（市）区、乡镇（街道）、村（社区）四级政务服务体系，市、县（市）区设立政务服务中心和分中心，乡镇（街道）设立便民服务中心，村（社区）设立便民服务站。
机构身份与应办事项记录
-/
def check_45549668c7df_25 : Rule :=
  ⟨"市、县（市）区人民政府", "建立市、县（市）区、乡镇（街道）、村（社区）四级政务服务体系，市、县（市）区设立政务服务中心和分中心，乡镇（街道）设立便民服务中心，村（社区）设立便民服务站", .duty⟩
theorem rule_45549668c7df_25 (e : Evidence) :
    review check_45549668c7df_25 e = finding check_45549668c7df_25.role true ↔ e.sameCase = true ∧
    e.identity check_45549668c7df_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45549668c7df_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45549668c7df_25.office check_45549668c7df_25.remit = .yes :=
  seen_iff check_45549668c7df_25 e
example : tests check_45549668c7df_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第二十八条（节选）　市、县（市）、双阳区、九台区人民政府应当根据经济社会发展情况，定期对因征收房屋造成的搬迁、临时安置、停产停业损失等补偿标准依法进行调整。
机构身份与应办事项记录
-/
def check_71d2fef7b361_28 : Rule :=
  ⟨"市、县（市）、双阳区、九台区人民政府", "根据经济社会发展情况，定期对因征收房屋造成的搬迁、临时安置、停产停业损失等补偿标准依法进行调整", .duty⟩
theorem rule_71d2fef7b361_28 (e : Evidence) :
    review check_71d2fef7b361_28 e = finding check_71d2fef7b361_28.role true ↔ e.sameCase = true ∧
    e.identity check_71d2fef7b361_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_71d2fef7b361_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_71d2fef7b361_28.office check_71d2fef7b361_28.remit = .yes :=
  seen_iff check_71d2fef7b361_28 e
example : tests check_71d2fef7b361_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第六条（节选）　教育主管部门负责本行政区域内学前教育监督管理工作。
机构身份与职责记录
-/
def check_d9106782bc39_6 : Rule :=
  ⟨"教育主管部门", "本行政区域内学前教育监督管理工作", .responsible⟩
theorem rule_d9106782bc39_6 (e : Evidence) :
    review check_d9106782bc39_6 e = finding check_d9106782bc39_6.role true ↔ e.sameCase = true ∧
    e.identity check_d9106782bc39_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d9106782bc39_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d9106782bc39_6.office check_d9106782bc39_6.remit = .yes :=
  seen_iff check_d9106782bc39_6 e
example : tests check_d9106782bc39_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十条（节选）　市、县（市）区人民政府应当依法对本级人民政府有关部门、下级人民政府履行学前教育发展职责进行督导，并纳入年度工作目标考核范围。
机构身份与应办事项记录
-/
def check_d9106782bc39_40 : Rule :=
  ⟨"市、县（市）区人民政府", "依法对本级人民政府有关部门、下级人民政府履行学前教育发展职责进行督导，并纳入年度工作目标考核范围", .duty⟩
theorem rule_d9106782bc39_40 (e : Evidence) :
    review check_d9106782bc39_40 e = finding check_d9106782bc39_40.role true ↔ e.sameCase = true ∧
    e.identity check_d9106782bc39_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d9106782bc39_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d9106782bc39_40.office check_d9106782bc39_40.remit = .yes :=
  seen_iff check_d9106782bc39_40 e
example : tests check_d9106782bc39_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第十二条（节选）　市、县（市）区人民政府统计机构应当结合普法教育和各类普查、调查工作，开展统计法律、法规宣传教育。
机构身份与应办事项记录
-/
def check_b878de13e74a_12 : Rule :=
  ⟨"市、县（市）区人民政府统计机构", "结合普法教育和各类普查、调查工作，开展统计法律、法规宣传教育", .duty⟩
theorem rule_b878de13e74a_12 (e : Evidence) :
    review check_b878de13e74a_12 e = finding check_b878de13e74a_12.role true ↔ e.sameCase = true ∧
    e.identity check_b878de13e74a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b878de13e74a_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b878de13e74a_12.office check_b878de13e74a_12.remit = .yes :=
  seen_iff check_b878de13e74a_12 e
example : tests check_b878de13e74a_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十一条（节选）　市、县（市）区人民政府统计机构和有关部门可以根据统计工作需要，通过向社会购买服务，委托依法成立的民间统计调查组织实施统计调查和资料开发等活动。
机构身份与可选事项记录
-/
def check_b878de13e74a_31 : Rule :=
  ⟨"市、县（市）区人民政府统计机构和有关部门", "根据统计工作需要，通过向社会购买服务，委托依法成立的民间统计调查组织实施统计调查和资料开发等活动", .permission⟩
theorem rule_b878de13e74a_31 (e : Evidence) :
    review check_b878de13e74a_31 e = finding check_b878de13e74a_31.role true ↔ e.sameCase = true ∧
    e.identity check_b878de13e74a_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b878de13e74a_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b878de13e74a_31.office check_b878de13e74a_31.remit = .yes :=
  seen_iff check_b878de13e74a_31 e
example : tests check_b878de13e74a_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三十六条（节选）　市交通运输主管部门和轨道交通运营单位应当接受乘客对违反运营规定和服务规则行为的投诉，自受理投诉之日起十个工作日内做出答复。
机构身份与应办事项记录
-/
def check_2ed894ca30c5_36 : Rule :=
  ⟨"市交通运输主管部门和轨道交通运营单位", "接受乘客对违反运营规定和服务规则行为的投诉，自受理投诉之日起十个工作日内做出答复", .duty⟩
theorem rule_2ed894ca30c5_36 (e : Evidence) :
    review check_2ed894ca30c5_36 e = finding check_2ed894ca30c5_36.role true ↔ e.sameCase = true ∧
    e.identity check_2ed894ca30c5_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ed894ca30c5_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ed894ca30c5_36.office check_2ed894ca30c5_36.remit = .yes :=
  seen_iff check_2ed894ca30c5_36 e
example : tests check_2ed894ca30c5_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
