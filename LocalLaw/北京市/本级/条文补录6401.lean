import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第三十一条（节选）　本市鼓励在京仲裁机构根据需要建立调解、鉴定、谈判等领域的专家名册，综合运用与仲裁相衔接的多种方式解决争议，促进仲裁案件当事人自愿和解与主动履行。
单项政策用词核对
-/
def check_fa5052356a3c_31 : Rule :=
  ⟨"本市", "在京仲裁机构根据需要建立调解、鉴定、谈判等领域的专家名册，综合运用与仲裁相衔接的多种方式解决争议，促进仲裁案件当事人自愿和解与主动履行", .encourage, none⟩
theorem rule_fa5052356a3c_31 (e : Evidence) (t : Term) :
    review check_fa5052356a3c_31 e t = .stated ↔
    e.applies check_fa5052356a3c_31 = .yes ∧ e.matchesTopic check_fa5052356a3c_31 = .yes ∧
    (t = check_fa5052356a3c_31.main ∨ check_fa5052356a3c_31.paired = some t) :=
  stated_iff check_fa5052356a3c_31 e t
example : tests check_fa5052356a3c_31 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第三十六条（节选）　本市鼓励金融机构对符合条件的可再生能源开发利用项目提供信贷、债券、保险、担保等绿色金融服务。
单项政策用词核对
-/
def check_b70f2588d1a3_36 : Rule :=
  ⟨"本市", "金融机构对符合条件的可再生能源开发利用项目提供信贷、债券、保险、担保等绿色金融服务", .encourage, none⟩
theorem rule_b70f2588d1a3_36 (e : Evidence) (t : Term) :
    review check_b70f2588d1a3_36 e t = .stated ↔
    e.applies check_b70f2588d1a3_36 = .yes ∧ e.matchesTopic check_b70f2588d1a3_36 = .yes ∧
    (t = check_b70f2588d1a3_36.main ∨ check_b70f2588d1a3_36.paired = some t) :=
  stated_iff check_b70f2588d1a3_36 e t
example : tests check_b70f2588d1a3_36 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二十八条（节选）　提倡各类图书馆开设基层借阅点和开展送图书下乡活动。
单项政策用词核对
-/
def check_f4d13b260f20_28 : Rule :=
  ⟨"", "各类图书馆开设基层借阅点和开展送图书下乡活动", .promote, none⟩
theorem rule_f4d13b260f20_28 (e : Evidence) (t : Term) :
    review check_f4d13b260f20_28 e t = .stated ↔
    e.applies check_f4d13b260f20_28 = .yes ∧ e.matchesTopic check_f4d13b260f20_28 = .yes ∧
    (t = check_f4d13b260f20_28.main ∨ check_f4d13b260f20_28.paired = some t) :=
  stated_iff check_f4d13b260f20_28 e t
example : tests check_f4d13b260f20_28 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第八条（节选）　本市提倡和鼓励居（村）民委员会组织居（村）民制定维护市容环境卫生的公约，动员居（村）民积极参加市容环境卫生治理工作，创建整洁、优美、文明的环境。
两项政策用词核对
-/
def check_eece1816ecf7_8 : Rule :=
  ⟨"本市", "居（村）民委员会组织居（村）民制定维护市容环境卫生的公约，动员居（村）民积极参加市容环境卫生治理工作，创建整洁、优美、文明的环境", .promote, (some .encourage)⟩
theorem rule_eece1816ecf7_8 (e : Evidence) (t : Term) :
    review check_eece1816ecf7_8 e t = .stated ↔
    e.applies check_eece1816ecf7_8 = .yes ∧ e.matchesTopic check_eece1816ecf7_8 = .yes ∧
    (t = check_eece1816ecf7_8.main ∨ check_eece1816ecf7_8.paired = some t) :=
  stated_iff check_eece1816ecf7_8 e t
example : tests check_eece1816ecf7_8 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第四十二条（节选）　本市鼓励国家机关、国有企业事业单位、人民团体的工作人员带头参与志愿服务活动，发挥示范引导作用。
单项政策用词核对
-/
def check_1c2eccfbe339_42 : Rule :=
  ⟨"本市", "国家机关、国有企业事业单位、人民团体的工作人员带头参与志愿服务活动，发挥示范引导作用", .encourage, none⟩
theorem rule_1c2eccfbe339_42 (e : Evidence) (t : Term) :
    review check_1c2eccfbe339_42 e t = .stated ↔
    e.applies check_1c2eccfbe339_42 = .yes ∧ e.matchesTopic check_1c2eccfbe339_42 = .yes ∧
    (t = check_1c2eccfbe339_42.main ∨ check_1c2eccfbe339_42.paired = some t) :=
  stated_iff check_1c2eccfbe339_42 e t
example : tests check_1c2eccfbe339_42 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
