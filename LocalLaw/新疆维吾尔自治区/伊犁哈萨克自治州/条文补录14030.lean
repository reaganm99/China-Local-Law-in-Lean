import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第四十六条（节选）　鼓励引入国际品牌酒店和国内知名品牌酒店，发展特色精品主题文化酒店和乡村酒店，提升旅游接待品质；
单项政策用词核对
-/
def check_9fa4ed44f19b_46 : Rule :=
  ⟨"", "引入国际品牌酒店和国内知名品牌酒店，发展特色精品主题文化酒店和乡村酒店，提升旅游接待品质", .encourage, none⟩
theorem rule_9fa4ed44f19b_46 (e : Evidence) (t : Term) :
    review check_9fa4ed44f19b_46 e t = .stated ↔
    e.applies check_9fa4ed44f19b_46 = .yes ∧ e.matchesTopic check_9fa4ed44f19b_46 = .yes ∧
    (t = check_9fa4ed44f19b_46.main ∨ check_9fa4ed44f19b_46.paired = some t) :=
  stated_iff check_9fa4ed44f19b_46 e t
example : tests check_9fa4ed44f19b_46 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第六条（节选）　鼓励社会组织和个人通过公益活动、捐赠、提供服务等多种形式，参与基层文化活动。
单项政策用词核对
-/
def check_276688aa370e_6 : Rule :=
  ⟨"", "社会组织和个人通过公益活动、捐赠、提供服务等多种形式，参与基层文化活动", .encourage, none⟩
theorem rule_276688aa370e_6 (e : Evidence) (t : Term) :
    review check_276688aa370e_6 e t = .stated ↔
    e.applies check_276688aa370e_6 = .yes ∧ e.matchesTopic check_276688aa370e_6 = .yes ∧
    (t = check_276688aa370e_6.main ∨ check_276688aa370e_6.paired = some t) :=
  stated_iff check_276688aa370e_6 e t
example : tests check_276688aa370e_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
