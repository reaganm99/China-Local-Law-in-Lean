import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第十八条（节选）　支持经营主体发展对外贸易，参与境外投资。
单项政策用词核对
-/
def check_3fa898fd068d_18 : Rule :=
  ⟨"", "经营主体发展对外贸易，参与境外投资", .support, none⟩
theorem rule_3fa898fd068d_18 (e : Evidence) (t : Term) :
    review check_3fa898fd068d_18 e t = .stated ↔
    e.applies check_3fa898fd068d_18 = .yes ∧ e.matchesTopic check_3fa898fd068d_18 = .yes ∧
    (t = check_3fa898fd068d_18.main ∨ check_3fa898fd068d_18.paired = some t) :=
  stated_iff check_3fa898fd068d_18 e t
example : tests check_3fa898fd068d_18 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第三十一条（节选）　提倡全民健身活动的临时团队通过书面合同等形式，明确组织者、参与者的权利和义务。
单项政策用词核对
-/
def check_0ddd2fef7141_31 : Rule :=
  ⟨"", "全民健身活动的临时团队通过书面合同等形式，明确组织者、参与者的权利和义务", .promote, none⟩
theorem rule_0ddd2fef7141_31 (e : Evidence) (t : Term) :
    review check_0ddd2fef7141_31 e t = .stated ↔
    e.applies check_0ddd2fef7141_31 = .yes ∧ e.matchesTopic check_0ddd2fef7141_31 = .yes ∧
    (t = check_0ddd2fef7141_31.main ∨ check_0ddd2fef7141_31.paired = some t) :=
  stated_iff check_0ddd2fef7141_31 e t
example : tests check_0ddd2fef7141_31 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第四十一条（节选）　鼓励渔业港口公司化经营，提升管理服务水平。
单项政策用词核对
-/
def check_aadfa7586b43_41 : Rule :=
  ⟨"", "渔业港口公司化经营，提升管理服务水平", .encourage, none⟩
theorem rule_aadfa7586b43_41 (e : Evidence) (t : Term) :
    review check_aadfa7586b43_41 e t = .stated ↔
    e.applies check_aadfa7586b43_41 = .yes ∧ e.matchesTopic check_aadfa7586b43_41 = .yes ∧
    (t = check_aadfa7586b43_41.main ∨ check_aadfa7586b43_41.paired = some t) :=
  stated_iff check_aadfa7586b43_41 e t
example : tests check_aadfa7586b43_41 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第四十五条（节选）　鼓励科学技术研究开发机构、高等院校设立成果转化岗位，并依岗位需要设定专业技术职务评聘条件。
单项政策用词核对
-/
def check_cbd3cffa2f55_45 : Rule :=
  ⟨"", "科学技术研究开发机构、高等院校设立成果转化岗位，并依岗位需要设定专业技术职务评聘条件", .encourage, none⟩
theorem rule_cbd3cffa2f55_45 (e : Evidence) (t : Term) :
    review check_cbd3cffa2f55_45 e t = .stated ↔
    e.applies check_cbd3cffa2f55_45 = .yes ∧ e.matchesTopic check_cbd3cffa2f55_45 = .yes ∧
    (t = check_cbd3cffa2f55_45.main ∨ check_cbd3cffa2f55_45.paired = some t) :=
  stated_iff check_cbd3cffa2f55_45 e t
example : tests check_cbd3cffa2f55_45 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
