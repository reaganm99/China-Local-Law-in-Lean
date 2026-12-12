import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第十五条（节选）　提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_d62b7261030a_15 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_d62b7261030a_15 (e : Evidence) (t : Term) :
    review check_d62b7261030a_15 e t = .stated ↔
    e.applies check_d62b7261030a_15 = .yes ∧ e.matchesTopic check_d62b7261030a_15 = .yes ∧
    (t = check_d62b7261030a_15.main ∨ check_d62b7261030a_15.paired = some t) :=
  stated_iff check_d62b7261030a_15 e t
example : tests check_d62b7261030a_15 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第十七条（节选）　鼓励大型企业和其他有条件的生产经营单位建立安全生产教育实践基地，开展从业人员安全生产技能培训。
单项政策用词核对
-/
def check_b5167ffa0dff_17 : Rule :=
  ⟨"", "大型企业和其他有条件的生产经营单位建立安全生产教育实践基地，开展从业人员安全生产技能培训", .encourage, none⟩
theorem rule_b5167ffa0dff_17 (e : Evidence) (t : Term) :
    review check_b5167ffa0dff_17 e t = .stated ↔
    e.applies check_b5167ffa0dff_17 = .yes ∧ e.matchesTopic check_b5167ffa0dff_17 = .yes ∧
    (t = check_b5167ffa0dff_17.main ∨ check_b5167ffa0dff_17.paired = some t) :=
  stated_iff check_b5167ffa0dff_17 e t
example : tests check_b5167ffa0dff_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第二十五条（节选）　鼓励高等院校和其他有条件的学校优先录取有体育特长的学生。
单项政策用词核对
-/
def check_f0cabe18ee21_25 : Rule :=
  ⟨"", "高等院校和其他有条件的学校优先录取有体育特长的学生", .encourage, none⟩
theorem rule_f0cabe18ee21_25 (e : Evidence) (t : Term) :
    review check_f0cabe18ee21_25 e t = .stated ↔
    e.applies check_f0cabe18ee21_25 = .yes ∧ e.matchesTopic check_f0cabe18ee21_25 = .yes ∧
    (t = check_f0cabe18ee21_25.main ∨ check_f0cabe18ee21_25.paired = some t) :=
  stated_iff check_f0cabe18ee21_25 e t
example : tests check_f0cabe18ee21_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第六条（节选）　鼓励和支持慈善组织根据需要成立区域性的慈善（联合）总会以及相同慈善活动领域的联合型、行业性组织。
两项政策用词核对
-/
def check_1d33ab4920b9_6 : Rule :=
  ⟨"", "慈善组织根据需要成立区域性的慈善（联合）总会以及相同慈善活动领域的联合型、行业性组织", .encourage, (some .support)⟩
theorem rule_1d33ab4920b9_6 (e : Evidence) (t : Term) :
    review check_1d33ab4920b9_6 e t = .stated ↔
    e.applies check_1d33ab4920b9_6 = .yes ∧ e.matchesTopic check_1d33ab4920b9_6 = .yes ∧
    (t = check_1d33ab4920b9_6.main ∨ check_1d33ab4920b9_6.paired = some t) :=
  stated_iff check_1d33ab4920b9_6 e t
example : tests check_1d33ab4920b9_6 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第十七条（节选）　提倡在教育、科技、文化、卫生健康、体育、交通、旅游、社会保障、环境保护、司法等领域，以及在应对突发事件、大型活动中开展志愿服务活动；
单项政策用词核对
-/
def check_9333a2f21fd9_17 : Rule :=
  ⟨"", "在教育、科技、文化、卫生健康、体育、交通、旅游、社会保障、环境保护、司法等领域，以及在应对突发事件、大型活动中开展志愿服务活动", .promote, none⟩
theorem rule_9333a2f21fd9_17 (e : Evidence) (t : Term) :
    review check_9333a2f21fd9_17 e t = .stated ↔
    e.applies check_9333a2f21fd9_17 = .yes ∧ e.matchesTopic check_9333a2f21fd9_17 = .yes ∧
    (t = check_9333a2f21fd9_17.main ∨ check_9333a2f21fd9_17.paired = some t) :=
  stated_iff check_9333a2f21fd9_17 e t
example : tests check_9333a2f21fd9_17 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第二十二条（节选）　鼓励用材单位、经营单位与乡村集体经济组织、林农合作造林，或者承包、租赁荒山、荒地造林，并按有关规定享受优惠待遇。
单项政策用词核对
-/
def check_1c112990b7c6_22 : Rule :=
  ⟨"", "用材单位、经营单位与乡村集体经济组织、林农合作造林，或者承包、租赁荒山、荒地造林，并按有关规定享受优惠待遇", .encourage, none⟩
theorem rule_1c112990b7c6_22 (e : Evidence) (t : Term) :
    review check_1c112990b7c6_22 e t = .stated ↔
    e.applies check_1c112990b7c6_22 = .yes ∧ e.matchesTopic check_1c112990b7c6_22 = .yes ∧
    (t = check_1c112990b7c6_22.main ∨ check_1c112990b7c6_22.paired = some t) :=
  stated_iff check_1c112990b7c6_22 e t
example : tests check_1c112990b7c6_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二十八条（节选）　提倡业主通过公开、公平、公正的市场竞争机制选择物业服务人。
单项政策用词核对
-/
def check_5c9164b4ade8_28 : Rule :=
  ⟨"", "业主通过公开、公平、公正的市场竞争机制选择物业服务人", .promote, none⟩
theorem rule_5c9164b4ade8_28 (e : Evidence) (t : Term) :
    review check_5c9164b4ade8_28 e t = .stated ↔
    e.applies check_5c9164b4ade8_28 = .yes ∧ e.matchesTopic check_5c9164b4ade8_28 = .yes ∧
    (t = check_5c9164b4ade8_28.main ∨ check_5c9164b4ade8_28.paired = some t) :=
  stated_iff check_5c9164b4ade8_28 e t
example : tests check_5c9164b4ade8_28 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
