import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第四十条（节选）　鼓励通过慈善捐赠、设立社区发展基金等方式，引导社会资金投向城乡社区治理领域，有序参与基层社会治理。
单项政策用词核对
-/
def check_39094a5725f9_40 : Rule :=
  ⟨"", "通过慈善捐赠、设立社区发展基金等方式，引导社会资金投向城乡社区治理领域，有序参与基层社会治理", .encourage, none⟩
theorem rule_39094a5725f9_40 (e : Evidence) (t : Term) :
    review check_39094a5725f9_40 e t = .stated ↔
    e.applies check_39094a5725f9_40 = .yes ∧ e.matchesTopic check_39094a5725f9_40 = .yes ∧
    (t = check_39094a5725f9_40.main ∨ check_39094a5725f9_40.paired = some t) :=
  stated_iff check_39094a5725f9_40 e t
example : tests check_39094a5725f9_40 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三十二条（节选）　提倡和鼓励国家机关、人民团体、事业单位的工作人员带头参加志愿服务活动。
两项政策用词核对
-/
def check_674908747713_32 : Rule :=
  ⟨"", "国家机关、人民团体、事业单位的工作人员带头参加志愿服务活动", .promote, (some .encourage)⟩
theorem rule_674908747713_32 (e : Evidence) (t : Term) :
    review check_674908747713_32 e t = .stated ↔
    e.applies check_674908747713_32 = .yes ∧ e.matchesTopic check_674908747713_32 = .yes ∧
    (t = check_674908747713_32.main ∨ check_674908747713_32.paired = some t) :=
  stated_iff check_674908747713_32 e t
example : tests check_674908747713_32 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十二条（节选）　鼓励单位和个人在高新区依法设立小额贷款公司、信用担保机构和再担保机构，为中小科技企业提供以小额贷款和融资担保为主的信用担保服务。
单项政策用词核对
-/
def check_6a15cea3ea74_22 : Rule :=
  ⟨"", "单位和个人在高新区依法设立小额贷款公司、信用担保机构和再担保机构，为中小科技企业提供以小额贷款和融资担保为主的信用担保服务", .encourage, none⟩
theorem rule_6a15cea3ea74_22 (e : Evidence) (t : Term) :
    review check_6a15cea3ea74_22 e t = .stated ↔
    e.applies check_6a15cea3ea74_22 = .yes ∧ e.matchesTopic check_6a15cea3ea74_22 = .yes ∧
    (t = check_6a15cea3ea74_22.main ∨ check_6a15cea3ea74_22.paired = some t) :=
  stated_iff check_6a15cea3ea74_22 e t
example : tests check_6a15cea3ea74_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
